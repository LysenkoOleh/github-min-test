namespace WebsiteDatabase.Domain.Interfaces.Auth
{
    public interface IPasswordHasher
    {
        string GenerateToken(string password);
        bool Verify(string password, string hashedPassword);
    }
}
