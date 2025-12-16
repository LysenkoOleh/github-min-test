namespace WebsiteDatabase.Domain.Entities
{
    public class Supplier
    {
        public Supplier() { }   

        public Supplier(Guid id, string fullName, string phone, string companyName, string adress)
        {
            Id = id;
            FullName = fullName;
            Phone = phone;
            CompanyName = companyName;
            Adress = adress;
        }

        public Guid Id { get; set; }
        public string FullName { get; set; }
        public string Phone { get; set; } 
        public string CompanyName { get; set; }
        public string Adress { get; set; }

        public ICollection<Stock> Stocks { get; set; } 

        public ICollection<ProductSupplier> ProductSuppliers { get; set; }
    }
} 
