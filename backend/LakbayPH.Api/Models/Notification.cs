using System.Text.Json.Serialization;

namespace LakbayPH.Api.Models;

[JsonConverter(typeof(JsonStringEnumConverter))]
public enum NotificationKind
{
    Flood,
    Trip,
    Comfort,
    Community,
    System,
    Ai,
}

public class Notification
{
    public string Id { get; set; } = Guid.NewGuid().ToString("N")[..8];
    public NotificationKind Kind { get; set; }
    public string Title { get; set; } = string.Empty;
    public string Body { get; set; } = string.Empty;
    public bool Unread { get; set; } = true;
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public string? UserId { get; set; }
}
