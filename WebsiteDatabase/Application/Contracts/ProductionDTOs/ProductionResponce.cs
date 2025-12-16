namespace WebsiteDatabase.Application.Contracts.ProductionDTOs
{
    public record ProductionResponce(
        Guid id,
        Guid productCode,
        int quantity,
        DateTime start,
        DateTime end);
}
