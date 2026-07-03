using DbUp;
using DbUp.Engine;
using DbUp.Engine.Output;
using DbUp.Support;

namespace TorneosDB.DbUp.Extensions;

public static class DbUpExtensions
{
    public static UpgradeEngine BuildUpgradeEngine(string connectionString)
    {
        var upgrader = DeployChanges.To
            .SqlDatabase(connectionString)
            .WithScriptsFromFileSystem(Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Scripts"))
            .LogToConsole()
            .WithTransaction()
            .WithExecutionTimeout(TimeSpan.FromMinutes(5))
            .JournalToSqlTable("dbo", "SchemaVersions")
            .Build();

        return upgrader;
    }
}