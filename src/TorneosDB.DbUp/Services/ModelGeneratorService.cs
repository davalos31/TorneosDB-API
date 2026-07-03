using Microsoft.Data.SqlClient;
using Dapper;
using System.Text;

namespace TorneosDB.DbUp.Services;

public class ModelGeneratorService
{
    private readonly string _connectionString;

    public ModelGeneratorService(string connectionString)
    {
        _connectionString = connectionString;
    }

    public string GenerateModelsText()
    {
        var sb = new StringBuilder();

        // Usings mínimos
        sb.AppendLine("using System;");
        sb.AppendLine("using System.Collections.Generic;");
        sb.AppendLine("");

        var tables = GetTableSchemas();
        var foreignKeys = GetForeignKeys();

        foreach (var table in tables)
        {
            sb.AppendLine($"public class {table.Name}");
            sb.AppendLine($"{{");

            // Propiedades de columnas (sin atributos)
            foreach (var column in table.Columns)
            {
                var nullable = column.IsNullable ? "?" : "";
                sb.AppendLine($"    public {column.CSharpType}{nullable} {column.PropertyName} {{ get; set; }}");
                sb.AppendLine();
            }

            // Propiedades de navegación (muchos-a-uno)
            var fks = foreignKeys.Where(fk => fk.ChildTable == table.TableName);
            foreach (var fk in fks)
            {
                var parentTable = tables.FirstOrDefault(t => t.TableName == fk.ParentTable);
                if (parentTable != null)
                {
                    var navPropName = parentTable.Name;
                    if (!table.Columns.Any(c => c.PropertyName == navPropName))
                    {
                        sb.AppendLine($"    public virtual {parentTable.Name} {navPropName} {{ get; set; }}");
                        sb.AppendLine();
                    }
                }
            }

            // Colecciones de navegación (uno-a-muchos)
            var childFks = foreignKeys.Where(fk => fk.ParentTable == table.TableName);
            if (childFks.Any())
            {
                var childGroups = childFks.GroupBy(fk => fk.ChildTable);
                foreach (var group in childGroups)
                {
                    var childTable = tables.FirstOrDefault(t => t.TableName == group.Key);
                    if (childTable != null)
                    {
                        var collectionName = childTable.Name + "s";
                        if (!table.Columns.Any(c => c.PropertyName == collectionName))
                        {
                            sb.AppendLine($"    public virtual ICollection<{childTable.Name}> {collectionName} {{ get; set; }} = new List<{childTable.Name}>();");
                            sb.AppendLine();
                        }
                    }
                }
            }

            sb.AppendLine($"}}");
            sb.AppendLine();
        }

        return sb.ToString();
    }

    // ============================================
    // Métodos auxiliares (sin cambios)
    // ============================================

