using System.Security.Cryptography.X509Certificates;
using WebsiteDatabase.Domain.Entities;

namespace WebsiteDatabase.Domain.Interfaces.EntitiesInterfaces
{ 
    public interface ILogRepository
    {
        public Task<List<Log>> GetAllLogsAsync();
        public Task<List<Log>> GetLogsByTimezoneAsync(DateTime startDate, DateTime endDate);
        public Task<List<Log>> GetLogsByEditerAsync(string editedBy);
        public Task CreateLogAsync(Guid id, string action, string userName, DateTime timestamp);
    }
}
