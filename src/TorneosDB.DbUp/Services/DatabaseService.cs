using Microsoft.Data.SqlClient;
using Dapper;

namespace TorneosDB.DbUp.Services;

public static class DatabaseService
{
    private static string GetMasterConnection(string connectionString)
    {
        var builder = new SqlConnectionStringBuilder(connectionString);
        var databaseName = builder.InitialCatalog;
        builder.InitialCatalog = "master";
        return builder.ConnectionString;
    }

    private static string GetDatabaseName(string connectionString)
    {
        var builder = new SqlConnectionStringBuilder(connectionString);
        return builder.InitialCatalog;
    }

    // Opción 1: Verificar conexión
    public static bool TestConnection(string connectionString)
    {
        try
        {
            using var connection = new SqlConnection(connectionString);
            connection.Open();
            return true;
        }
        catch
        {
            return false;
        }
    }

    // Opción 2: Crear base de datos (conexión a master)
    public static bool CreateDatabase(string connectionString)
    {
        try
        {
            var masterConnection = GetMasterConnection(connectionString);
            var databaseName = GetDatabaseName(connectionString);

            using var connection = new SqlConnection(masterConnection);
            connection.Open();

            var checkCommand = $"SELECT COUNT(*) FROM sys.databases WHERE name = '{databaseName}'";
            var exists = connection.ExecuteScalar<int>(checkCommand) > 0;

            if (exists)
            {
                Console.WriteLine($"✓ La base de datos '{databaseName}' ya existe.");
                return true;
            }

            var createCommand = $"CREATE DATABASE [{databaseName}]";
            connection.Execute(createCommand);
            Console.WriteLine($"✓ Base de datos '{databaseName}' creada exitosamente.");
            return true;
        }
        catch (Exception ex)
        {
            Console.WriteLine($"✗ Error al crear la base de datos: {ex.Message}");
            return false;
        }
    }

    // Opción 4: Verificar tablas
    public static List<string> GetTables(string connectionString)
    {
        var tables = new List<string>();
        try
        {
            using var connection = new SqlConnection(connectionString);
            connection.Open();

            var query = @"
                SELECT TABLE_NAME 
                FROM INFORMATION_SCHEMA.TABLES 
                WHERE TABLE_TYPE = 'BASE TABLE' 
                ORDER BY TABLE_NAME";

            tables = connection.Query<string>(query).ToList();
        }
        catch (Exception ex)
        {
            Console.WriteLine($"✗ Error al obtener tablas: {ex.Message}");
        }
        return tables;
    }

    // Opción 5: Limpiar base de datos
    public static bool ResetDatabase(string connectionString, bool dropDatabase)
    {
        try
        {
            if (dropDatabase)
            {
                var masterConnection = GetMasterConnection(connectionString);
                var databaseName = GetDatabaseName(connectionString);

                using var connection = new SqlConnection(masterConnection);
                connection.Open();

                // Cambiar a single user para poder dropear
                connection.Execute($"ALTER DATABASE [{databaseName}] SET SINGLE_USER WITH ROLLBACK IMMEDIATE");
                connection.Execute($"DROP DATABASE [{databaseName}]");
                Console.WriteLine($"✓ Base de datos '{databaseName}' eliminada.");
            }
            else
            {
                using var connection = new SqlConnection(connectionString);
                connection.Open();

                // Desactivar restricciones
                connection.Execute("EXEC sp_MSforeachtable 'ALTER TABLE ? NOCHECK CONSTRAINT ALL'");

                // Obtener todas las tablas
                var tables = GetTables(connectionString);
                foreach (var table in tables)
                {
                    connection.Execute($"TRUNCATE TABLE [{table}]");
                    Console.WriteLine($"  - Tabla '{table}' truncada.");
                }

                // Reactivar restricciones
                connection.Execute("EXEC sp_MSforeachtable 'ALTER TABLE ? CHECK CONSTRAINT ALL'");
                Console.WriteLine($"✓ Todas las tablas truncadas.");
            }
            return true;
        }
        catch (Exception ex)
        {
            Console.WriteLine($"✗ Error al limpiar la base de datos: {ex.Message}");
            return false;
        }
    }

    // NUEVO: Recrear base de datos completa (DROP + CREATE + RUN SCRIPTS)
    // Esta función se usa desde la opción 9 del menú
    public static bool RecreateDatabase(string connectionString)
    {
        try
        {
            var masterConnection = GetMasterConnection(connectionString);
            var databaseName = GetDatabaseName(connectionString);

            using var connection = new SqlConnection(masterConnection);
            connection.Open();

            // Eliminar si existe
            var dropCommand = $"IF EXISTS (SELECT name FROM sys.databases WHERE name = '{databaseName}') " +
                              $"BEGIN ALTER DATABASE [{databaseName}] SET SINGLE_USER WITH ROLLBACK IMMEDIATE; " +
                              $"DROP DATABASE [{databaseName}]; END";
            connection.Execute(dropCommand);
            Console.WriteLine($"✓ Base de datos '{databaseName}' eliminada (si existía).");

            // Crear de nuevo
            var createCommand = $"CREATE DATABASE [{databaseName}]";
            connection.Execute(createCommand);
            Console.WriteLine($"✓ Base de datos '{databaseName}' creada.");

            return true;
        }
        catch (Exception ex)
        {
            Console.WriteLine($"✗ Error al recrear la base de datos: {ex.Message}");
            return false;
        }
    }
}