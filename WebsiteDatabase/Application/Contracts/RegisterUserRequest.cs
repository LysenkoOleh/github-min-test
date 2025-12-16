namespace WebsiteDatabase.Application.Contracts
{
    public record RegisterUserRequest(
        string fullname, 
        string phone, 
        string email, 
        string password, 
        string role);
}
