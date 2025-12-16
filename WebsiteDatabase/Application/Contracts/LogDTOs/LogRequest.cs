namespace WebsiteDatabase.Application.Contracts.LogDTOs
{
    public record LogRequest(string action, string userName, DateTime timestamp);
}
