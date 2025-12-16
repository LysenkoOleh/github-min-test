using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using System.Security.Claims;
using WebsiteDatabase.Application.Services;

namespace WebsiteDatabase.Web.Controllers
{
    [Authorize]
    [ApiController]
    [Route("managers")]
    public class ManagerController : ControllerBase
    {
        private readonly LogService _logService;
        private readonly ManagerService _managerService;

        public ManagerController(LogService logService, ManagerService managerService) 
        {
            _logService = logService;
            _managerService = managerService;
        }

        [HttpGet("managers-all")]
        public async Task<IActionResult> ReadAllManagers(CancellationToken ct)
        {
            var managers = await _managerService.ReadAll();
            await _logService.Create("Read managers", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(managers);
        }

        [HttpGet("manager-by-name")]
        public async Task<IActionResult> ReadManagerByName([FromQuery] string name, CancellationToken ct)
        {
            var managers = await _managerService.ReadByName(name);
            await _logService.Create("Read manager by name", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(managers);
        }

        [HttpGet("manager-by-email")]
        public async Task<IActionResult> ReadManagerByEmail([FromQuery] string email, CancellationToken ct)
        {
            var managers = await _managerService.ReadByEmail(email);
            await _logService.Create("Read manager by email", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(managers);
        }

        [HttpDelete("delete-manager")]
        public async Task<IActionResult> DeleteManager([FromQuery] string id, CancellationToken ct)
        {
            await _managerService.Delete(id);
            await _logService.Create("Delete manager", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok();
        }

        #region Получение почты авторизованого
        private string? GetUserEmail()
        {
            return User.FindFirst("userEmail")?.Value;
        }

        #endregion

    }
}
