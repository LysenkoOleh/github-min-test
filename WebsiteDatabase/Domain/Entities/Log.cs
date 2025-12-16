namespace WebsiteDatabase.Domain.Entities
{
    public class Log
    {
        public Guid Id { get; set; }
        public string UserName { get; set; }
        public string Action { get; set; }
        public DateTime Timestamp { get; set; } = DateTime.UtcNow; 
    }
}
