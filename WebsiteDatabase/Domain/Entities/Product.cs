namespace WebsiteDatabase.Domain.Entities
{
    public class Product
    {
        public Product() { }

        public Product(Guid id, string name, string desc, decimal price, string image_url) 
        {
            Id = id;
            Name = name;
            Description = desc;
            Price = price;
            Image_URL = image_url;
        }

        public Guid Id { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public decimal Price { get; set; }
        public string Image_URL { get; set; }

        public ICollection<Cart> Carts { get; set; }
        public ICollection<ProductSupplier> ProductSuppliers { get; set; }

        public ICollection<Production> Productions { get; set; }
        public ICollection<Stock> Stocks { get; set; }        
        public ICollection<Sale> Sales { get; set; }             
    }
}
