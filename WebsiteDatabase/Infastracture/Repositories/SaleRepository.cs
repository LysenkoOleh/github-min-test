using Microsoft.EntityFrameworkCore;
using WebsiteDatabase.Domain.Entities;
using WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces;
using WebsiteDatabase.Infastracture.Persistence.DatabaseContext;

namespace WebsiteDatabase.Infastracture.Repositories
{
    public class SaleRepository : ISaleRepository
    {
        private readonly ApplicationDBContext _context;

        public SaleRepository(ApplicationDBContext context) 
        {
            _context = context;
        }

        #region Получить все продажи
        public async Task<List<Sale>> GetSalesAsync()
        {
            var sales = await _context.sales
                .Include(s => s.Customer)
                .Include(s => s.Product)
                .ToListAsync();

            return sales;
        }
        #endregion

        #region Продажи по дате
        public async Task<List<Sale>> GetSalesByDateAsync(DateTime date)
        {
            var sales = await _context.sales
                .Where(s => s.SaleDate == date)
                .Select(s => new Sale
                {
                    Id = s.Id,
                    ProductCode = s.ProductCode,
                    CustomerId = s.CustomerId,
                    Quantity = s.Quantity,
                    SaleDate = s.SaleDate,
                    TotalPrice = s.TotalPrice,
                })
                .ToListAsync();

            return sales;
        }
        #endregion

        #region Продажи отпреленного покупателя
        public async Task<List<Sale>> GetSalesByCustomerAsync(Guid customerId)
        {
            var sales = await _context.sales
                .Where(s => s.CustomerId == customerId)
                .Select(s => new Sale
                {
                    Id = s.Id,
                    ProductCode = s.ProductCode,
                    CustomerId = s.CustomerId,
                    Quantity = s.Quantity,
                    SaleDate = s.SaleDate,
                    TotalPrice = s.TotalPrice,
                })
                .ToListAsync();

            return sales;
        }
        #endregion

        #region Сумма всех продаж
        public async Task<decimal> GetSalesTotalPriceAsync()
        {
            var total = await _context.sales
                .Select(s => s.TotalPrice)
                .SumAsync();

            return total;
        }
        #endregion

        #region Топ 10 продаж
        public async Task<List<Sale>> GetTopTenSAlesAsync()
        {
            var sales = await _context.sales
                .Select(s => new Sale
                {
                    Id = s.Id,
                    ProductCode = s.ProductCode,
                    CustomerId = s.CustomerId,
                    Quantity = s.Quantity,
                    SaleDate = s.SaleDate,
                    TotalPrice = s.TotalPrice,
                })
                .ToListAsync();

            var topSales = sales
                .OrderByDescending(s => s.TotalPrice)
                .Take(10)
                .ToList();

            return topSales;
        }
        #endregion
    }
}
