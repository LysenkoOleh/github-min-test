using WebsiteDatabase.Application.Contracts;
using WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces;

namespace WebsiteDatabase.Application.Services
{
    public class SaleService
    {
        private readonly ISaleRepository _saleRepository;
    
        public SaleService(ISaleRepository saleRepository)
        {
            _saleRepository = saleRepository;
        }

        public async Task<List<SaleResponce>> ReadAll()
        {
            var sales = await _saleRepository.GetSalesAsync();

            return sales.Select(s => new SaleResponce(
                s.Id, s.ProductCode, s.CustomerId, s.Quantity, s.SaleDate, s.TotalPrice)).ToList();
        }

        public async Task<List<SaleResponce>> ReadByDate(string date)
        {
            var sales = await _saleRepository.GetSalesByDateAsync(DateTime.Parse(date));

            return sales.Select(s => new SaleResponce(
                s.Id, s.ProductCode, s.CustomerId, s.Quantity, s.SaleDate, s.TotalPrice)).ToList();
        }

        public async Task<List<SaleResponce>> ReadByCustomer(string id)
        {
            var sales = await _saleRepository.GetSalesByCustomerAsync(Guid.Parse(id));

            return sales.Select(s => new SaleResponce(
                s.Id, s.ProductCode, s.CustomerId, s.Quantity, s.SaleDate, s.TotalPrice)).ToList();
        }

        public async Task<List<SaleResponce>> ReadTopSales()
        {
            var sales = await _saleRepository.GetTopTenSAlesAsync();

            return sales.Select(s => new SaleResponce(
                s.Id, s.ProductCode, s.CustomerId, s.Quantity, s.SaleDate, s.TotalPrice)).ToList();
        }

        public async Task<decimal> ReadOverallPrice() 
            => await _saleRepository.GetSalesTotalPriceAsync();
    }
}
