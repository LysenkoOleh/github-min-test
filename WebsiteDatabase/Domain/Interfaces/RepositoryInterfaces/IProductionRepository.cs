using WebsiteDatabase.Domain.Entities;

namespace WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces
{
    public interface IProductionRepository
    {
        public Task DeleteAsync(Guid id);
        public Task CreateAsync(Guid productCode, int quantity, DateTime start, DateTime end);
        public Task UpdateAsync(Guid id, string type, string newValue);
        public Task<List<Production>> GetProductionsAsync();
        public Task<Production> GetProductionByCodeAsync(Guid productCode);
        public Task<List<Production>> GetByDateAsync(DateTime start, DateTime end);
        public Task<List<Production>> GetByLatestWeekAsync();
        public Task<decimal> GetSumAsync();
        public Task<List<Production>> GetByBiggiestQuantityAsync();
    }
}
