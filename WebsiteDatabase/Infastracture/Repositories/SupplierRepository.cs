using Microsoft.EntityFrameworkCore;
using WebsiteDatabase.Domain.Entities;
using WebsiteDatabase.Domain.Interfaces;
using WebsiteDatabase.Infastracture.Persistence.DatabaseContext;

namespace WebsiteDatabase.Infastracture.Repositories
{
    public class SupplierRepository : ISupplierRepository
    {
        private readonly ApplicationDBContext _context;
        public SupplierRepository(ApplicationDBContext context) 
        {
            _context = context;
        }

        public async Task<List<Supplier>> GetAllSuppliers()
            => await _context.suppliers.ToListAsync();

        public async Task<Supplier> GetSupplierByName(string fullName)
            => await _context.suppliers
            .FirstOrDefaultAsync(s => s.FullName == fullName) ?? throw new NullReferenceException();

        public async Task CreateSupplier(string fullName, string phone, string companyName, string adress)
        {
            var supplier = new Supplier(Guid.NewGuid(), fullName, phone, companyName, adress);

            await _context.suppliers.AddAsync(supplier);
            await _context.SaveChangesAsync();
        }

        public async Task DeleteSupplier(Guid id)
        {
            var supplier = await _context.suppliers
                .FirstOrDefaultAsync(s => s.Id == id);

            if(supplier != null)
                _context.suppliers.Remove(supplier);

            await _context.SaveChangesAsync();
        }

        public async Task UpdateSupplier(Guid id, string type, string newValue)
        {
            var supplier = await _context.suppliers
                .FirstOrDefaultAsync(s => s.Id == id);

            if (type == null)
                return;

            switch (type.ToLower())
            {
                case "fullname":
                    if(newValue != null && supplier != null)
                        supplier.FullName = newValue;
                    break;

                case "companyname":
                    if (newValue != null && supplier != null)
                        supplier.CompanyName = newValue;
                    break;

                case "adress":
                    if (newValue != null && supplier != null)
                        supplier.Adress = newValue;
                    break;

                case "phone":
                    if (newValue != null && supplier != null)
                        supplier.Phone = newValue;
                    break;
            }

            await _context.SaveChangesAsync();
        }
    }
}
