using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using System.Security.Claims;
using WebsiteDatabase.Application.Contracts.StockDTOs;
using WebsiteDatabase.Application.Services;

namespace WebsiteDatabase.Web.Controllers
{
    [Authorize]
    [ApiController]
    [Route("stock")]
    public class StockController : ControllerBase
    {
        private readonly StockService _stockService;
        private readonly LogService _logService;

        public StockController(StockService stockService, LogService logService)
        {
            _stockService = stockService;
            _logService = logService;
        }

        [HttpPost("create-stock-item")]
        public async Task<IActionResult> CreateItemInStock([FromBody] StockRequest request, CancellationToken ct)
        {
            await _stockService.Create(request.productCode, request.supplierId, request.quantity, request.arrivalDate);
            await _logService.Create("Create stock item", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok();
        }

        [HttpPut("update-stock-item")]
        public async Task<IActionResult> Update([FromBody] StockUpdateRequest request, CancellationToken ct)
        {
            await _stockService.Update(request.id, request.type, request.newValue);
            await _logService.Create("Update stock item", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok();
        }

        [HttpDelete("delete-stock-item")]
        public async Task<IActionResult> DeleteItemFromStock([FromQuery] string id, CancellationToken ct)
        {
            await _stockService.Delete(id);
            await _logService.Create("Delete stock item", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok();
        }

        [HttpGet("all-stock")]
        public async Task<IActionResult> Read(CancellationToken ct)
        {
            var stock = await _stockService.ReadAll();
            await _logService.Create("Read stock", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(stock);
        }

        [HttpGet("stock-by-low")]
        public async Task<IActionResult> ReadLow(CancellationToken ct)
        {
            var stock = await _stockService.ReadByLow();
            await _logService.Create("Read low of stock", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(stock);
        }

        [HttpGet("stock-by-high")]
        public async Task<IActionResult> ReadHigh(CancellationToken ct)
        {
            var stock = await _stockService.ReadByHigh();
            await _logService.Create("Read high of stock", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(stock);
        }

        [HttpGet("stock-by-code")]
        public async Task<IActionResult> ReadByCode([FromQuery] string productCode, CancellationToken ct)
        {
            var stock = await _stockService.ReadByCode(productCode);
            await _logService.Create("Read stock by code", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(stock);
        }

        #region Получение почты авторизованого админа
        private string? GetUserEmail()
        {
            return User.FindFirst("userEmail")?.Value;
        }

        #endregion
    }
}
