namespace WebsiteDatabase.Domain.Entities
{
    public class ProductSupplier
    {
        public ProductSupplier() { }

        public ProductSupplier(Guid id, Guid productCode, Guid supplierId, decimal price)
        {
            Id = id;
            ProductCode = productCode;
            SupplierId = supplierId;
            Price = price;
        }

        public Guid Id { get; set; }
        public Guid ProductCode { get; set; }
        public Guid SupplierId { get; set; }
        public decimal Price { get; set; }

        public Product Product { get; set; }
        public Supplier Supplier { get; set; }
    }
}
