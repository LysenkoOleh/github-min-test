namespace WebsiteDatabase.Application.Contracts.ProductDTOs
{
    public record ProductResponce(
        Guid id,
        string name,
        string desc,
        decimal price,
        string image,
        bool stock);
}
