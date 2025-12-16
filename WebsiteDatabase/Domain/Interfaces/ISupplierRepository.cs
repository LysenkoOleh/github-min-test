using WebsiteDatabase.Domain.Entities;

namespace WebsiteDatabase.Domain.Interfaces
{
    public interface ISupplierRepository
    {
        public Task DeleteSupplier(Guid id);
        public Task CreateSupplier(string fullName, string phone, string companyName, string adress);
        public Task UpdateSupplier(Guid id, string type, string newValue);
        public Task<List<Supplier>> GetAllSuppliers();
        public Task<Supplier> GetSupplierByName(string fullname);
    }
}
