using AutoMapper;
using Microsoft.AspNetCore.Mvc.Infrastructure;
using Microsoft.EntityFrameworkCore;
using WebsiteDatabase.Domain.Abstracts;
using WebsiteDatabase.Domain.Entities;
using WebsiteDatabase.Domain.Interfaces.EntitiesInterfaces;
using WebsiteDatabase.Infastracture.Persistence.DatabaseContext;

namespace WebsiteDatabase.Infastracture.Repositories
{
    public class UserRepository : IUserRepository
    {
        private readonly ApplicationDBContext _dbContext;
        private readonly IMapper mapper;

        public UserRepository(ApplicationDBContext applicationDB, IMapper _mapper) 
        {
            _dbContext = applicationDB;
            mapper = _mapper;
        }

        public async Task<User> GetByEmail(string email) 
        {
            var admin = await _dbContext.admins
                .AsNoTracking()
                .FirstOrDefaultAsync(u => u.Email == email);

            if(admin != null)
                return admin;

            var manager = await _dbContext.managers
                .AsNoTracking()
                .FirstOrDefaultAsync(u => u.Email == email);

            if (manager != null)
                return manager;

            var customer = await _dbContext.customers
                .AsNoTracking()
                .FirstOrDefaultAsync(u => u.Email == email);

            return customer; 
        }

        public async Task AddUser(Guid id, string fullname, string phone, string email, string passwordHashed, string role)
        {
            switch (role)
            {
                case "Admin":
                    await _dbContext.admins.AddAsync(new Admin(id, fullname, phone, email, passwordHashed, role));
                    break;
                case "Manager":
                    await _dbContext.managers.AddAsync(new Manager(id, fullname, phone, email, passwordHashed, role));
                    break;
                case "Customer":
                    await _dbContext.customers.AddAsync(new Customer(id, fullname, phone, email, passwordHashed, role));
                    break;
            }

            await _dbContext.SaveChangesAsync();
        }
    }
}
