using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using WebsiteDatabase.Domain.Entities;

namespace WebsiteDatabase.Infastracture.Persistence.Configurations
{
    public class SupplierConfiguration : IEntityTypeConfiguration<Supplier>
    {
        public void Configure(EntityTypeBuilder<Supplier> builder)
        {
            builder.HasKey(s => s.Id);

            builder.HasMany(s => s.Stocks)
                   .WithOne(st => st.Supplier)
                   .HasForeignKey(st => st.SupplierId);
        }
    }
}
