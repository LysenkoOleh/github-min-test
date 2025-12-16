using WebsiteDatabase.Domain.Abstracts;

namespace WebsiteDatabase.Domain.Entities
{
    public class Customer : User
    {
        public Customer(Guid id, string fullName, string phone, 
            string email, string passwordHash, string role, int ordersCount)
        {
            Id = id;
            FullName = fullName;
            Phone = phone;
            Email = email;
            PasswordHash = passwordHash;
            Role = role;
            OrdersCount = ordersCount;
        }

        public Customer(Guid id, string fullName, string phone, string email, string passwordHash, string role)
        {
            Id = id;
            FullName = fullName;
            Phone = phone;
            Email = email;
            PasswordHash = passwordHash;
            Role = role;
        }

        public override Guid Id { get; set; }
        public override string FullName { get; set; }
        public override string Phone { get; set; }
        public override string Email { get; set; }
        public override string PasswordHash { get; set; }
        public override string Role { get; set; }
        public int OrdersCount {  get; set; }

        public ICollection<Sale> Sales { get; set; }
        public ICollection<Order> Orders { get; set; }

        public override User Create(Guid id, string fullName, string phone,
            string email, string passwordHash, string role)
        {
            return new Customer(id, fullName, phone, email, passwordHash, role);
        }
    }
}
