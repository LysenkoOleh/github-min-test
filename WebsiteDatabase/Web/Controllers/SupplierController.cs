using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using WebsiteDatabase.Application.Contracts.SupplierDTOs;
using WebsiteDatabase.Application.Services;

namespace WebsiteDatabase.Web.Controllers
{
    [Authorize]
    [ApiController]
    [Route("suppliers")]
    public class SupplierController : ControllerBase
    {
        private readonly SupplierService _supplierService;
        private readonly LogService _logService;

        public SupplierController(SupplierService supplierService, LogService logService)
        {
            _logService = logService;
            _supplierService = supplierService;
        }
        #region Получение почты авторизованого админа
        private string? GetUserEmail()
        {
            return User.FindFirst("userEmail")?.Value;
        }

        #endregion

        [HttpPost("create-supplier")]
        public async Task<IActionResult> Create([FromBody]SupplierRequest request)
        {
            await _supplierService.Create(request.fullName, request.phone, request.companyName, request.adress);
            await _logService.Create("Create supplier", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok();
        }

        [HttpDelete("delete-supplier")]
        public async Task<IActionResult> Delete([FromQuery]string id)
        {
            await _supplierService.Delete(id);
            await _logService.Create("Delete supplier", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok();
        }

        [HttpGet("all-supplier")]
        public async Task<IActionResult> ReadAll()
        {
            var data = await _supplierService.ReadAll();
            await _logService.Create("Read all suppliers", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(data);
        }

        [HttpPost("update-supplier")]
        public async Task<IActionResult> Update([FromBody] SupplierUpdateRequest request)
        {
            await _supplierService.Update(request.id, request.type, request.newValue);
            await _logService.Create("Update supplier", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok();
        }

        [HttpGet("supplier-by-name")]
        public async Task<IActionResult> ReadByName([FromQuery]string fullName)
        {
            var data = await _supplierService.ReadByName(fullName);
            await _logService.Create("Read suppliers by name", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(data);
        }

    }
}
