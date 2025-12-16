using WebsiteDatabase.Domain.Entities;

namespace WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces
{
    public interface IOrderRepository
    {
        public Task CreateOrderAsync(Guid customerId, Guid managerId,
            decimal price, string payment, string delivery, string implementation, string productName);
        public Task<List<Order>> GetAllOrders();
        public Task<List<Order>> GetOrdersByCustomer(Guid customerId);
        public Task DeleteOrderAsync(Guid orderId);
        public Task AddToCartAsync(Guid orderId, Guid productCode, int quantity);
        public Task RemoveFromCartAsync(Guid cartItemId);
        public Task UpdatePaymentAndDeliveryAsync(Guid orderId, string paymentMethodId, string deliveryMethodId);
        public Task<bool> UpdateOrderImplementation(Guid id, string proccess);
    }
}
