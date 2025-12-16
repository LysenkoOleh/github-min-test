using WebsiteDatabase.Domain.Entities;

namespace WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces
{
    public interface ICustomerRepository
    {
        public Task<List<Customer>> GetCustomersAsync();
        public Task<Customer> GetByNameAsync(string fullName);
        public Task<Customer> GetByPhoneAsync(string phone);
        public Task<List<Customer>> GetByLatestOrdersAsync();
        public Task CreateAsync(Guid id, string fullName, string phone, string email, string passwordHash, string role);
        public Task DeleteAsync(Guid id);
    }
}
