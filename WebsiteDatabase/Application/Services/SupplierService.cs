using WebsiteDatabase.Application.Contracts.SupplierDTOs;
using WebsiteDatabase.Domain.Interfaces;

namespace WebsiteDatabase.Application.Services
{
    public class SupplierService
    {
        private readonly ISupplierRepository _supplierRepository;

        public SupplierService(ISupplierRepository supplierRepository)
        {
            _supplierRepository = supplierRepository;
        }

        public async Task Create(string fullName, string phone, string companyName, string adress)
            => await _supplierRepository.CreateSupplier(fullName, phone, companyName, adress);

        public async Task Delete(string id)
            => await _supplierRepository.DeleteSupplier(Guid.Parse(id));

        public async Task Update(string id, string type, string newValue)
            => await _supplierRepository.UpdateSupplier(Guid.Parse(id), type, newValue);

        public async Task<SupplierResponce> ReadByName(string fullName)
        {
            var supplier = await _supplierRepository.GetSupplierByName(fullName);
            return new SupplierResponce(supplier.Id, supplier.FullName, supplier.Phone, supplier.CompanyName, supplier.Adress);
        }

        public async Task<List<SupplierResponce>> ReadAll()
        {
            var supplier = await _supplierRepository.GetAllSuppliers();
            return supplier.Select(s => new SupplierResponce(s.Id, s.FullName, s.Phone, s.CompanyName, s.Adress))
                .ToList();
                
        }
    }
}
