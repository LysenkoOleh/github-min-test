namespace WebsiteDatabase.Application.Contracts.StockDTOs
{
    public record StockUpdateRequest(
        Guid id,
        string type,
        string newValue);
}
