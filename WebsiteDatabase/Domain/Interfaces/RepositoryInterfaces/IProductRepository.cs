using WebsiteDatabase.Domain.Entities;

namespace WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces
{
    public interface IProductRepository
    {
        public Task<List<Product>> GetProductsAsync();
        public Task<List<Product>> GetByInStockAsync();
        public Task<List<Product>> GetByPrice(decimal minPrice, decimal maxPrice);
        public Task CreateAsync(string name, string desc, decimal price, string image_url);
        public Task DeleteAsync(Guid id);
        public Task<List<Product>> HigherSort();
        public Task<List<Product>> LowerSort();
        public Task UpdateAsync(Guid id, string type, string newValue);
    }
}
