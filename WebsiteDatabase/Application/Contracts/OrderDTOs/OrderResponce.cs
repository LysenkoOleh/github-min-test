namespace WebsiteDatabase.Application.Contracts.OrderDTOs
{
    public record OrderResponce(
        Guid id,
        Guid customerId,
        Guid managerId,
        DateTime orderDate,
        string paymentMethod,
        string deliveryMethod,
        string implementation);
}