    private List<TableSchema> GetTableSchemas()
    {
        var tables = new List<TableSchema>();

        using var connection = new SqlConnection(_connectionString);
        connection.Open();

        var tableNames = connection.Query<string>(@"
            SELECT TABLE_NAME 
            FROM INFORMATION_SCHEMA.TABLES 
            WHERE TABLE_TYPE = 'BASE TABLE' 
              AND TABLE_NAME NOT IN ('SchemaVersions')
            ORDER BY TABLE_NAME");

        foreach (var tableName in tableNames)
        {
            var table = new TableSchema
            {
                TableName = tableName,
                Name = ToPascalCase(ToSingular(tableName))
            };

            var columns = connection.Query<ColumnInfo>(@"
                SELECT 
                    COLUMN_NAME,
                    DATA_TYPE,
                    IS_NULLABLE,
                    CHARACTER_MAXIMUM_LENGTH,
                    NUMERIC_PRECISION,
                    NUMERIC_SCALE
                FROM INFORMATION_SCHEMA.COLUMNS
                WHERE TABLE_NAME = @TableName
                ORDER BY ORDINAL_POSITION", new { TableName = tableName });

            var pkColumns = connection.Query<string>(@"
                SELECT COLUMN_NAME
                FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
                WHERE TABLE_NAME = @TableName
                  AND CONSTRAINT_NAME IN (
                      SELECT CONSTRAINT_NAME
                      FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
                      WHERE TABLE_NAME = @TableName
                        AND CONSTRAINT_TYPE = 'PRIMARY KEY'
                  )", new { TableName = tableName });

            var pkList = pkColumns.ToHashSet();

            foreach (var col in columns)
            {
                var isPrimaryKey = pkList.Contains(col.COLUMN_NAME);
                var cSharpType = MapToCSharpType(col.DATA_TYPE, col.NUMERIC_PRECISION, col.NUMERIC_SCALE);
                var isNullable = col.IS_NULLABLE == "YES" && !isPrimaryKey;

                table.Columns.Add(new ColumnSchema
                {
                    ColumnName = col.COLUMN_NAME,
                    PropertyName = ToPascalCase(col.COLUMN_NAME),
                    CSharpType = cSharpType,
                    IsNullable = isNullable,
                    IsPrimaryKey = isPrimaryKey,
                    MaxLength = col.CHARACTER_MAXIMUM_LENGTH,
                    DataType = col.DATA_TYPE
                });
            }

            tables.Add(table);
        }

        return tables;
    }

    private List<ForeignKeyInfo> GetForeignKeys()
    {
        using var connection = new SqlConnection(_connectionString);
        connection.Open();

        var sql = @"
            SELECT 
                fk.name AS FKName,
                tp.name AS ParentTable,
                tr.name AS ChildTable
            FROM sys.foreign_keys fk
            INNER JOIN sys.tables tp ON fk.parent_object_id = tp.object_id
            INNER JOIN sys.tables tr ON fk.referenced_object_id = tr.object_id
            WHERE tp.name NOT IN ('SchemaVersions')
              AND tr.name NOT IN ('SchemaVersions')
            ORDER BY tp.name";

        return connection.Query<ForeignKeyInfo>(sql).ToList();
    }

    private string MapToCSharpType(string sqlType, int? precision, int? scale)
    {
        return sqlType.ToLower() switch
        {
            "int" or "integer" => "int",
            "bigint" => "long",
            "smallint" => "short",
            "tinyint" => "byte",
            "bit" => "bool",
            "datetime" or "datetime2" or "smalldatetime" or "date" => "DateTime",
            "time" => "TimeSpan",
            "decimal" or "money" or "smallmoney" => "decimal",
            "float" => "double",
            "real" => "float",
            "nvarchar" or "varchar" or "char" or "nchar" or "text" or "ntext" => "string",
            "uniqueidentifier" => "Guid",
            "binary" or "varbinary" or "image" => "byte[]",
            _ => "object"
        };
    }

    private string ToPascalCase(string input)
    {
        if (string.IsNullOrEmpty(input)) return input;
        var words = input.Split(new[] { '_', ' ', '-' }, StringSplitOptions.RemoveEmptyEntries);
        return string.Join("", words.Select(w => char.ToUpper(w[0]) + w.Substring(1).ToLower()));
    }

    private string ToSingular(string plural)
    {
        if (plural.EndsWith("es") && !plural.EndsWith("sses") && !plural.EndsWith("ies"))
            return plural.Substring(0, plural.Length - 2);
        if (plural.EndsWith("s") && !plural.EndsWith("ss"))
            return plural.Substring(0, plural.Length - 1);
        if (plural.EndsWith("ies"))
            return plural.Substring(0, plural.Length - 3) + "y";
        return plural;
    }

    private class TableSchema
    {
        public string TableName { get; set; } = string.Empty;
        public string Name { get; set; } = string.Empty;
        public List<ColumnSchema> Columns { get; set; } = new();
    }

    private class ColumnSchema
    {
        public string ColumnName { get; set; } = string.Empty;
        public string PropertyName { get; set; } = string.Empty;
        public string CSharpType { get; set; } = string.Empty;
        public bool IsNullable { get; set; }
        public bool IsPrimaryKey { get; set; }
        public int? MaxLength { get; set; }
        public string DataType { get; set; } = string.Empty;
    }

    private class ColumnInfo
    {
        public string COLUMN_NAME { get; set; } = string.Empty;
        public string DATA_TYPE { get; set; } = string.Empty;
        public string IS_NULLABLE { get; set; } = string.Empty;
        public int? CHARACTER_MAXIMUM_LENGTH { get; set; }
        public int? NUMERIC_PRECISION { get; set; }
        public int? NUMERIC_SCALE { get; set; }
    }

    private class ForeignKeyInfo
    {
        public string FKName { get; set; } = string.Empty;
        public string ParentTable { get; set; } = string.Empty;
        public string ChildTable { get; set; } = string.Empty;
    }
}