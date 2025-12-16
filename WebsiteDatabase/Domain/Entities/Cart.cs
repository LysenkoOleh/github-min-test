namespace WebsiteDatabase.Domain.Entities
{
    public class Cart
    {
        public Cart() { }

        public Cart(Guid id, Guid orderId, Guid productCode, int quantity)
        {
            Id = id;
            OrderId = orderId;
            ProductCode = productCode;
            Quantity = quantity;
        }

        public Guid Id { get; set; }
        public Guid OrderId { get; set; }
        public Guid ProductCode { get; set; }
        public int Quantity { get; set; }

        public Order Order { get; set; } // 💡 Додати навігаційну властивість до Order
        public Product Product { get; set; }
    }
}
