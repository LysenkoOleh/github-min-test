using Microsoft.EntityFrameworkCore;
using System.Data;
using System.Numerics;
using WebsiteDatabase.Domain.Entities;
using WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces;
using WebsiteDatabase.Infastracture.Persistence.DatabaseContext;

namespace WebsiteDatabase.Infastracture.Repositories
{
    public class CustomerRepository : ICustomerRepository
    {
        private readonly ApplicationDBContext _context;

        public CustomerRepository(ApplicationDBContext context)
        {
            _context = context;
        }

        #region Создать покупателя
        public async Task CreateAsync(Guid id, string fullName, string phone, string email, string passwordHash, string role)
        {
            var customer = new Customer(id, fullName, phone, email, passwordHash, role);
            await _context.customers.AddAsync(customer);
            await _context.SaveChangesAsync();
        }
        #endregion

        #region Удалить покупателя
        public async Task DeleteAsync(Guid id)
        {
            var customer = await _context.customers.FirstOrDefaultAsync(c => c.Id == id);

            if (customer != null)
            {
                _context.customers.Remove(customer);
                await _context.SaveChangesAsync();
            }
        }
        #endregion

        #region Все заказчики + колво
        public async Task<List<Customer>> GetCustomersAsync()
        {
            var customers = await _context.customers
                .Include(c => c.Orders)
                .ToListAsync();

            return customers;
        }
        #endregion

        #region Заказчик по ФИО
        public async Task<Customer> GetByNameAsync(string fullName)
        {
            var customer = await _context.customers
                .Where(c => c.FullName == fullName)
                .FirstOrDefaultAsync();

            return customer;
        }
        #endregion

        #region Заказчик по номеру телефона
        public async Task<Customer> GetByPhoneAsync(string phone)
        {
            var customer = await _context.customers
                .Where(c => c.Phone == phone)
                .FirstOrDefaultAsync();

            return customer;
        }
        #endregion

        #region Заказчики которые делали заказ за последний месяц
        public async Task<List<Customer>> GetByLatestOrdersAsync()
        {
            var oneMonthAgo = DateTime.UtcNow.AddMonths(-1);

            var customerIds = await _context.orders
                .Where(o => o.OrderDate >= oneMonthAgo)
                .Select(o => o.CustomerId)
                .Distinct()
                .ToListAsync();

            var customers = await _context.customers
                .Where(c => customerIds.Contains(c.Id))
                .ToListAsync();

            return customers;
        }
        #endregion
    }
}