using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using System.Security.Claims;
using WebsiteDatabase.Application.Services;

namespace WebsiteDatabase.Web.Controllers
{
    [Authorize]
    [ApiController]
    [Route("sales")]
    public class SaleController : ControllerBase
    {
        private readonly SaleService _saleService;
        private readonly LogService _logService;
        public SaleController(SaleService saleService, LogService logService)
        {
            _saleService = saleService;
            _logService = logService;
        }

        #region Получение почты авторизованого
        private string? GetUserEmail()
        {
            return User.Claims.FirstOrDefault(c => c.Type == "userEmail")?.Value;
        }

        #endregion

        [HttpGet("sales-by-customer")]
        public async Task<IActionResult> ReadSalesByCustomers([FromQuery] string id, CancellationToken ct)
        {
            var sales = await _saleService.ReadByCustomer(id);
            await _logService.Create("Read sales by customer", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(sales);
        }

        [HttpGet("sales-by-date")]
        public async Task<IActionResult> ReadSalesByDate([FromQuery] string date, CancellationToken ct)
        {
            var sales = await _saleService.ReadByDate(date);
            await _logService.Create("Read sales by date", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(sales);
        }

        [HttpGet("top-sales")]
        public async Task<IActionResult> ReadTopSales(CancellationToken ct)
        {
            var sales = await _saleService.ReadTopSales();
            await _logService.Create("Read top sales", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(sales);
        }

        [HttpGet("sales-all")]
        public async Task<IActionResult> ReadAllSales(CancellationToken ct)
        {
            var sales = await _saleService.ReadAll();
            await _logService.Create("Read all sales", GetUserEmail(), DateTime.UtcNow.ToString());
            return Ok(sales);
        }

        [HttpGet("sales-total-price")]
        public async Task<IActionResult> ReadSalesTotalPrice(CancellationToken ct)
        {
            var price = await _saleService.ReadOverallPrice();
            await _logService.Create("Read top sales price", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(price);
        }
    }
}
