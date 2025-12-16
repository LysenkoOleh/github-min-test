namespace WebsiteDatabase.Application.Contracts.StockDTOs
{
    public record StockRequest(
        Guid productCode,
        Guid supplierId,
        int quantity,
        DateTime arrivalDate);
}
