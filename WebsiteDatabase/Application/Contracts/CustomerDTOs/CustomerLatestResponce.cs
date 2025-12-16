namespace WebsiteDatabase.Application.Contracts.CustomerDTOs
{
    public record CustomerLatestResponce(
        Guid id,
        string fullName,
        string phone,
        string email,
        string passwordHash,
        string role);
}
