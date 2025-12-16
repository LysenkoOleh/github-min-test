using Microsoft.EntityFrameworkCore;
using WebsiteDatabase.Domain.Entities;
using WebsiteDatabase.Infastracture.Persistence.Configurations;

namespace WebsiteDatabase.Infastracture.Persistence.DatabaseContext
{
    public class ApplicationDBContext : DbContext
    {
        public ApplicationDBContext(DbContextOptions<ApplicationDBContext> contextOptions) 
            : base(contextOptions)
        {
        
        }

        public DbSet<Admin> admins { get; set; }
        public DbSet<Manager> managers { get; set; }
        public DbSet<Customer> customers { get; set; }
        public DbSet<Log> logs { get; set; }
        public DbSet<Setting> settings { get; set; }
        public DbSet<Cart> carts { get; set; }
        public DbSet<Sale> sales { get; set; }
        public DbSet<Stock> stocks { get; set; }
        public DbSet<Order> orders { get; set; }
        public DbSet<Product> products { get; set; }
        public DbSet<Supplier> suppliers { get; set; }
        public DbSet<Production> productions { get; set; }
        public DbSet<ProductSupplier> productSuppliers { get; set; }

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            modelBuilder.ApplyConfiguration(new ProductConfiguration());
            modelBuilder.ApplyConfiguration(new SupplierConfiguration());
            modelBuilder.ApplyConfiguration(new ProductSupplierConfiguration());
            modelBuilder.ApplyConfiguration(new StockConfiguration());
            modelBuilder.ApplyConfiguration(new ProductionConfiguration());
            modelBuilder.ApplyConfiguration(new OrderConfiguration());
            modelBuilder.ApplyConfiguration(new CartConfiguration()); 
            modelBuilder.ApplyConfiguration(new SaleConfiguration());

            base.OnModelCreating(modelBuilder);
        }
    }
}
