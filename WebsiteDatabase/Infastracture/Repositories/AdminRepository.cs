using WebsiteDatabase.Infastracture.Persistence.DatabaseContext;

namespace WebsiteDatabase.Infastracture.Repositories
{
    public class AdminRepository
    {
        private readonly ApplicationDBContext _context;
        public AdminRepository(ApplicationDBContext context) 
        { 
            _context = context;
        }
    }
}
