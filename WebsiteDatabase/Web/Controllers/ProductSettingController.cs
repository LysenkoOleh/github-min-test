using Microsoft.AspNetCore.Mvc;
using WebsiteDatabase.Application.Services;
using WebsiteDatabase.Application.Contracts.ProductDTOs;
using Microsoft.AspNetCore.Authorization;

namespace WebsiteDatabase.Web.Controllers
{
    [Authorize]
    [ApiController]
    [Route("product-settings")]
    public class ProductSettingController : ControllerBase
    {
        private readonly ProductService _productService;
        private readonly LogService _logService;
        public ProductSettingController(ProductService productService, LogService logService)
        {
            _productService = productService;
            _logService = logService;
        }

        private string? GetUserEmail()
        {
            return User.FindFirst("userEmail")?.Value;
        }


        [HttpPost("product-create")]
        public async Task<IActionResult> CreateProduct([FromBody]ProductRequest request)
        {
            await _productService.Create(request.name, request.desc, request.price, request.image_url);
            await _logService.Create("Create product", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok();
        }

        [HttpDelete("product-delete")]
        public async Task<IActionResult> DeleteProduct([FromQuery]string id)
        {
            await _productService.Delete(id);
            await _logService.Create("Delete product", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok();
        }

        [HttpDelete("product-update")]
        public async Task<IActionResult> UpdateProduct([FromBody]ProductRequestUpdate request)
        {
            await _productService.Update(request.id, request.type, request.newValue);
            await _logService.Create("Update product", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok();
        }

        [HttpGet("products-all")]
        public async Task<IActionResult> ReadAllPr()
        {
            var data = await _productService.ReadAll(); 
            await _logService.Create("Read product settings", GetUserEmail() ?? "unknown", DateTime.UtcNow.ToString());
            return Ok(data);
        }
    }
}
