using Microsoft.EntityFrameworkCore;
using WebsiteDatabase.Domain.Entities;
using WebsiteDatabase.Domain.Interfaces.EntitiesInterfaces;
using WebsiteDatabase.Infastracture.Persistence.DatabaseContext;

namespace WebsiteDatabase.Infastracture.Repositories
{
    public class LogRepository : ILogRepository
    {
        private readonly ApplicationDBContext context;

        public LogRepository(ApplicationDBContext _context) => context = _context;

        #region Все логи
        public async Task<List<Log>> GetAllLogsAsync()
        {
            var logs = await context.logs
                .OrderByDescending(l => l.Timestamp)
                .Select(l => new Log
                {
                    Id = l.Id,
                    Action = l.Action,
                    UserName = l.UserName,
                    Timestamp = l.Timestamp,
                })
                .ToListAsync();

            return logs;
        }
        #endregion

        #region Логи за промежуток времени
        public async Task<List<Log>> GetLogsByTimezoneAsync(DateTime startDate, DateTime endDate)
        {


            var logs = await context.logs
                .Where(l => l.Timestamp >= startDate && l.Timestamp <= endDate)
                .Select(l => new Log
                {
                    Id = l.Id,
                    Action = l.Action,
                    UserName = l.UserName,
                    Timestamp = l.Timestamp,
                })
                .ToListAsync();

            return logs;
        }
        #endregion

        #region Логи по пользователю
        public async Task<List<Log>> GetLogsByEditerAsync(string editedBy)
        {
            var logs = await context.logs
                .Where(l => l.UserName == editedBy)
                .Select(l => new Log
                {
                    Id = l.Id,
                    Action = l.Action,
                    UserName = l.UserName,
                    Timestamp = l.Timestamp,
                })
                .ToListAsync();

            return logs;
        }
        #endregion

        #region Создать лог
        public async Task CreateLogAsync(Guid id, string action, string userName, DateTime timestamp)
        {
            var log = new Log
            {
                Id = id,
                Action = action,
                UserName = userName,
                Timestamp = timestamp.ToUniversalTime(),
            };

            await context.logs.AddAsync(log);
            await context.SaveChangesAsync();
        }
        #endregion
    }
}
