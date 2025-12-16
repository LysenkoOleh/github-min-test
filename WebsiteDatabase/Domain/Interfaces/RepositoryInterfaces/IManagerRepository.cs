using WebsiteDatabase.Domain.Entities;

namespace WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces
{
    public interface IManagerRepository 
    {
        public Task CreateManager(string fullName, string email, string passwordHash, string phone, string role, int orderCount);
        public Task DeleteManager(Guid id);
        public Task<List<Manager>> GetManagersAsync();
        public Task<Manager> GetManagerByNameAsync(string fullName);
        public Task<Manager> GetManagerByEmailAsync(string email);
    }
}
