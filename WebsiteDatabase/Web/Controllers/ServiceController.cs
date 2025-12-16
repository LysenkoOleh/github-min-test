using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using WebsiteDatabase.Application.Services;
using WebsiteDatabase.Infastracture.Persistence.DatabaseRecover;

namespace WebsiteDatabase.Web.Controllers
{
    [ApiController]
    [Route("backup-database")]
    public class ServiceController : ControllerBase
    {
        private readonly DatabaseService _dbService;
        private readonly IWebHostEnvironment _env;
        private readonly LogService _logService;
        public ServiceController(DatabaseService dbService, IWebHostEnvironment env, LogService logService)
        {
            _dbService = dbService;
            _env = env;
            _logService = logService;
        }

        #region Получение почты авторизованого
        private string? GetUserEmail()
        {
            return User.Claims.FirstOrDefault(c => c.Type == "userEmail")?.Value;
        }
        #endregion

        [HttpPost("backup")]
        public async Task<IActionResult> Backup()
        {
            var backupPath = Path.Combine(_env.ContentRootPath, "Backups", $"backup_{DateTime.Now:yyyyMMdd_HHmmss}.sql");
            //Directory.CreateDirectory(Path.GetDirectoryName(backupPath));
            await _dbService.BackupDatabaseAsync(backupPath);
            await _logService.Create("Backup database state", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(new { message = "Backup created", path = backupPath });
        }

        [HttpPost("restore")]
        public async Task<IActionResult> Restore([FromForm] IFormFile file)
        {
            if (file == null || file.Length == 0)
                return BadRequest("File is empty");

            await _dbService.RestoreDatabaseAsync(file);
            await _logService.Create("Restore database state", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());

            return Ok(new { message = "Database restored successfully" });
        }

        [HttpGet("backup-all")]
        public async Task<IActionResult> GetBackupFiles()
        {
            var files = _dbService.GetBackupFileNames();
            await _logService.Create("Read backups", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(files);
        }

        [HttpPost("restore-by-name")]
        public async Task<IActionResult> RestoreByName([FromBody] string fileName)
        {
            await _dbService.RestoreDatabaseFromFileNameAsync(fileName);
            await _logService.Create("Restore database state from list", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(new { message = "Database restored successfully" });
        }
    }
}
