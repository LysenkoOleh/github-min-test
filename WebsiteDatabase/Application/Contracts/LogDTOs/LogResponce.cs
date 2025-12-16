namespace WebsiteDatabase.Application.Contracts.LogDTOs
{
    public record LogResponce(
        Guid Id,
        string Action,
        string UserName,
        DateTime Timestamp);
}
