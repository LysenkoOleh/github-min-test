using WebsiteDatabase.Application.Contracts;
using WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces;

namespace WebsiteDatabase.Application.Services
{
    public class ManagerService
    {
        private readonly IManagerRepository _managerRepository;

        public ManagerService(IManagerRepository managerRepository)
        {
            _managerRepository = managerRepository;
        }

        //public async Task Create(string fullName, string email, string passwordHash, string phone, string role, int orderCount)
        //    => await _managerRepository.CreateManager(fullName, email, passwordHash, phone, role, orderCount);

        public async Task Delete(string id) => await _managerRepository.DeleteManager(Guid.Parse(id)); 

        public async Task<List<ManagerResponce>> ReadAll()
        {
            var managers = await _managerRepository.GetManagersAsync();

            return managers
                .Select(m => new ManagerResponce(
                    m.Id, 
                    m.FullName, 
                    m.Phone, 
                    m.Email, 
                    m.PasswordHash, 
                    m.Role, 
                    m.OrderCount))
                .ToList();
        }

        public async Task<ManagerResponce> ReadByName(string fullName)
        {
            var manager = await _managerRepository
                .GetManagerByNameAsync(fullName);

            return new ManagerResponce(manager.Id, manager.FullName, manager.Phone, manager.Email, manager.PasswordHash, manager.Role, manager.OrderCount);
        }

        public async Task<ManagerResponce> ReadByEmail(string email)
        {
            var manager = await _managerRepository
                .GetManagerByEmailAsync(email);
            return new ManagerResponce(manager.Id, manager.FullName, manager.Phone, manager.Email, manager.PasswordHash, manager.Role, manager.OrderCount);
        }
    }
}

