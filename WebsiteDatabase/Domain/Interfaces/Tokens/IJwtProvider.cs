using WebsiteDatabase.Domain.Abstracts;

namespace WebsiteDatabase.Domain.Interfaces.Tokens
{
    public interface IJwtProvider
    {
        public string GenerateToken(User user);
    }
}
