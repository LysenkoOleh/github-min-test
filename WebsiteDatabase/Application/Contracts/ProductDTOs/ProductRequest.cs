namespace WebsiteDatabase.Application.Contracts.ProductDTOs
{
    public record ProductRequest(
        string name,
        string desc,
        decimal price,
        string image_url);
}
