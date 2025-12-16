using WebsiteDatabase.Application.Contracts.ProductDTOs;
using WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces;

namespace WebsiteDatabase.Application.Services
{
    public class ProductService
    {
        private readonly IProductRepository _productRepository;

        public ProductService(IProductRepository productRepository)
        {
            _productRepository = productRepository;
        }

        public async Task Create(string name, string desc, decimal price, string image_url) =>
            await _productRepository.CreateAsync(name, desc, price, image_url);

        public async Task Delete(string id) =>
            await _productRepository.DeleteAsync(Guid.Parse(id));

        public async Task Update(string id, string type, string newValue) =>
            await _productRepository.UpdateAsync(Guid.Parse(id), type, newValue);

        public async Task<List<ProductResponce>> ReadAll()
        {
            var products = await _productRepository.GetProductsAsync();
            return products.Select(p => new ProductResponce(
                p.Id, p.Name, p.Description, p.Price, p.Image_URL, 
                p.Stocks.Any(s => s.Quantity > 0))).ToList();
        }

        public async Task<List<ProductResponce>> ReadInStock()
        {
            var products = await _productRepository.GetByInStockAsync();
            return products.Select(p => new ProductResponce(
                p.Id, p.Name, p.Description, p.Price, p.Image_URL, true)).ToList();
        }

        public async Task<List<ProductResponce>> ReadByPrice(string startPrice, string endPrice)
        {
            var min = decimal.Parse(startPrice);
            var max = decimal.Parse(endPrice);

            var products = await _productRepository.GetByPrice(min, max);
            return products.Select(p => new ProductResponce(
                p.Id, p.Name, p.Description, p.Price, p.Image_URL, p.Stocks != null && p.Stocks.Sum(s => s.Quantity) > 0)).ToList();
        }

        public async Task<List<ProductResponce>> ReadToHigher()
        {
            var products = await _productRepository.HigherSort();
            return products.Select(p => new ProductResponce(
                p.Id, p.Name, p.Description, p.Price, p.Image_URL, p.Stocks.Any(s => s.Quantity > 0))).ToList();
        }

        public async Task<List<ProductResponce>> ReadToLower()
        {
            var products = await _productRepository.LowerSort();
            return products.Select(p => new ProductResponce(
                p.Id, p.Name, p.Description, p.Price , p.Image_URL, p.Stocks.Any(s => s.Quantity > 0))).ToList();
        }
    }
}
