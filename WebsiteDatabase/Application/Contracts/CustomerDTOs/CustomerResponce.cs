namespace WebsiteDatabase.Application.Contracts.CustomerDTOs
{
    public record CustomerResponce(
        Guid id,
        string fullName,
        string phone,
        string email,
        string passwordHash,
        string role,
        int ordersCount);
}