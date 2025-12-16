using System.ComponentModel.DataAnnotations;
using System.Data;
using System.Numerics;
using WebsiteDatabase.Domain.Entities;

namespace WebsiteDatabase.Domain.Abstracts
{
    public abstract class User
    {
        public virtual Guid Id { get; set; }

        [Required]
        public virtual string FullName { get; set; }
        
        [Required]
        public virtual string Phone { get;  set; }

        [Required]
        public virtual string Email { get;  set; }

        [Required]
        public virtual string PasswordHash { get; set; }

        [Required]
        public virtual string Role { get; set; }

        public abstract User Create(Guid id, string fullName, string phone,
            string email, string passwordHash, string role);

        public ICollection<Order> Orders { get; set; }
    }
}
