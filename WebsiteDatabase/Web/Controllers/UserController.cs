using Microsoft.AspNetCore.Mvc;
using WebsiteDatabase.Application.Contracts;
using WebsiteDatabase.Application.Contracts.LoginDTOs;
using WebsiteDatabase.Application.Services;

namespace WebsiteDatabase.Web.Controllers
{
    [ApiController]
    [Route("authorization")]
    public class UserController : ControllerBase
    {
        private readonly UserService userService1;
        public UserController(UserService userService)
        {
            userService1 = userService;
        }

        [HttpPost("registration")]
        public async Task<IActionResult> Register(
            [FromBody]RegisterUserRequest request)
        {
            await userService1.Register(request.fullname, request.phone, request.email, request.password, request.role);
            return Ok("Registered");
        }

        [HttpPost("login")]
        public async Task<IActionResult> Login(
            [FromBody]LoginUserRequest request)
        {
            var token = await userService1.Login(request.email, request.password);
            HttpContext.Response.Cookies.Append("crazy-token", token);

            return Ok(token);
        }
    }
}
