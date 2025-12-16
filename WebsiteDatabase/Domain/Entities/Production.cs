namespace WebsiteDatabase.Domain.Entities
{
    public class Production
    {
        public Production() { }

        public Production(Guid id, Guid productCode, int quantity, DateTime start, DateTime end)
        {
            Id = id;
            ProductCode = productCode;
            Quantity = quantity;
            StartDate = start;
            EndDate = end;
        }

        public Guid Id { get; set; }
        public Guid ProductCode { get; set; }
        public int Quantity { get; set; }
        public DateTime StartDate { get; set; }
        public DateTime EndDate { get; set; }

        public Product Product { get; set; } 
    }
}
