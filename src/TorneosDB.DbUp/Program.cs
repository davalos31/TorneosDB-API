using System.Text;
using TorneosDB.DbUp.Config;
using TorneosDB.DbUp.Extensions;
using TorneosDB.DbUp.Services;

namespace TorneosDB.DbUp;

class Program
{
    private static readonly string _connectionString = ConnectionStringHelper.GetConnectionString();
    private static readonly ModelGeneratorService _modelGenerator = new(_connectionString);

    static void Main()
    {
        Console.Title = "TorneosDB - DbUp Console";
        Console.ForegroundColor = ConsoleColor.Cyan;
        Console.WriteLine("═══════════════════════════════════════════════════════════");
        Console.WriteLine("         TORNEOSDB - ADMINISTRADOR DE BASE DE DATOS       ");
        Console.WriteLine("═══════════════════════════════════════════════════════════");
        Console.ResetColor();

        while (true)
        {
            ShowMenu();
            var option = Console.ReadLine()?.Trim();

            switch (option)
            {
                case "1": TestConnection(); break;
                case "2": CreateDatabase(); break;
                case "3": RunScripts(); break;
                case "4": VerifyTables(); break;
                case "5": ResetDatabase(); break;
                case "6": GenerateModelFile(); break;
                case "7": ShowProjectStructure(); break;
                case "8": SaveModelsToDomain(); break;
                case "9": RecreateDatabaseAndRunScripts(); break;
                case "0":
                    Console.WriteLine("¡Hasta luego!");
                    return;
                default:
                    Console.WriteLine("Opción no válida. Intente de nuevo.");
                    break;
            }

            Console.WriteLine("\nPresione cualquier tecla para continuar...");
            Console.ReadKey();
            Console.Clear();
        }
    }

    static void ShowMenu()
    {
        Console.ForegroundColor = ConsoleColor.Yellow;
        Console.WriteLine("\n📋 MENÚ PRINCIPAL");
        Console.ResetColor();
        Console.WriteLine("  1. Verificar conexión con la base de datos");
        Console.WriteLine("  2. Crear base de datos");
        Console.WriteLine("  3. Poblar base de datos (ejecutar scripts)");
        Console.WriteLine("  4. Verificar tablas existentes");
        Console.WriteLine("  5. Limpiar / Resetear base de datos");
        Console.WriteLine("  6. Generar modelos en archivo .txt");
        Console.WriteLine("  7. Mostrar estructura del proyecto");
        Console.WriteLine("  8. Guardar modelos en Domain/Entities");
        Console.WriteLine("  9. 🚀 RECREAR BASE DE DATOS (DROP + CREATE + SCRIPTS)");
        Console.WriteLine("  0. Salir");
        Console.Write("\nSeleccione una opción: ");
    }

    // Opción 1
    static void TestConnection()
    {
        Console.WriteLine("\n🔍 Verificando conexión...");
        if (DatabaseService.TestConnection(_connectionString))
        {
            Console.ForegroundColor = ConsoleColor.Green;
            Console.WriteLine("✓ Conexión exitosa a la base de datos.");
            Console.ResetColor();
        }
        else
        {
            Console.ForegroundColor = ConsoleColor.Red;
            Console.WriteLine("✗ No se pudo establecer conexión. Verifique la cadena de conexión.");
            Console.ResetColor();
        }
    }

    // Opción 2
    static void CreateDatabase()
    {
        Console.WriteLine("\n📦 Creando base de datos...");
        DatabaseService.CreateDatabase(_connectionString);
    }

    // Opción 3
    static void RunScripts()
    {
        Console.WriteLine("\n📜 Verificando existencia de la base de datos...");
        DatabaseService.CreateDatabase(_connectionString);

        Console.WriteLine("\n📜 Ejecutando scripts SQL...");
        var upgrader = DbUpExtensions.BuildUpgradeEngine(_connectionString);
        var result = upgrader.PerformUpgrade();

        if (result.Successful)
        {
            Console.ForegroundColor = ConsoleColor.Green;
            Console.WriteLine("✓ Scripts ejecutados correctamente.");
            Console.ResetColor();
        }
        else
        {
            Console.ForegroundColor = ConsoleColor.Red;
            Console.WriteLine($"✗ Error al ejecutar scripts: {result.Error.Message}");
            Console.ResetColor();
        }
    }

