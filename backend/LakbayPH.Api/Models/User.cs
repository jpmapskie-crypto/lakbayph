namespace LakbayPH.Api.Models;

public class User
{
    public string Id { get; set; } = Guid.NewGuid().ToString("N")[..8];
    public string Email { get; set; } = string.Empty;
    public string Name { get; set; } = string.Empty;
    public string PasswordHash { get; set; } = string.Empty;
    public string AvatarEmoji { get; set; } = "🧑";
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
}
