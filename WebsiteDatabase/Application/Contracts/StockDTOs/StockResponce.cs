namespace WebsiteDatabase.Application.Contracts.StockDTOs
{
    public record StockResponce(
        Guid id,
        Guid productCode,
        Guid supplierId,
        int quantity,
        DateTime arrivalDate);
}
