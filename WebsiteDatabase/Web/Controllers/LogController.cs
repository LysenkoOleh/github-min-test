using Microsoft.AspNetCore.Mvc;
using WebsiteDatabase.Application.Services;

namespace WebsiteDatabase.Web.Controllers
{
    [ApiController]
    [Route("logs")]
    public class LogController : ControllerBase
    {
        private readonly LogService _logService;

        public LogController(LogService logService) 
        {
            _logService = logService;
        }

        [HttpGet("logs-all")]
        public async Task<IActionResult> ReadAllLogs(CancellationToken ct)
        {
            var logs = await _logService.ReadAll();
            return Ok(logs);
        }

        [HttpGet("logs-by-time")]
        public async Task<IActionResult> ReadByTimeLogs([FromQuery] string start, [FromQuery] string end)
        {
            var logs = await _logService.ReadByTime(start, end);
            return Ok(logs);
        }

        [HttpGet("logs-by-editor")]
        public async Task<IActionResult> ReadByEditorLogs([FromQuery] string username)
        {
            var logs = await _logService.ReadByEditor(username);
            return Ok(logs);
        }
    }
}
