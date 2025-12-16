using WebsiteDatabase.Domain.Abstracts;

namespace WebsiteDatabase.Domain.Interfaces.EntitiesInterfaces
{
    public interface IUserRepository
    {
        public Task<User> GetByEmail(string email);
        public Task AddUser(Guid id, string fullname, string phone, string email, string passwordHashed, string role);
    }
}
