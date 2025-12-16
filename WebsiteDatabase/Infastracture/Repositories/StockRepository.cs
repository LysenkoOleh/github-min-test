using Microsoft.EntityFrameworkCore;
using WebsiteDatabase.Domain.Entities;
using WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces;
using WebsiteDatabase.Infastracture.Persistence.DatabaseContext;

namespace WebsiteDatabase.Infastracture.Repositories
{
    public class StockRepository : IStockRepository
    {
        private readonly ApplicationDBContext _context;

        public StockRepository(ApplicationDBContext context) 
        {
            _context = context;
        }

        #region Создать товар на складе
        public async Task CreateAsync(Guid productCode, Guid supplierId, int quantity, DateTime arrivalDate)
        {
            var stockItem = new Stock(Guid.NewGuid(), productCode, supplierId, quantity, arrivalDate);
            
            await _context.stocks.AddAsync(stockItem);
            await _context.SaveChangesAsync();
        }
        #endregion

        #region Обновить товар на складе
        public async Task UpdateAsync(Guid id, string type, string newValue)
        {
            Guid value = Guid.NewGuid();

            var stockItem = await _context.stocks
                    .FirstOrDefaultAsync(s => s.Id == id);

            switch (type.ToLower())
            {
                case "productcode":
                    value = Guid.Parse(newValue);

                    if (stockItem != null)
                        stockItem.ProductCode = value;

                    break;

                case "supplierid":
                    value = Guid.Parse(newValue);

                    if (stockItem != null)
                        stockItem.SupplierId = value;

                    break;

                case "quantity":
                    if (stockItem != null)
                        stockItem.Quantity = Convert.ToInt32(newValue);

                    break;
            }

            await _context.SaveChangesAsync();
        }
        #endregion

        #region Удалить товар со склада
        public async Task DeleteAsync(Guid id)
        {
            var item = await _context.stocks
                .FirstOrDefaultAsync(s => s.Id == id);

            if(item != null)
                _context.stocks.Remove(item);

            await _context.SaveChangesAsync();
        }
        #endregion

        #region Получить весь склад
        public async Task<List<Stock>> GetStockAsync()
        {
            var stock = await _context.stocks.ToListAsync();

            return stock;
        }
        #endregion

        #region Поиск товара по коду
        public async Task<Stock> GetStockItemByCodeAsync(Guid productCode)
        {
            var stockItem = await _context.stocks
                .FirstOrDefaultAsync(s => s.ProductCode == productCode);

            return stockItem;
        }
        #endregion

        #region Товары которые заканчиваются
        public async Task<List<Stock>> GetLowestStockAsync()
        {
            var stockItems = await _context.stocks
                .Where(s => s.Quantity <= 10)
                .ToListAsync();

            return stockItems;
        }
        #endregion

        #region Товары которых больше всего
        public async Task<List<Stock>> GetTopStockAsync()
        {
            var top = await _context.stocks
                .OrderByDescending(s => s.Quantity)
                .Take(10)
                .ToListAsync();

            return top;
        }
        #endregion

    }
}
