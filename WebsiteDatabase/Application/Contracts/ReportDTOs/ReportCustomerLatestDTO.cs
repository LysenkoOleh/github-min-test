namespace WebsiteDatabase.Application.Contracts.ReportDTOs
{
    public record ReportCustomerLatestDTO(Guid id, string fullname, string phone, int orderCount);
}
