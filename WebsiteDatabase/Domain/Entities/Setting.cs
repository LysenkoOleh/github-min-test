namespace WebsiteDatabase.Domain.Entities
{
    public class Setting
    {
        public int Id { get; set; }
        public DateTime StartDate { get; set; }
        public DateTime EndDate { get; set; }
        public string DatabaseStoragePath { get; set; }
    }
}
