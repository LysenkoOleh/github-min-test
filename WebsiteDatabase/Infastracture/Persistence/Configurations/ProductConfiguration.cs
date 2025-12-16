using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using WebsiteDatabase.Domain.Entities;

namespace WebsiteDatabase.Infastracture.Persistence.Configurations
{
    public class ProductConfiguration : IEntityTypeConfiguration<Product>
    {
        public void Configure(EntityTypeBuilder<Product> builder)
        {
            builder.HasKey(x => x.Id);

            builder.HasMany(p => p.Carts)
                .WithOne(p => p.Product)
                .HasForeignKey(c => c.ProductCode);

            builder.HasMany(p => p.Productions)
                   .WithOne(pr => pr.Product)
                   .HasForeignKey(pr => pr.ProductCode);

            builder.HasMany(p => p.Stocks)
                   .WithOne(s => s.Product)
                   .HasForeignKey(s => s.ProductCode);
        }
    }
}
