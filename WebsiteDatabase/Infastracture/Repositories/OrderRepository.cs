using Microsoft.EntityFrameworkCore;
using WebsiteDatabase.Domain.Entities;
using WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces;
using WebsiteDatabase.Infastracture.Persistence.DatabaseContext;

namespace WebsiteDatabase.Infastructure.Repositories
{
    public class OrderRepository : IOrderRepository 
    {
        private readonly ApplicationDBContext _context;

        public OrderRepository(ApplicationDBContext context)
        {
            _context = context;
        }

        #region Отримати всі замовлення
        public async Task<List<Order>> GetAllOrders()
        {
            var orders = await _context.orders
                .Include(o => o.Customer)
                .Include(o => o.Manager)
                .ToListAsync();

            return orders;
        }
        #endregion

        #region Отримати  замовлення
        public async Task<List<Order>> GetOrdersByCustomer(Guid customerId)
        {
            var orders = await _context.orders
                .Where(o => o.CustomerId == customerId)
                .Include(o => o.Manager)                
                .Include(o => o.Carts)
                .ThenInclude(c => c.Product)
                .ToListAsync();

            return orders;
        }
        #endregion

        #region Створити замовлення
        public async Task CreateOrderAsync(Guid customerId, Guid managerId, 
            decimal price, string payment, string delivery, string implementation, string productName)
        {
            var product = await _context.products.FirstOrDefaultAsync(p => p.Name == productName);
            var order = new Order
            {
                Id = Guid.NewGuid(),
                CustomerId = customerId,
                ManagerId = managerId,
                OrderDate = DateTime.UtcNow,
                PaymentMethod = payment,
                DeliveryMethod = delivery,
                Implementation = implementation,
                Carts = new List<Cart>()
            };

            var cart = new Cart(Guid.NewGuid(), order.Id, product.Id, 1);
            order.Carts.Add(cart); 

            var manager = await _context.managers.FirstOrDefaultAsync(m => m.Id == managerId);
            if (manager != null)
            {
                manager.OrderCount++;  
            }

            var customer = await _context.customers.FirstOrDefaultAsync(c => c.Id == customerId);
            if (customer != null)
            {
                customer.OrdersCount++;  
            }

            await _context.orders.AddAsync(order);
            await _context.SaveChangesAsync();
        }
        #endregion

        #region Видалити замовлення
        public async Task DeleteOrderAsync(Guid orderId)
        {
            var order = await _context.orders
                .Include(o => o.Carts)
                .FirstOrDefaultAsync(o => o.Id == orderId);

            if (order != null)
            {
                _context.carts.RemoveRange(order.Carts);
                _context.orders.Remove(order);
                await _context.SaveChangesAsync();
            }
        }
        #endregion

        #region Додати товар у кошик
        public async Task AddToCartAsync(Guid orderId, Guid productCode, int quantity)
        {
            var cartItem = new Cart(Guid.NewGuid(), orderId, productCode, quantity);

            await _context.carts.AddAsync(cartItem);
            await _context.SaveChangesAsync();
        }
        #endregion

        #region Видалити товар з кошика
        public async Task RemoveFromCartAsync(Guid cartItemId)
        {
            var cartItem = await _context.carts.FindAsync(cartItemId);
            if (cartItem != null)
            {
                _context.carts.Remove(cartItem);
                await _context.SaveChangesAsync();
            }
        }
        #endregion

        #region Оновити спосіб оплати та доставки
        public async Task UpdatePaymentAndDeliveryAsync(Guid orderId, string paymentMethodId, string deliveryMethodId)
        {
            var order = await _context.orders.FindAsync(orderId);
            if (order != null)
            {
                order.PaymentMethod = paymentMethodId;
                order.DeliveryMethod = deliveryMethodId;
                await _context.SaveChangesAsync();
            }
        }
        #endregion

        #region Обновить статус заказа
        public async Task<bool> UpdateOrderImplementation(Guid id, string process)
        {
            var order = await _context.orders
                .Include(o => o.Carts)
                    .ThenInclude(c => c.Product)
                .FirstOrDefaultAsync(o => o.Id == id);

            if (order == null)
                return false;

            order.Implementation = process;

            if (process == "Done")
            {
                var sale = new Sale(
                    Guid.NewGuid(),
                    order.Carts.Select(c => c.ProductCode).FirstOrDefault(),
                    order.CustomerId,
                    order.Carts.Select(c => c.Quantity).FirstOrDefault(),
                    DateTime.UtcNow,
                    order.Carts.Select(c => c.Product.Price).FirstOrDefault()
                );

                await _context.sales.AddAsync(sale);
            }

            await _context.SaveChangesAsync();
            return true;
        }

        #endregion
    }
}
