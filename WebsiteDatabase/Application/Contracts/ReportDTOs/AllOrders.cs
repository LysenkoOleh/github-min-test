namespace WebsiteDatabase.Application.Contracts.ReportDTOs
{
    public record AllOrders(string customer_name, string manager_name, string post, string status, string payment, DateTime data);
}
