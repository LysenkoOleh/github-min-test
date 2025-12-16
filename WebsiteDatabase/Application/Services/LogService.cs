using WebsiteDatabase.Application.Contracts.LogDTOs;
using WebsiteDatabase.Domain.Interfaces.EntitiesInterfaces;

namespace WebsiteDatabase.Application.Services
{
    public class LogService
    {
        private readonly ILogRepository _logRepository;

        public LogService(ILogRepository logRepository) 
        {
            _logRepository = logRepository;
        }

        public async Task<List<LogResponce>> ReadAll()
        {
            var logs = await _logRepository.GetAllLogsAsync();

            return logs.Select(l => new LogResponce(l.Id, l.UserName, l.Action, l.Timestamp))
                .ToList();
        }

        public async Task<List<LogResponce>> ReadByTime(string start, string end)
        {
            var dateStart = DateTime.Parse(start);
            var dateEnd = DateTime.Parse(end);

            var logs = await _logRepository.GetLogsByTimezoneAsync(dateStart, dateEnd);

            return logs.Select(l => new LogResponce(l.Id, l.UserName, l.Action, l.Timestamp))
                .ToList();
        }

        public async Task<List<LogResponce>> ReadByEditor(string editedBy)
        {
            var logs = await _logRepository.GetLogsByEditerAsync(editedBy);

            return logs.Select(l => new LogResponce(l.Id, l.UserName, l.Action, l.Timestamp))
                .ToList();
        }

        public async Task Create(string action, string userName, string timestamp) =>
            await _logRepository.CreateLogAsync(Guid.NewGuid(), action, userName, DateTime.Parse(timestamp));
    }
}
