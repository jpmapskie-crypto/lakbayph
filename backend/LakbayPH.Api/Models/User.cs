namespace LakbayPH.Api.Models;

public class User
{
    public const int DefaultTripPlanCredits = 2;

    public string Id { get; set; } = Guid.NewGuid().ToString("N")[..8];
    public string Username { get; set; } = string.Empty;
    public string AvatarEmoji { get; set; } = "🧭";
    public int TripPlanCredits { get; set; } = DefaultTripPlanCredits;
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
}
