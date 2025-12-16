namespace WebsiteDatabase.Application.Contracts.SupplierDTOs
{
    public record SupplierUpdateRequest(string id, string type, string newValue);
}
