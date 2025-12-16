namespace WebsiteDatabase.Application.Contracts.ProductDTOs
{
    public record ProductRequestUpdate(
        string id, 
        string type,
        string newValue);
}
