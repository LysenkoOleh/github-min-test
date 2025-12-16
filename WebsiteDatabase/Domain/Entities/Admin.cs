using WebsiteDatabase.Domain.Abstracts;

namespace WebsiteDatabase.Domain.Entities
{
    public class Admin : User
    {
        public Admin(Guid id, string fullName, string phone, string email, string passwordHash, string role)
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
        public override string PasswordHash { get;  set; }
        public override string Role { get; set; }

        public override User Create(Guid id, string fullName, string phone, string email, string passwordHash, string role)
        {
            return new Admin(id, fullName, phone, email, passwordHash, role);
        }
    }
}
