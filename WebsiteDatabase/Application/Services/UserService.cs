using WebsiteDatabase.Domain.Abstracts;
using WebsiteDatabase.Domain.Entities;
using WebsiteDatabase.Domain.Interfaces.Auth;
using WebsiteDatabase.Domain.Interfaces.EntitiesInterfaces;
using WebsiteDatabase.Domain.Interfaces.Tokens;
using WebsiteDatabase.Infastracture.JwtService;

namespace WebsiteDatabase.Application.Services
{
    public class UserService
    {
        private readonly IUserRepository userRepository;
        private readonly IPasswordHasher passwordHasher;
        private readonly IJwtProvider jwtProvider;
        public UserService(IUserRepository _userRepository, IPasswordHasher _passwordHasher, IJwtProvider _jwtProvider)
        {
            userRepository = _userRepository;
            passwordHasher = _passwordHasher;
            jwtProvider = _jwtProvider;
        }

        public async Task Register(string fullname, string phone, string email, string password, string role)
        {
            var hashedPassword = passwordHasher.GenerateToken(password);

            await userRepository.AddUser(Guid.NewGuid(), fullname, phone, email, hashedPassword, role);
        }

        public async Task<string> Login(string email, string password)
        {
            var user = await userRepository.GetByEmail(email);

            var result = passwordHasher.Verify(password, user.PasswordHash);

            if (result == false)
            {
                throw new Exception("not found");
            }

            var token = jwtProvider.GenerateToken(user);
            return token;
        }
    }
}
