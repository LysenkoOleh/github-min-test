namespace WebsiteDatabase.Application.Contracts.ProductionDTOs
{
    public record ProductionRequest(
        Guid productCode,
        int quantity,
        string startDate,
        string endDate);
}
