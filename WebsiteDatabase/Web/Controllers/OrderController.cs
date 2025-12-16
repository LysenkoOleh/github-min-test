using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using System.Security.Claims;
using WebsiteDatabase.Application.Contracts.OrderDTOs;
using WebsiteDatabase.Application.Services;

namespace WebsiteDatabase.Web.Controllers
{
    [Authorize]
    [ApiController]
    [Route("orders")]
    public class OrderController : ControllerBase
    {
        private readonly OrderService _orderService;
        private readonly LogService _logService;

        public OrderController(OrderService orderService,
            LogService logService) 
        {
            _orderService = orderService;
            _logService = logService;
        }

        #region Получение почты авторизованого
        private string? GetUserEmail()
        {
            return User.FindFirst("userEmail")?.Value;
        }

        #endregion

        [HttpPost("create-order")]
        public async Task<IActionResult> CreateOrder([FromBody]OrderRequest request)
        {
            await _orderService.Create(
                request.CustomerId,
                request.ManagerId,
                request.Price,
                request.Payment,
                request.Delivery,
                request.Implementation,
                request.productName);

            await _logService.Create("Create order", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok();
        }

        [HttpGet("orders-all")]
        public async Task<IActionResult> ReadAllOrders()
        {
            var orders = await _orderService.ReadAll();
            return Ok(orders);
        }

        [HttpGet("customer-orders")]
        public async Task<IActionResult> ReadCustomerOrders([FromQuery]string id)
        {
            var orders = await _orderService.ReadCustomerOrders(id);
            return Ok(orders);
        }

        [HttpDelete("delete-order")]
        public async Task<IActionResult> DeleteOrder([FromQuery]string id)
        {
            await _orderService.DeleteOrderAsync(id);
            await _logService.Create("Delete order", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok();
        }

        [HttpPut("update-implementation")]
        public async Task<IActionResult> UpdateImplementation([FromQuery]string id, [FromQuery]string implementation)
        {
            await _orderService.UpdateImplementation(id, implementation);
            await _logService.Create("Update order implementation", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok();
        }

        [HttpPut("update-payment-and-delivery")]
        public async Task<IActionResult> UpdatePaymentAndDelivery([FromBody]UpdatePaymentDeliveryRequest request)
        {
            await _orderService.UpdatePaymentAndDeliveryAsync(request.id, request.payment, request.delivery);
            await _logService.Create("Update order payment and delivery", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok();
        }
    }
}
