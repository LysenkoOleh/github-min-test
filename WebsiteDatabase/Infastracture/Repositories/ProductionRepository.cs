using Microsoft.EntityFrameworkCore;
using WebsiteDatabase.Domain.Entities;
using WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces;
using WebsiteDatabase.Infastracture.Persistence.DatabaseContext;

namespace WebsiteDatabase.Infastracture.Repositories
{
    public class ProductionRepository : IProductionRepository
    {
        private readonly ApplicationDBContext _context;

        public ProductionRepository(ApplicationDBContext context) 
        {
            _context = context;
        } 

        #region Все записи
        public async Task<List<Production>> GetProductionsAsync()
        {
            var prod = await _context.productions
                .Select(p => new Production
                {
                    Id = p.Id,
                    ProductCode = p.ProductCode,
                    Quantity = p.Quantity,
                    StartDate = p.StartDate,
                    EndDate = p.EndDate,
                })
                .ToListAsync();

            return prod;
        }
        #endregion

        #region Материал по коду
        public async Task<Production> GetProductionByCodeAsync(Guid productCode)
        {
            var production = await _context.productions
                .Where(p => p.ProductCode == productCode)
                .FirstOrDefaultAsync();

            return production;
        }
        #endregion

        #region Производство по дате
        public async Task<List<Production>> GetByDateAsync(DateTime start, DateTime end)
        {

            var prod = await _context.productions
                .Where(p => p.StartDate >= start && p.EndDate <= end)
                .ToListAsync();

            return prod;
        }
        #endregion

        #region Производство за последнюю неделю
        public async Task<List<Production>> GetByLatestWeekAsync()
        {
            var date = DateTime.UtcNow.AddDays(-7);

            var productions = await _context.productions
                .Where(p => p.StartDate >= date || p.EndDate >= date)
                .Select(p => new Production
                {
                    Id = p.Id,
                    ProductCode = p.ProductCode,
                    Quantity = p.Quantity,
                    StartDate = p.StartDate,
                    EndDate = p.EndDate,
                })
                .ToListAsync();

            return productions;
        }
        #endregion

        #region Сумма всех деталей произведенные
        public async Task<decimal> GetSumAsync()
        {
            var sum = await _context.productions
                .SumAsync(p => p.Quantity);

            return sum;
        }
        #endregion

        #region Получить с наибольшим колвом
        public async Task<List<Production>> GetByBiggiestQuantityAsync()
        {
            var biggiest = await _context.productions
                .OrderByDescending(p => p.Quantity)
                .Take(5)
                .ToListAsync();

            return biggiest;
        }
        #endregion

        #region Удалить производство продукта
        public async Task DeleteAsync(Guid id)
        {
            var item = await _context.productions.FirstOrDefaultAsync(p => p.Id == id); 
            _context.productions.Remove(item);
            await _context.SaveChangesAsync();
        }
        #endregion

        #region Создать обьект производства
        public async Task CreateAsync(Guid productCode, int quantity, DateTime start, DateTime end)
        {
            var production = new Production(Guid.NewGuid(), productCode, quantity, start, end);
            await _context.productions.AddAsync(production);
            await _context.SaveChangesAsync();
        }
        #endregion

        #region Обновить производство
        public async Task UpdateAsync(Guid id, string type, string newValue)
        {
            var item = await _context.productions
                .FirstOrDefaultAsync(p => p.Id == id);

            switch (type.ToLower()) 
            {
                case "quantity":
                    var newQuantity = int.Parse(newValue);
                    item.Quantity = newQuantity;
                    break;

                case "startdate":
                    var start_date = DateTime.Parse(newValue);
                    item.StartDate = start_date;
                    break;

                case "enddate":
                    var end_date = DateTime.Parse(newValue);
                    item.EndDate = end_date;
                    break;

                case "productcode":
                    var code = Guid.Parse(newValue);
                    item.ProductCode = code;
                    break;
            }

            await _context.SaveChangesAsync();
        }
        #endregion
    }
}
