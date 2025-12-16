using WebsiteDatabase.Domain.Entities;

namespace WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces
{
    public interface IStockRepository
    {
        public Task CreateAsync(Guid productCode, Guid supplierId, int quantity, DateTime arrivalDate);
        public Task UpdateAsync(Guid id, string type, string newValue);
        public Task DeleteAsync(Guid id);
        public Task<Stock> GetStockItemByCodeAsync(Guid productCode);
        public Task<List<Stock>> GetStockAsync();
        public Task<List<Stock>> GetLowestStockAsync();
        public Task<List<Stock>> GetTopStockAsync();
    }
}
