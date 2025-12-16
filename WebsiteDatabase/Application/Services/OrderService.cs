using WebsiteDatabase.Application.Contracts.OrderDTOs;
using WebsiteDatabase.Domain.Entities;
using WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces;

namespace WebsiteDatabase.Application.Services
{
    public class OrderService
    {
        private readonly IOrderRepository _orderRepository;
        public OrderService(IOrderRepository orderRepository)
        {
            _orderRepository = orderRepository;
        }

        public async Task AddToCartAsync(Guid orderId, Guid productCode, int quantity) 
            => await _orderRepository.AddToCartAsync(orderId, productCode, quantity);

        public async Task Create(string customerId, string managerId, decimal price, 
            string payment, string delivery, string implementation, string productName)

            => await _orderRepository.CreateOrderAsync(Guid.Parse(customerId), Guid.Parse(managerId), 
                price, payment, delivery, implementation, productName);

        public async Task DeleteOrderAsync(string orderId) 
            => await _orderRepository.DeleteOrderAsync(Guid.Parse(orderId));

        public async Task<List<OrderInfoResponce>> ReadCustomerOrders(string customerId)
        {
            var orders = await _orderRepository.GetOrdersByCustomer(Guid.Parse(customerId));

            var result = orders.Select(order => new OrderInfoResponce 
                ( order.Id, order.Carts.Select(c => c.ProductCode).FirstOrDefault(), order.Manager.FullName,
                    order.OrderDate, order.Carts.Select(c => c.Product.Price).FirstOrDefault(), 
                    order.Carts.Select(c => c.Quantity).FirstOrDefault(), order.Carts.Select(c => c.Product.Image_URL).FirstOrDefault(),
                    order.Implementation))
                .ToList();

            return result;
        }

        public async Task<List<OrderResponce>> ReadAll()
        {
            var orders = await _orderRepository.GetAllOrders();

            return orders
                .Select(o => new OrderResponce( 
                    o.Id, 
                    o.CustomerId,
                    o.ManagerId,
                    o.OrderDate,
                    o.PaymentMethod,
                    o.DeliveryMethod,
                    o.Implementation))
                .ToList();
        }

        public async Task RemoveFromCartAsync(Guid cartItemId)
        {
            await _orderRepository.RemoveFromCartAsync(cartItemId);
        }

        public async Task UpdatePaymentAndDeliveryAsync(string orderId, string paymentMethodId, string deliveryMethodId)
        {
            await _orderRepository.UpdatePaymentAndDeliveryAsync(Guid.Parse(orderId), paymentMethodId, deliveryMethodId);
        }

        public async Task UpdateImplementation(string orderId, string processData)
            => await _orderRepository.UpdateOrderImplementation(Guid.Parse(orderId), processData);
    }
}
