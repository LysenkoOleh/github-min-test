using WebsiteDatabase.Domain.Abstracts;

namespace WebsiteDatabase.Domain.Entities
{
    public class Order
    {
        public Order() { }

        public Order(Guid id, Guid customerId, Guid managerId, decimal price,
            DateTime orderDate, string paymentMethodId, string deliveryMethodId, string implementation)
        {
            Id = id;
            CustomerId = customerId;
            ManagerId = managerId;
            OrderDate = orderDate;
            PaymentMethod = paymentMethodId;
            DeliveryMethod = deliveryMethodId;
            Implementation = implementation;
        }


        public Guid Id { get; set; }
        public Guid CustomerId { get; set; }
        public Guid ManagerId { get; set; }
        public DateTime OrderDate { get; set; }
        public string PaymentMethod { get; set; } = string.Empty;
        public string DeliveryMethod { get; set; } = string.Empty;
        public string Implementation { get; set; } = string.Empty;

        public Customer Customer { get; set; }
        public Manager Manager { get; set; }

        public ICollection<Cart> Carts { get; set; } // 🔗 Зв'язок з Cart
    }
}
