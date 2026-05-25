namespace LakbayPH.Api.Models;

public class Review
{
    public string Id { get; set; } = default!;
    public string PlaceId { get; set; } = default!;
    public string PlaceName { get; set; } = "";
    public string UserName { get; set; } = default!;
    public string UserAvatarEmoji { get; set; } = "👤";
    public double Rating { get; set; }
    public double ComfortScore { get; set; }
    public string Body { get; set; } = "";
    public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    public int Likes { get; set; }
    public int Comments { get; set; }
}
