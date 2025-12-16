using Microsoft.Extensions.Options;
using Microsoft.IdentityModel.Tokens;
using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;
using WebsiteDatabase.Domain.Abstracts;
using WebsiteDatabase.Domain.Interfaces.Tokens;

namespace WebsiteDatabase.Infastracture.JwtService
{
    public class JwtProvider : IJwtProvider
    {
        private readonly JwtOptions _options;

        public JwtProvider(IOptions<JwtOptions> jwtOptions)
        {
            _options = jwtOptions.Value;
        }

        public string GenerateToken(User user)
        {
            if (user == null)
                throw new ArgumentNullException(nameof(user));

            if (user.Id == Guid.Empty)
                throw new ArgumentException("User ID is empty");

            if (string.IsNullOrWhiteSpace(user.Email))
                throw new ArgumentException("Email cannot be null or empty");

            if (string.IsNullOrWhiteSpace(user.Role))
                throw new ArgumentException("Role cannot be null or empty");

            Claim[] claims =
            {
                new Claim("userID", user.Id.ToString()),
                new Claim("userEmail", user.Email),
                new Claim("userRole", user.Role)
            };

            var signingCredentials = new SigningCredentials(
                new SymmetricSecurityKey(Encoding.UTF8.GetBytes(_options.SecretKey)),
                SecurityAlgorithms.HmacSha256);

            var token = new JwtSecurityToken(
                claims: claims,
                signingCredentials: signingCredentials,
                expires: DateTime.UtcNow.AddHours(_options.ExpiresHours));

            return new JwtSecurityTokenHandler().WriteToken(token);
        }

    }
}
