using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using System.Security.Claims;
using WebsiteDatabase.Application.Services;

namespace WebsiteDatabase.Web.Controllers
{
    [Authorize]
    [ApiController]
    [Route("products")]
    public class ProductController : ControllerBase
    {
        private readonly ProductService _productService;
        private readonly LogService _logService;
        public ProductController(ProductService productService, LogService logService)        
        {
            _productService = productService;
            _logService = logService;
        }

        #region Получение почты авторизованого
        private string? GetUserEmail()
        {
            return User.FindFirst("userEmail")?.Value;
        }
        #endregion

        [HttpGet("products-all")]
        public async Task<IActionResult> ReadAllProducts()
        {
            var products = await _productService.ReadAll();
            await _logService.Create("Read all products", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(products);
        }


        [HttpGet("products-to-high")]
        public async Task<IActionResult> ReadProductsToHigh()
        {
            var products = await _productService.ReadToHigher();
            await _logService.Create("Read products sorted to high", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(products);
        }

        [HttpGet("products-to-low")]
        public async Task<IActionResult> ReadProductsToLow() 
        {
            var products = await _productService.ReadToLower();
            await _logService.Create("Read products sorted to low", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(products);
        }

        [HttpGet("products-in-stock")]
        public async Task<IActionResult> ReadProductsInStock()
        {
            var products = await _productService.ReadInStock();
            await _logService.Create("Read products in stock", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(products);
        }
    }
}
