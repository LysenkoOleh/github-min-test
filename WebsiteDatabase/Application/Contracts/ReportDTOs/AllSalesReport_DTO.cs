namespace WebsiteDatabase.Application.Contracts.ReportDTOs
{
    public record AllSalesReport_DTO(
        string productName,
        string customer_name,
        int quantity,
        DateTime saleDate,
        decimal totalPrice);
}
