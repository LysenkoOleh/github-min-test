namespace WebsiteDatabase.Domain.Entities
{
    public class Stock
    {
        public Stock() { }

        public Stock(Guid id, Guid productCode, Guid supplierId, int quantity, DateTime arrivalDate)
        {
            Id = id;
            ProductCode = productCode;
            SupplierId = supplierId;
            Quantity = quantity;
            ArrivalDate = arrivalDate;
        }

        public Guid Id { get; set; }
        public Guid ProductCode { get; set; }
        public Guid SupplierId { get; set; }
        public int Quantity { get; set; }
        public DateTime ArrivalDate { get; set; }

        public Product Product { get; set; }   
        public Supplier Supplier { get; set; }
    }
}
