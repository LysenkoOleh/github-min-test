using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using WebsiteDatabase.Domain.Entities;

namespace WebsiteDatabase.Infastracture.Persistence.Configurations
{
    public class ProductSupplierConfiguration : IEntityTypeConfiguration<ProductSupplier>
    {
        public void Configure(EntityTypeBuilder<ProductSupplier> builder)
        {
            builder.HasKey(S => S.Id);

            builder.HasOne(p => p.Product)
                .WithMany(s => s.ProductSuppliers)
                .HasForeignKey(p => p.ProductCode);

            builder.HasOne(s => s.Supplier)
                .WithMany(p => p.ProductSuppliers)
                .HasForeignKey(p => p.SupplierId);
        }
    }
}
