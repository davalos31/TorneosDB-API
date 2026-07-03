using Microsoft.Extensions.Configuration;

namespace TorneosDB.DbUp.Config;

public static class ConnectionStringHelper
{
    public static string GetConnectionString()
    {
        Console.WriteLine("🔍 Iniciando lectura de configuración...");

        var currentDirectory = Directory.GetCurrentDirectory();
        Console.WriteLine($"📁 Directorio actual: {currentDirectory}");

        var configPath = Path.Combine(currentDirectory, "appsettings.json");
        Console.WriteLine($"📄 Ruta del archivo: {configPath}");

        if (File.Exists(configPath))
        {
            Console.WriteLine("✅ El archivo appsettings.json EXISTE en esta ruta.");
        }
        else
        {
            Console.WriteLine("❌ El archivo appsettings.json NO EXISTE en esta ruta.");
            Console.WriteLine("   Intentando buscar en directorios superiores...");

            var basePath = currentDirectory;
            while (!File.Exists(Path.Combine(basePath, "appsettings.json")))
            {
                basePath = Directory.GetParent(basePath)?.FullName;
                if (string.IsNullOrEmpty(basePath))
                {
                    Console.WriteLine("❌ No se encontró appsettings.json en ninguna ruta superior.");
                    throw new FileNotFoundException("No se encontró appsettings.json en ninguna ruta superior.");
                }
                Console.WriteLine($"   Buscando en: {basePath}");
            }
            configPath = Path.Combine(basePath, "appsettings.json");
            Console.WriteLine($"✅ Archivo encontrado en: {configPath}");
        }

        Console.WriteLine("📖 Construyendo ConfigurationBuilder...");
        var builder = new ConfigurationBuilder()
            .SetBasePath(Path.GetDirectoryName(configPath)!)
            .AddJsonFile("appsettings.json", optional: false, reloadOnChange: true);

        var configuration = builder.Build();
        Console.WriteLine("✅ ConfigurationBuilder construido correctamente.");

        Console.WriteLine("🔍 Leyendo cadena de conexión 'DefaultConnection'...");
        var connectionString = configuration.GetConnectionString("DefaultConnection");

        if (string.IsNullOrEmpty(connectionString))
        {
            Console.WriteLine("❌ La cadena de conexión NO se encontró en appsettings.json");
            throw new InvalidOperationException("No se encontró la cadena de conexión en appsettings.json");
        }

        Console.WriteLine($"✅ Cadena de conexión leída: {connectionString}");
        return connectionString;
    }
}