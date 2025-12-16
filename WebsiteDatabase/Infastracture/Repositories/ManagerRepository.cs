using WebsiteDatabase.Domain.Entities;
using WebsiteDatabase.Infastracture.Persistence.DatabaseContext;
using Microsoft.EntityFrameworkCore;
using WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces;

namespace WebsiteDatabase.Infastracture.Repositories
{
    public class ManagerRepository : IManagerRepository
    {
        private readonly ApplicationDBContext _context;
        public ManagerRepository(ApplicationDBContext context) => _context = context;

        #region Создать менеджера
        public async Task CreateManager(string fullName, string email, string passwordHash, string phone, string role, int orderCount)
        {
            var mngr = new Manager
            (
                Guid.NewGuid(),
                fullName,
                phone,
                email,
                passwordHash,
                role,
                orderCount
            );

            await _context.managers.AddAsync(mngr);
            await _context.SaveChangesAsync();
        }
        #endregion

        #region Удалить менеджера
        public async Task DeleteManager(Guid id)
        {
            var manager = await _context.managers
                .FirstOrDefaultAsync(m => m.Id == id);
           
            _context.managers
                .Remove(manager);

            await _context.SaveChangesAsync();
        }
        #endregion

        #region Получение всех + с продажами
        public async Task<List<Manager>> GetManagersAsync()
        {
            var managers = await _context.managers
                .Select(m => new Manager
                (
                    m.Id,
                    m.FullName,
                    m.Phone,
                    m.Email,
                    m.PasswordHash,
                    m.Role,
                    m.OrderCount
                )).ToListAsync();

            return managers;
        }
        #endregion

        #region Найти менеджера по имени
        public async Task<Manager> GetManagerByNameAsync(string fullName)
        {
            var manager = await _context.managers
                .Where(m => m.FullName == fullName)
                .FirstOrDefaultAsync();

            return manager;
        }
        #endregion

        #region Найти менеджера по почте
        public async Task<Manager> GetManagerByEmailAsync(string email)
        {
            var manager = await _context.managers
                .Where(m => m.Email == email)
                .FirstOrDefaultAsync();

            return manager;
        }
        #endregion
    }
}