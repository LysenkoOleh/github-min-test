using Microsoft.Extensions.Configuration;
using System;
using System.Diagnostics;
using System.IO;
using System.Threading.Tasks;

namespace WebsiteDatabase.Infastracture.Persistence.DatabaseRecover
{
    public class DatabaseService
    {
        private readonly IConfiguration _configuration;
        private readonly IWebHostEnvironment _env;

        public DatabaseService(IConfiguration configuration, IWebHostEnvironment env)
        {
            _configuration = configuration;
            _env = env;
        }

        public async Task BackupDatabaseAsync(string backupPath)
        {
            var username = _configuration["Database:Username"];
            var dbName = _configuration["Database:Name"];
            var host = _configuration["Database:Host"];
            var port = _configuration["Database:Port"];
            var password = _configuration["Database:Password"];

            var pgDumpPath = @"D:\Databases\POSTGRES\bin\pg_dump.exe";

            var process = new Process
            {
                StartInfo = new ProcessStartInfo
                {
                    FileName = pgDumpPath,
                    Arguments = $"-U {username} -h {host} -p {port} -d {dbName} -c",
                    RedirectStandardOutput = true,
                    RedirectStandardError = true,
                    UseShellExecute = false,
                    CreateNoWindow = true,
                    Environment =
            {
                ["PGPASSWORD"] = password
            }
                }
            };

            using var outputFile = new FileStream(backupPath, FileMode.Create, FileAccess.Write);
            process.Start();

            await process.StandardOutput.BaseStream.CopyToAsync(outputFile);
            await process.WaitForExitAsync();

            if (process.ExitCode != 0)
            {
                string error = await process.StandardError.ReadToEndAsync();
                throw new Exception($"Backup failed: {error}");
            }
        }

        public List<string> GetBackupFileNames()
        {
            var backupDirectory = Path.Combine(_env.ContentRootPath, "Backups");

            if (!Directory.Exists(backupDirectory))
                return new List<string>();

            return Directory.GetFiles(backupDirectory, "*.sql")
                            .Select(Path.GetFileName)
                            .OrderByDescending(f => f)
                            .ToList();
        }


        public async Task RestoreDatabaseAsync(IFormFile backupFile)
        {
            var tempPath = Path.GetTempFileName();

            // Сохраняем файл на диск
            using (var stream = new FileStream(tempPath, FileMode.Create))
            {
                await backupFile.CopyToAsync(stream);
            }

            var username = _configuration["Database:Username"];
            var dbName = _configuration["Database:Name"];
            var host = _configuration["Database:Host"];
            var port = _configuration["Database:Port"];
            var password = _configuration["Database:Password"];

            var psqlPath = @"D:\Databases\POSTGRES\bin\psql.exe";

            var process = new Process
            {
                StartInfo = new ProcessStartInfo
                {
                    FileName = psqlPath,
                    Arguments = $"-U {username} -h {host} -p {port} -d {dbName} -f \"{tempPath}\"",
                    RedirectStandardOutput = true,
                    RedirectStandardError = true,
                    UseShellExecute = false,
                    CreateNoWindow = true,
                    Environment =
            {
                ["PGPASSWORD"] = password
            }
                }
            };

            process.Start();
            await process.WaitForExitAsync();

            if (process.ExitCode != 0)
            {
                string error = await process.StandardError.ReadToEndAsync();
                throw new Exception($"Restore failed: {error}");
            }

            File.Delete(tempPath);
        }

        public async Task RestoreDatabaseFromFileNameAsync(string fileName)
        {
            var backupPath = Path.Combine(_env.ContentRootPath, "Backups", fileName);

            if (!File.Exists(backupPath))
                throw new FileNotFoundException("Backup file not found");

            var username = _configuration["Database:Username"];
            var dbName = _configuration["Database:Name"];
            var host = _configuration["Database:Host"];
            var port = _configuration["Database:Port"];
            var password = _configuration["Database:Password"];
            var psqlPath = @"D:\Databases\POSTGRES\bin\psql.exe";

            var process = new Process
            {
                StartInfo = new ProcessStartInfo
                {
                    FileName = psqlPath,
                    Arguments = $"-U {username} -h {host} -p {port} -d {dbName} -f \"{backupPath}\"",
                    RedirectStandardOutput = true,
                    RedirectStandardError = true,
                    UseShellExecute = false,
                    CreateNoWindow = true,
                    Environment =
            {
                ["PGPASSWORD"] = password
            }
                }
            };

            process.Start();
            await process.WaitForExitAsync();

            if (process.ExitCode != 0)
            {
                string error = await process.StandardError.ReadToEndAsync();
                throw new Exception($"Restore failed: {error}");
            }
        }
    }
}
