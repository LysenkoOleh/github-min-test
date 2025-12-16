using WebsiteDatabase.Domain.Entities;

namespace WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces
{
    public interface ISaleRepository
    {
        public Task<List<Sale>> GetSalesAsync();
        public Task<List<Sale>> GetSalesByDateAsync(DateTime date);
        public Task<List<Sale>> GetSalesByCustomerAsync(Guid customerId);
        public Task<decimal> GetSalesTotalPriceAsync();
        public Task<List<Sale>> GetTopTenSAlesAsync();
    }
}