    // Opción 4
    static void VerifyTables()
    {
        Console.WriteLine("\n📋 Verificando tablas...");
        var tables = DatabaseService.GetTables(_connectionString);

        if (tables.Any())
        {
            Console.ForegroundColor = ConsoleColor.Green;
            Console.WriteLine($"✓ Se encontraron {tables.Count} tablas:");
            Console.ResetColor();
            foreach (var table in tables)
            {
                Console.WriteLine($"  - {table}");
            }
        }
        else
        {
            Console.ForegroundColor = ConsoleColor.Red;
            Console.WriteLine("✗ No se encontraron tablas. La base de datos podría estar vacía.");
            Console.ResetColor();
        }
    }

    // Opción 5
    static void ResetDatabase()
    {
        Console.WriteLine("\n⚠️  ADVERTENCIA: Esta acción eliminará TODOS los datos.");
        Console.Write("¿Desea eliminar toda la base de datos (DROP) o solo truncar tablas (TRUNCATE)? [DROP/TRUNCATE]: ");
        var action = Console.ReadLine()?.Trim().ToUpper();

        if (action != "DROP" && action != "TRUNCATE")
        {
            Console.WriteLine("Opción no válida. Operación cancelada.");
            return;
        }

        Console.Write("¿Está seguro de continuar? (s/N): ");
        var confirm = Console.ReadLine()?.Trim().ToUpper();

        if (confirm != "S")
        {
            Console.WriteLine("Operación cancelada.");
            return;
        }

        var dropDatabase = action == "DROP";
        DatabaseService.ResetDatabase(_connectionString, dropDatabase);
    }

    // Opción 6
    static void GenerateModelFile()
    {
        Console.WriteLine("\n📝 Generando archivo de modelos...");
        var modelText = _modelGenerator.GenerateModelsText();
        var outputPath = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "ModelosGenerados.txt");

