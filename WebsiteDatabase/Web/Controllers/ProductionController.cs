using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using System.Security.Claims;
using WebsiteDatabase.Application.Contracts.ProductionDTOs;
using WebsiteDatabase.Application.Services;
using WebsiteDatabase.Domain.Abstracts;

namespace WebsiteDatabase.Web.Controllers
{
    [Authorize]
    [ApiController]
    [Route("production")]
    public class ProductionController : ControllerBase
    {
        private readonly ProductionService _productionService;
        private readonly LogService _logService;
        public ProductionController(ProductionService productionService, LogService logService)
        {
            _productionService = productionService;
            _logService = logService;
        }

        #region Получение почты авторизованого
        private string? GetUserEmail()
        {
            return User.FindFirst("userEmail")?.Value;
        }

        #endregion

        [HttpPost("create-production-request")]
        public async Task<IActionResult> CreateProductionItem([FromBody] ProductionRequest request, CancellationToken ct)
        {
            await _productionService.Create(request.productCode, request.quantity, request.startDate, request.endDate);
            await _logService.Create("Create production item", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok();
        }

        [HttpDelete("delete-production-item")]
        public async Task<IActionResult> DeleteProductionItem([FromQuery] string id, CancellationToken ct)
        {
            await _productionService.Delete(id);
            await _logService.Create("Delete production item", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok("Successfully");
        }

        [HttpPost("update-production-item")]
        public async Task<IActionResult> UpdateProductionItem([FromBody] ProductionUpdateRequest request, CancellationToken ct)
        {
            await _productionService.Update(request.id, request.type, request.newValue);
            await _logService.Create("Update production item", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok("Successfully");
        }

        [HttpGet("production-all")]
        public async Task<IActionResult> ReadAll(CancellationToken ct)
        {
            var productions = await _productionService.ReadAll();
            await _logService.Create("Read production", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(productions);
        }

        [HttpGet("production-by-code")]
        public async Task<IActionResult> ReadByProductionCode([FromQuery] string code, CancellationToken ct)
        {
            var productions = await _productionService.ReadByCode(code);
            await _logService.Create("Read production by code", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(productions);
        }

        [HttpGet("production-by-date")]
        public async Task<IActionResult> ReadByDate([FromQuery] string startDate, [FromQuery] string endDate, CancellationToken ct)
        {
            var productions = await _productionService.ReadByDates(startDate, endDate);
            await _logService.Create("Read production by date", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(productions);
        }

        [HttpGet("production-latest-week")]
        public async Task<IActionResult> ReadLatestWeek(CancellationToken ct)
        {
            var productions = await _productionService.ReadBLatestweek();
            await _logService.Create("Read latest week production", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(productions);
        }

        [HttpGet("production-by-quantity")]
        public async Task<IActionResult> ReadByQuantity(CancellationToken ct)
        {
            var productions = await _productionService.ReadByQuantity();
            await _logService.Create("Read production quantity", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(productions);
        }
    }
}
