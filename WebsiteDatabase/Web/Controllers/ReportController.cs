using Microsoft.AspNetCore.Mvc;
using QuestPDF.Fluent;
using QuestPDF.Helpers;
using QuestPDF.Infrastructure;
using WebsiteDatabase.Application.Services;
using WebsiteDatabase.Infastracture.Repositories;

namespace WebsiteDatabase.Web.Controllers
{
    [ApiController]
    [Route("reports")]
    public class ReportController : ControllerBase
    {
        private readonly ReportRepository _reportRepository;
        public ReportController(ReportRepository reportRepository) 
        {
            _reportRepository = reportRepository;
        }

        [HttpGet("report-orders-dynamic")]
        public async Task<IActionResult> GetAllOrdersReport()
        {
            QuestPDF.Settings.License = LicenseType.Community;

            var orders = await _reportRepository.GetAllOrdersForReport();

            if (orders == null || !orders.Any())
                return NotFound("Немає даних про замовлення");

            using var memoryStream = new MemoryStream();

            Document.Create(container =>
            {
                container.Page(page =>
                {
                    page.Size(PageSizes.A3);
                    page.Margin(30);
                    page.DefaultTextStyle(x => x.FontSize(12));

                    page.Content().Column(column =>
                    {
                        column.Item().Text("Динаміка замовлень").AlignCenter().FontSize(16).Bold();

                        column.Item().Table(table =>
                        {
                            table.ColumnsDefinition(columns =>
                            {
                                columns.RelativeColumn();     
                                columns.RelativeColumn(1);      
                                columns.ConstantColumn(80);    
                                columns.RelativeColumn(0.7f);  
                                columns.RelativeColumn(0.6f);
                                columns.RelativeColumn(0.6f);
                            });

                            table.Header(header =>
                            {
                                header.Cell().Border(1).Text("Клієнт").Bold();
                                header.Cell().Border(1).Text("Менеджер").Bold();
                                header.Cell().Border(1).Text("Дата").Bold();
                                header.Cell().Border(1).Text("Оплата").Bold();
                                header.Cell().Border(1).Text("Доставка").Bold();
                                header.Cell().Border(1).Text("Статус").Bold();
                            });

                            foreach (var o in orders)
                            {
                                table.Cell().Border(1).Text(o.customer_name.ToString());
                                table.Cell().Border(1).Text(o.manager_name.ToString());
                                table.Cell().Border(1).Text(o.data);
                                table.Cell().Border(1).Text(o.payment);
                                table.Cell().Border(1).Text(o.post);
                                table.Cell().Border(1).Text(o.status.ToString());
                            }
                        });
                    });
                });
            })
            .GeneratePdf(memoryStream);

            memoryStream.Position = 0;
            return File(memoryStream.ToArray(), "application/pdf", "Order_Dynamic_Report.pdf");
        }


        [HttpGet("report-customers")]
        public async Task<IActionResult> GetCustomerOrderHistory()
        {
                QuestPDF.Settings.License = LicenseType.Community;

                var orders = await _reportRepository.GetCustomersLatestOrders();

                if (orders == null || !orders.Any())
                    return NotFound("Немає клієнтів");

                using var memoryStream = new MemoryStream();

                Document.Create(container =>
                {
                    container.Page(page =>
                    {
                        page.Size(PageSizes.A3);
                        page.Margin(30);
                        page.DefaultTextStyle(x => x.FontSize(12));

                        page.Content().Column(column =>
                        {
                            column.Item().Text("Замовники за останній місяць").AlignCenter().FontSize(16).Bold();

                            column.Item().Table(table =>
                            {
                                table.ColumnsDefinition(columns =>
                                {
                                    columns.RelativeColumn();
                                    columns.RelativeColumn();
                                    columns.ConstantColumn(60);
                                });

                                table.Header(header =>
                                {
                                    header.Cell().Border(1).Text("Клієнт").Bold();
                                    header.Cell().Border(1).Text("Номер телефону").Bold();
                                    header.Cell().Border(1).Text("Кількість замовлень").Bold();
                                });

                                foreach (var o in orders)
                                {
                                    table.Cell().Border(1).Text(o.fullname.ToString());
                                    table.Cell().Border(1).Text(o.phone.ToString());
                                    table.Cell().Border(1).Text(o.orderCount.ToString());
                                }
                            });
                        });
                    });
                })
                .GeneratePdf(memoryStream);

                memoryStream.Position = 0;
                return File(memoryStream.ToArray(), "application/pdf", "CustomersLatest_Month.pdf");
            }
        

