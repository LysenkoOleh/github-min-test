using WebsiteDatabase.Application.Contracts.StockDTOs;
using WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces;

namespace WebsiteDatabase.Application.Services
{
    public class StockService
    {
        private readonly IStockRepository _stockRepository;

        public StockService(IStockRepository stockRepository)
        {
            _stockRepository = stockRepository;
        }

        public async Task Create(Guid productCode, Guid supplierId, int quantity, DateTime arrivalDate)
            => await _stockRepository.CreateAsync(productCode, supplierId, quantity, arrivalDate);

        public async Task Update(Guid id, string type, string newValue)
            => await _stockRepository.UpdateAsync(id, type, newValue);

        public async Task Delete(string id)
            => await _stockRepository.DeleteAsync(Guid.Parse(id));

        public async Task<List<StockResponce>> ReadAll()
        {
            var stock = await _stockRepository.GetStockAsync();

            return stock.Select(s => new StockResponce(
                s.Id, s.ProductCode, s.SupplierId, s.Quantity, s.ArrivalDate)).ToList();
        }

        public async Task<List<StockResponce>> ReadByLow()
        {
            var stock = await _stockRepository.GetLowestStockAsync();

            return stock.Select(s => new StockResponce(
                s.Id, s.ProductCode, s.SupplierId, s.Quantity, s.ArrivalDate)).ToList();
        }

        public async Task<List<StockResponce>> ReadByHigh()
        {
            var stock = await _stockRepository.GetTopStockAsync();

            return stock.Select(s => new StockResponce(
                s.Id, s.ProductCode, s.SupplierId, s.Quantity, s.ArrivalDate)).ToList();
        }

        public async Task<StockResponce> ReadByCode(string productCore)
        {
            var code = Guid.Parse(productCore);
            var s = await _stockRepository.GetStockItemByCodeAsync(code); 

            return new StockResponce(
                s.Id, s.ProductCode, s.SupplierId, s.Quantity, s.ArrivalDate);
        }
    }
}
