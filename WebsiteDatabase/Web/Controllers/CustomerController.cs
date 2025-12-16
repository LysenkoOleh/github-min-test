using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using WebsiteDatabase.Application.Services;

namespace WebsiteDatabase.Web.Controllers
{
    [Authorize]
    [ApiController]
    [Route("customer")]
    public class CustomerController : ControllerBase
    {
        private readonly CustomerService _customerService;
        private readonly LogService _logService;
        public CustomerController(LogService logService, CustomerService customerService) 
        {
            _logService = logService;
            _customerService = customerService;
        }

        #region Получение почты авторизованого админа
        private string? GetUserEmail()
        {
            return User.FindFirst("userEmail")?.Value;
        }

        #endregion

        [HttpDelete("delete-customer-data")]
        public async Task<IActionResult> DeleteCustomerData([FromQuery] string id)
        {
            await _customerService.Delete(id);
            await _logService.Create("Delete customer data", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok();
        }

        [HttpGet("customers-latest")]
        public async Task<IActionResult> ReadLatestMonth(CancellationToken ct)
        {
            var customers = await _customerService.ReadLatestOrders();
            await _logService.Create("Read latest customer orders", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(customers);
        }

        [HttpGet("customer-all")]
        public async Task<IActionResult> ReadCustomers(CancellationToken ct)
        {
            var customers = await _customerService.ReadAll();
            await _logService.Create("Read all customers", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(customers);
        }

        [HttpGet("customer-by-phone")]
        public async Task<IActionResult> ReadByPhone([FromQuery] string phone, CancellationToken ct)
        {
            var customers = await _customerService.ReadByPhone(phone);
            await _logService.Create("Read all customers", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(customers);
        }

        [HttpGet("customer-by-name")]
        public async Task<IActionResult> ReadByName([FromQuery] string name, CancellationToken ct)
        {
            var customers = await _customerService.ReadByName(name);
            await _logService.Create("Read all customers", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(customers);
        }
    }
}