        [HttpGet("report-sales-week")]
        public async Task<IActionResult> GetSalesForWeek()
        {
            QuestPDF.Settings.License = LicenseType.Community;

            var sales = await _reportRepository.GetSalesForLatestWeek();

            if (sales == null || !sales.Any())
                return NotFound("Немає продажів за останній тиждень");

            using var memoryStream = new MemoryStream();

            Document.Create(container =>
            {
                container.Page(page =>
                {
                    page.Size(PageSizes.A3);
                    page.Margin(30);
                    page.DefaultTextStyle(x => x.FontSize(12));

                    page.Content().Column(column =>
                    {
                        column.Item().Text("Продажі за останній тиждень").AlignCenter().FontSize(16).Bold();

                        column.Item().Table(table =>
                        {
                            table.ColumnsDefinition(columns =>
                            {
                                columns.RelativeColumn(1);
                                columns.RelativeColumn();
                                columns.RelativeColumn();
                                columns.RelativeColumn();
                                columns.RelativeColumn();
                            });
 
                            table.Header(header =>
                            {
                                header.Cell().Border(1).Text("Клієнт").Bold();
                                header.Cell().Border(1).Text("Товар").Bold();
                                header.Cell().Border(1).Text("Кількість").Bold();
                                header.Cell().Border(1).Text("Дата продажу").Bold();
                                header.Cell().Border(1).Text("Сума").Bold();
                            });

                            foreach (var s in sales)
                            {
                                table.Cell().Border(1).Text(s.customer_name.ToString());
                                table.Cell().Border(1).Text(s.productName.ToString());
                                table.Cell().Border(1).Text(s.quantity.ToString());
                                table.Cell().Border(1).Text(s.saleDate.ToString());
                                table.Cell().Border(1).Text(s.totalPrice.ToString("C"));
                            }
                        });
                    });
                });
            })
            .GeneratePdf(memoryStream);
            memoryStream.Position = 0;
            return File(memoryStream.ToArray(), "application/pdf", "SalesReport_Week.pdf");
        }

        [HttpGet("report-orders-by-customer")]
        public async Task<IActionResult> GetOrdersByCustomer([FromQuery]Guid customerId)
        {
            QuestPDF.Settings.License = LicenseType.Community;

            var orders = await _reportRepository.GetOrdersByCustomerId(customerId);

            if (orders == null || !orders.Any())
                return NotFound("У клієнта немає замовлень");

            using var memoryStream = new MemoryStream();

            Document.Create(container =>
            {
                container.Page(page =>
                {
                    page.Size(PageSizes.A3);
                    page.Margin(30);
                    page.DefaultTextStyle(x => x.FontSize(12));

                    page.Content().Column(column =>
                    {
                        column.Item().Text("Замовлення клієнта").AlignCenter().FontSize(16).Bold();

                        column.Item().Table(table =>
                        {
                            table.ColumnsDefinition(columns =>
                            {
                                columns.RelativeColumn();
                                columns.RelativeColumn();
                                columns.RelativeColumn();
                                columns.RelativeColumn();
                            });

                            table.Header(header =>
                            {
                                header.Cell().Border(1).Text("Клієнт").Bold();
                                header.Cell().Border(1).Text("Менеджер").Bold();
                                header.Cell().Border(1).Text("Дата").Bold();
                                header.Cell().Border(1).Text("Статус").Bold();
                            });

                            foreach (var o in orders)
                            {
                                table.Cell().Border(1).Text(o.Customer_FullName.ToString());
                                table.Cell().Border(1).Text(o.Manager_FullName.ToString());
                                table.Cell().Border(1).Text(o.OrderDate.ToString());
                                table.Cell().Border(1).Text(o.Implementation.ToString());
                            }
                        });
                    });
                });
            })
            .GeneratePdf(memoryStream);

            memoryStream.Position = 0;
            return File(memoryStream.ToArray(), "application/pdf", $"CustomerOrders_{customerId}.pdf");
        }
    }
}
