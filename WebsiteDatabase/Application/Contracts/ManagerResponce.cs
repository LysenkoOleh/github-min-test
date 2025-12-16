namespace WebsiteDatabase.Application.Contracts
{
    public record ManagerResponce(
        Guid Id, 
        string FullName, 
        string Phone, 
        string Email, 
        string PasswordHash, 
        string Role, 
        int OrderCount);
}
