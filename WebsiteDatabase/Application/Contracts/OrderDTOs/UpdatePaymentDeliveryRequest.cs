using Microsoft.AspNetCore.Mvc;

namespace WebsiteDatabase.Application.Contracts.OrderDTOs
{
    public record UpdatePaymentDeliveryRequest (
        string id, 
        string payment, 
        string delivery);
}
