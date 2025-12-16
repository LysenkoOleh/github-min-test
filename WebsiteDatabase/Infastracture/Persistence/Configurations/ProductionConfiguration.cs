using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using WebsiteDatabase.Domain.Entities;

namespace WebsiteDatabase.Infastracture.Persistence.Configurations
{
    public class ProductionConfiguration : IEntityTypeConfiguration<Production>
    {
        public void Configure(EntityTypeBuilder<Production> builder)
        {
            builder.HasKey(p => p.Id);

            builder.HasOne(p => p.Product)
                   .WithMany(pr => pr.Productions)
                   .HasForeignKey(p => p.ProductCode);
        }
    }
}
