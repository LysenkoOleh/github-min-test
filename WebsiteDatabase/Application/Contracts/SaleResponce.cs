namespace WebsiteDatabase.Application.Contracts
{
    public record SaleResponce (
        Guid id,
        Guid productCode,
        Guid customerId,
        int quantity, 
        DateTime saleDate,
        decimal totalPrice);
}
