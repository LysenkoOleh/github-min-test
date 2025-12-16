namespace WebsiteDatabase.Application.Contracts.SupplierDTOs
{
    public record SupplierResponce (
        Guid id,
        string fullName,
        string phone,
        string companyName,
        string adress);
}
