using BCrypt.Net;
using WebsiteDatabase.Domain.Interfaces.Auth;

namespace WebsiteDatabase.Infastracture.JwtService
{
    public class PasswordHasher : IPasswordHasher
    {
        public string GenerateToken(string password) =>
            BCrypt.Net.BCrypt.EnhancedHashPassword(password);

        public bool Verify(string password, string hashedPassword) =>
            BCrypt.Net.BCrypt.EnhancedVerify(password, hashedPassword);
    }
}
