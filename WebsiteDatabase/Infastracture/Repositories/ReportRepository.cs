using WebsiteDatabase.Application.Contracts;
using WebsiteDatabase.Application.Contracts.OrderDTOs;
using WebsiteDatabase.Application.Contracts.ReportDTOs;
using WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces;

namespace WebsiteDatabase.Infastracture.Repositories
{
    public class ReportRepository
    {
        private readonly ISaleRepository _saleRepository;
        private readonly IOrderRepository _orderRepository;
        private readonly ICustomerRepository _customerRepository;
        public ReportRepository(IOrderRepository orderRepository, ICustomerRepository customerRepository, ISaleRepository saleRepository)
        {
            _orderRepository = orderRepository;
            _customerRepository = customerRepository;
            _saleRepository = saleRepository;
        }

        //Динаміка замовлень
        public async Task<List<AllOrders>> GetAllOrdersForReport()
        {
            var orders = await _orderRepository.GetAllOrders();
            return orders.Select(o => new AllOrders(o.Customer.FullName, o.Manager.FullName,
                o.DeliveryMethod, o.Implementation, o.PaymentMethod, o.OrderDate.ToLocalTime()))
                .ToList();
        }

        //Звіт замовлень за конкретним клієнтом
        public async Task<List<ReportClientDTO>> GetOrdersByCustomerId(Guid customerId)
        {
            var orders = await _orderRepository.GetAllOrders();
            return orders
                .Where(o => o.CustomerId == customerId)
                .Select(o => new ReportClientDTO(o.Id, o.Customer.FullName, o.Manager.FullName, o.OrderDate, o.Implementation))
                .ToList();
        }


        //Історія замовлень клієнтів за останній місяць
        public async Task<List<ReportCustomerLatestDTO>> GetCustomersLatestOrders() 
        {
            var orders = await _customerRepository.GetByLatestOrdersAsync();
            return orders.Select(o => new ReportCustomerLatestDTO(o.Id, o.FullName, o.Phone, o.OrdersCount)).ToList();
        }

        //Звіт продажів за останній тиждень
        public async Task<List<AllSalesReport_DTO>> GetSalesForLatestWeek()
        {
            var sales = await _saleRepository.GetSalesAsync();

            var oneWeekAgo = DateTime.UtcNow.AddDays(-7);

            var salesForLatestWeek = sales
                .Where(s => s.SaleDate >= oneWeekAgo && s.SaleDate <= DateTime.UtcNow)
                .Select(s => new AllSalesReport_DTO(s.Product.Name, s.Customer.FullName, s.Quantity, s.SaleDate.ToLocalTime(), s.TotalPrice))
                .ToList();

            return salesForLatestWeek;
        }

    }
}
