using Microsoft.EntityFrameworkCore;
using WebsiteDatabase.Domain.Entities;
using WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces;
using WebsiteDatabase.Infastracture.Persistence.DatabaseContext;

namespace WebsiteDatabase.Infastracture.Repositories
{
    public class ProductRepository : IProductRepository
    {
        private readonly ApplicationDBContext _context;
        public ProductRepository(ApplicationDBContext context) => _context = context;

        #region Получить все продукты
        public async Task<List<Product>> GetProductsAsync()
        {
            var products = await _context.products.Include(p => p.Stocks).ToListAsync();
            return products;
        }
        #endregion

        #region Товары в наличии
        public async Task<List<Product>> GetByInStockAsync()
        {
            var products = await _context.products
                .Include(p => p.Stocks)
                .Where(p => p.Stocks.Any(s => s.Quantity > 0))
                .ToListAsync();

            return products;
        }
        #endregion

        #region Получить по цене
        public async Task<List<Product>> GetByPrice(decimal minPrice, decimal maxPrice)
        {
            var products = await _context.products
                .Where(p => p.Price > minPrice && p.Price < maxPrice)
                .ToListAsync();

            return products;
        }
        #endregion

        #region Создать продукт
        public async Task CreateAsync(string name, string desc, decimal price, string image_url)
        {
            var product = new Product(Guid.NewGuid(), name, desc, price, image_url);
            await _context.AddAsync(product);
            await _context.SaveChangesAsync();
        }
        #endregion

        #region Удалить продукт
        public async Task DeleteAsync(Guid id)
        {
            var product = await _context.products
                .Where(p => p.Id == id)
                .FirstOrDefaultAsync();
            if(product != null)
                _context.Remove(product);
            await _context.SaveChangesAsync();
        }
        #endregion

        #region Отсортировать по наибольшей цене
        public async Task<List<Product>> HigherSort()
        {
            var products = await _context.products
                .OrderBy(p => p.Price)
                .Include(p => p.Stocks)
                .ToListAsync();
            return products;
        }
        #endregion

        #region Отсортировать по наименьшей цене
        public async Task<List<Product>> LowerSort()
        {
            var products = await _context.products
                .OrderByDescending(p => p.Price)
                .Include(p => p.Stocks)
                .ToListAsync();

            return products;
        }
        #endregion

        #region Обновить товар
        public async Task UpdateAsync(Guid id, string type, string newValue)
        {
            decimal value = 0;

            var product = await _context.products
                    .FirstOrDefaultAsync(p => p.Id == id);

            switch (type)
            {
                case "price":
                    value = Convert.ToDecimal(newValue);

                    if(product != null)
                        product.Price = value;

                    break;

                case "name":
                    if (product != null)
                        product.Name = newValue;

                    break;

                case "description":
                    if (product != null)
                        product.Description = newValue;

                    break;

                case "image":
                    if (product != null)
                        product.Image_URL = newValue;
                    break;
            }

            await _context.SaveChangesAsync();
        }
        #endregion
    }
} 