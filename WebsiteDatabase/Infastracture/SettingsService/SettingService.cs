using Microsoft.EntityFrameworkCore;
using WebsiteDatabase.Domain.Entities;
using WebsiteDatabase.Infastracture.Persistence.DatabaseContext;

namespace WebsiteDatabase.Infastracture.SettingsService
{
    public class SettingsService
    {
        private readonly ApplicationDBContext _context;

        public SettingsService(ApplicationDBContext context)
        {
            _context = context;
        }

        public async Task<Setting> GetSettingsAsync()
        {
            return await _context.settings.FirstOrDefaultAsync();
        }

        public async Task UpdateSettingsAsync(Setting setting)
        {
            var existing = await _context.settings.FirstOrDefaultAsync();
            if (existing != null)
            {
                existing.StartDate = setting.StartDate;
                existing.EndDate = setting.EndDate;
                existing.DatabaseStoragePath = setting.DatabaseStoragePath;
                await _context.SaveChangesAsync();
            }
        }
    }
}
