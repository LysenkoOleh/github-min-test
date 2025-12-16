namespace WebsiteDatabase.Application.Contracts.OrderDTOs
{
    public record OrderInfoResponce(
        Guid id,
        Guid productCode,
        string managerName,
        DateTime orderDate,
        decimal price,
        int quantity,
        string image_url,
        string implementation);
}
