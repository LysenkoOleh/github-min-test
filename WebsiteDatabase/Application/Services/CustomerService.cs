using System.Numerics;
using WebsiteDatabase.Application.Contracts.CustomerDTOs;
using WebsiteDatabase.Domain.Entities;
using WebsiteDatabase.Domain.Interfaces.RepositoryInterfaces;

namespace WebsiteDatabase.Application.Services
{
    public class CustomerService
    {
        private readonly ICustomerRepository _customerRepository;

        public CustomerService(ICustomerRepository customerRepository)
        {
            _customerRepository = customerRepository;
        }

        public async Task Delete(string id) =>
            await _customerRepository.DeleteAsync(Guid.Parse(id));

        public async Task<List<CustomerResponce>> ReadLatestOrders()
        {
            var latestOrders = await _customerRepository.GetByLatestOrdersAsync();

            var convertedResult = latestOrders
                .Select(o => new CustomerResponce
                (
                    o.Id,
                    o.FullName,
                    o.Phone,
                    o.Email,
                    o.PasswordHash,
                    o.Role,
                    o.OrdersCount
                ))
                .ToList();

            return convertedResult;
        }

        public async Task<CustomerResponce> ReadByName(string fullName)
        {
            var customer = await _customerRepository.GetByNameAsync(fullName);

            return new CustomerResponce(customer.Id, customer.FullName, customer.Phone, customer.Email, customer.PasswordHash, customer.Role, customer.OrdersCount);
        }

        public async Task<CustomerResponce> ReadByPhone(string phone)
        {
            var customer = await _customerRepository.GetByPhoneAsync(phone);

            return new CustomerResponce(customer.Id, customer.FullName, customer.Phone, customer.Email, customer.PasswordHash, customer.Role, customer.OrdersCount);
        }

        public async Task<List<CustomerResponce>> ReadAll()
        {
            var orders = await _customerRepository.GetCustomersAsync();

            var convertedResult = orders
                .Select(o => new CustomerResponce
                (
                    o.Id,
                    o.FullName,
                    o.Phone,
                    o.Email,
                    o.PasswordHash,
                    o.Role,
                    o.OrdersCount
                ))
                .ToList();

            return convertedResult;
        }
    }
}