        File.WriteAllText(outputPath, modelText);
        Console.ForegroundColor = ConsoleColor.Green;
        Console.WriteLine($"✓ Modelos generados en: {outputPath}");
        Console.ResetColor();
    }

    // Opción 7
    static void ShowProjectStructure()
    {
        Console.WriteLine("\n📁 Estructura del proyecto:");
        var rootPath = Directory.GetCurrentDirectory();
        DisplayDirectoryTree(rootPath, "", 0);
    }

    static void DisplayDirectoryTree(string path, string prefix, int depth)
    {
        if (depth > 3) return;

        var dirs = Directory.GetDirectories(path).Select(Path.GetFileName).OrderBy(d => d);
        var files = Directory.GetFiles(path).Select(Path.GetFileName).OrderBy(f => f);

        var entries = dirs.Select(d => (Name: d, IsDir: true))
                         .Concat(files.Select(f => (Name: f, IsDir: false)))
                         .OrderBy(e => e.IsDir ? 0 : 1)
                         .ThenBy(e => e.Name);

        int count = 0;
        int total = entries.Count();

        foreach (var entry in entries)
        {
            count++;
            var isLast = count == total;
            var connector = isLast ? "└── " : "├── ";

            if (entry.IsDir)
            {
                Console.WriteLine($"{prefix}{connector}📁 {entry.Name}/");
                var newPrefix = prefix + (isLast ? "    " : "│   ");
                DisplayDirectoryTree(Path.Combine(path, entry.Name), newPrefix, depth + 1);
            }
            else
            {
                var extension = Path.GetExtension(entry.Name).ToLower();
                var icon = extension switch
                {
                    ".cs" => "📄",
                    ".sql" => "📜",
                    ".json" => "⚙️",
                    ".csproj" => "🛠️",
                    ".sln" => "📦",
                    _ => "📄"
                };
                Console.WriteLine($"{prefix}{connector}{icon} {entry.Name}");
            }
        }
    }

    // Opción 8 - CORREGIDA
    static void SaveModelsToDomain()
    {
        Console.WriteLine("\n💾 Guardando modelos en Domain/Entities...");

        var modelFilePath = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "ModelosGenerados.txt");
        if (!File.Exists(modelFilePath))
        {
            Console.ForegroundColor = ConsoleColor.Red;
            Console.WriteLine("✗ El archivo 'ModelosGenerados.txt' no existe. Ejecute la Opción 6 primero.");
            Console.ResetColor();
            return;
        }

        var modelText = File.ReadAllText(modelFilePath);
        var classes = ExtractClasses(modelText);

        if (!classes.Any())
        {
            Console.ForegroundColor = ConsoleColor.Red;
            Console.WriteLine("✗ No se encontraron clases en el archivo.");
            Console.ResetColor();
            return;
        }

        // Ruta corregida: subir 4 niveles y luego "TorneosDB.Domain\Entities"
        var domainPath = Path.Combine(
            AppDomain.CurrentDomain.BaseDirectory,
            "..", "..", "..", "..",
            "TorneosDB.Domain",
            "Entities"
        );

        domainPath = Path.GetFullPath(domainPath);

        if (!Directory.Exists(domainPath))
        {
            Console.ForegroundColor = ConsoleColor.Red;
            Console.WriteLine($"✗ No se encontró la carpeta: {domainPath}");
            Console.ResetColor();
            return;
        }

        foreach (var classData in classes)
        {
            var fileName = $"{classData.ClassName}.cs";
            var filePath = Path.Combine(domainPath, fileName);

            var content = $"namespace TorneosDB.Domain.Entities;\n\n{classData.Code}";

            if (File.Exists(filePath))
            {
                Console.Write($"  - {fileName} ya existe. ¿Sobrescribir? (s/N): ");
                var overwrite = Console.ReadLine()?.Trim().ToUpper();
                if (overwrite != "S")
                {
                    Console.WriteLine($"    → Saltado.");
                    continue;
                }
            }

            File.WriteAllText(filePath, content);
            Console.WriteLine($"  ✓ {fileName} guardado.");
        }

        Console.ForegroundColor = ConsoleColor.Green;
        Console.WriteLine($"✓ Se guardaron {classes.Count} modelos en Domain/Entities.");
        Console.ResetColor();
    }

    // Nuevo método de extracción de clases mejorado (sin depender de "CLASE:")
    static List<(string ClassName, string Code)> ExtractClasses(string text)
    {
        var classes = new List<(string, string)>();
        var lines = text.Split(new[] { '\n', '\r' }, StringSplitOptions.RemoveEmptyEntries);
        var sb = new StringBuilder();
        int braceCount = 0;
        bool insideClass = false;
        string currentClassName = "";

        foreach (var line in lines)
        {
            // Detectar inicio de clase
            if (!insideClass)
            {
                var trimmed = line.Trim();
                if (trimmed.StartsWith("public class ") || trimmed.StartsWith("public abstract class ") || trimmed.StartsWith("public sealed class "))
                {
                    // Extraer nombre de clase
                    var parts = trimmed.Split(new[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
                    // parts: ["public", "class", "Nombre"] o ["public", "abstract", "class", "Nombre"]
                    int classIndex = Array.IndexOf(parts, "class");
                    if (classIndex >= 0 && classIndex + 1 < parts.Length)
                    {
                        currentClassName = parts[classIndex + 1];
                        // Quitar posibles herencias o interfaces
                        if (currentClassName.Contains(':'))
                            currentClassName = currentClassName.Split(':')[0].Trim();
                        if (currentClassName.Contains('<'))
                            currentClassName = currentClassName.Split('<')[0].Trim();
                        if (currentClassName.Contains('{'))
                            currentClassName = currentClassName.Split('{')[0].Trim();

                        insideClass = true;
                        braceCount = 0;
                        sb.Clear();
                    }
                }
            }

            if (insideClass)
            {
                sb.AppendLine(line);
                // Contar llaves
                braceCount += line.Count(c => c == '{') - line.Count(c => c == '}');

                if (braceCount == 0 && line.Trim().EndsWith("}"))
                {
                    // Fin de la clase
                    var classCode = sb.ToString().TrimEnd();
                    classes.Add((currentClassName, classCode));
                    insideClass = false;
                    currentClassName = "";
                }
            }
        }

        return classes;
    }

    // Opción 9
    static void RecreateDatabaseAndRunScripts()
    {
        Console.WriteLine("\n🚀 RECREANDO BASE DE DATOS COMPLETA");
        Console.WriteLine("   Esta acción ELIMINARÁ y volverá a crear la base de datos");
        Console.Write("   ¿Está seguro de continuar? (s/N): ");
        var confirm = Console.ReadLine()?.Trim().ToUpper();

        if (confirm != "S")
        {
            Console.WriteLine("Operación cancelada.");
            return;
        }

        Console.WriteLine("\n📦 Eliminando y creando base de datos...");
        if (!DatabaseService.RecreateDatabase(_connectionString))
        {
            Console.WriteLine("✗ No se pudo recrear la base de datos. Abortando.");
            return;
        }

        Console.WriteLine("\n📜 Ejecutando scripts SQL...");
        var upgrader = DbUpExtensions.BuildUpgradeEngine(_connectionString);
        var result = upgrader.PerformUpgrade();

        if (result.Successful)
        {
            Console.ForegroundColor = ConsoleColor.Green;
            Console.WriteLine("✓ Base de datos recreada y scripts ejecutados correctamente.");
            Console.ResetColor();
        }
        else
        {
            Console.ForegroundColor = ConsoleColor.Red;
            Console.WriteLine($"✗ Error al ejecutar scripts: {result.Error.Message}");
            Console.ResetColor();
        }
    }
}