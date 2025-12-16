using WebsiteDatabase.Application.Contracts.ProductionDTOs;
using WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces;

namespace WebsiteDatabase.Application.Services
{
    public class ProductionService
    {
        private readonly IProductionRepository _productionRepository;

        public ProductionService(IProductionRepository productionRepository)
        {
            _productionRepository = productionRepository;
        }

        public async Task Create(Guid productCode, int quantity, string start, string end)
            => await _productionRepository.CreateAsync(productCode, quantity, Convert.ToDateTime(start).ToUniversalTime(), Convert.ToDateTime(end).ToUniversalTime());

        public async Task Update(string id, string type, string newValue) 
            => await _productionRepository.UpdateAsync(Guid.Parse(id), type, newValue);

        public async Task Delete(string id)
            => await _productionRepository.DeleteAsync(Guid.Parse(id));

        public async Task<List<ProductionResponce>> ReadAll()
        {
            var productions = await _productionRepository.GetProductionsAsync();

            return productions.Select(p => new ProductionResponce(
                p.Id, p.ProductCode, p.Quantity, p.StartDate, p.EndDate)).ToList();
        }

        public async Task<ProductionResponce> ReadByCode(string code)
        {
            var production = await _productionRepository.GetProductionByCodeAsync(Guid.Parse(code));

            return new ProductionResponce(
                production.Id, production.ProductCode, production.Quantity,
                production.StartDate, production.EndDate);
        }

        public async Task<List<ProductionResponce>> ReadByDates(string start, string end)
        {
            var startUtc = DateTime.SpecifyKind(DateTime.Parse(start), DateTimeKind.Utc);
            var endUtc = DateTime.SpecifyKind(DateTime.Parse(end), DateTimeKind.Utc);
            var productions = await _productionRepository.GetByDateAsync(startUtc, endUtc);

            return productions.Select(p => new ProductionResponce(
                p.Id, p.ProductCode, p.Quantity, p.StartDate, p.EndDate)).ToList();
        }

        public async Task<List<ProductionResponce>> ReadByQuantity()
        {
            var productions = await _productionRepository.GetByBiggiestQuantityAsync();

            return productions.Select(p => new ProductionResponce(
                p.Id, p.ProductCode, p.Quantity, p.StartDate, p.EndDate)).ToList();
        }

        public async Task<List<ProductionResponce>> ReadBLatestweek()
        {
            var productions = await _productionRepository.GetByLatestWeekAsync();

            return productions.Select(p => new ProductionResponce(
                p.Id, p.ProductCode, p.Quantity, p.StartDate, p.EndDate)).ToList();
        }

        public async Task<decimal> ReadSum()
        {
            var sum = await _productionRepository.GetSumAsync();
             
            return sum;
        }
    }
}
