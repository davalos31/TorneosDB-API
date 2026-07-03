namespace TorneosDB.DbUp.Config;

public static class DbUpConfig
{
    public static string ScriptsFolderPath => Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Scripts");

    public static string SchemaVersionsTable => "SchemaVersions";
}