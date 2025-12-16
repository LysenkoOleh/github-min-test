namespace WebsiteDatabase.Application.Contracts.OrderDTOs
{
    public record OrderRequest(
        string CustomerId,
        string ManagerId,
        decimal Price,
        string Payment,
        string Delivery,
        string Implementation, 
        string productName);

}


