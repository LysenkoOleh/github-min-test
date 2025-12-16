namespace WebsiteDatabase.Application.Contracts.SupplierDTOs
{
    public record SupplierRequest(
        string fullName,
        string phone,
        string companyName,
        string adress);
}
