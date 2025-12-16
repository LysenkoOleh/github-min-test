namespace WebsiteDatabase.Domain.Entities
{
    public class Sale
    {
        public Sale() { }

        public Sale(Guid id, Guid productCode, Guid customerId, int quantity, DateTime saleDate, decimal totalPrice)
        {
            Id = id;
            ProductCode = productCode;
            CustomerId = customerId;
            Quantity = quantity;
            SaleDate = saleDate;
            TotalPrice = totalPrice;
        }

        public Guid Id { get; set; }
        public Guid ProductCode { get; set; }
        public Guid CustomerId { get; set; }
        public int Quantity { get; set; }
        public DateTime SaleDate { get; set; }
        public decimal TotalPrice { get; set; }

        public Product Product { get; set; }    
        public Customer Customer { get; set; }
    }
}
