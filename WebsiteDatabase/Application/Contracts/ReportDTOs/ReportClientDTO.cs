namespace WebsiteDatabase.Application.Contracts.ReportDTOs
{
    public record ReportClientDTO(Guid Id, string Customer_FullName, string Manager_FullName, DateTime OrderDate, string Implementation);
}
