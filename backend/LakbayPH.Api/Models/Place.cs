namespace LakbayPH.Api.Models;

public enum PlaceCategory
{
    Cr,
    Food,
    Coffee,
    DateSpot,
    Gas,
    Parking,
    Convenience,
    Charging,
    Atm,
    Tourist,
    HiddenGem,
}

public record ComfortBreakdown(
    double Cleanliness,
    double Safety,
    double Accessibility,
    double Value
);

public class Place
{
    public string Id { get; set; } = default!;
    public string Name { get; set; } = default!;
    public PlaceCategory Category { get; set; }
    public double Lat { get; set; }
    public double Lng { get; set; }
    public string Address { get; set; } = "";
    public double ComfortScore { get; set; }
    public ComfortBreakdown Breakdown { get; set; } = new(0, 0, 0, 0);
    public List<string> Tags { get; set; } = new();
    public string CoverEmoji { get; set; } = "📍";
    public string OpenHours { get; set; } = "";
    public string? Phone { get; set; }
    public int ReviewCount { get; set; }
    public int DistanceMeters { get; set; }
    public DateTime? LastVerifiedAt { get; set; }
    public bool IsOpen { get; set; } = true;
    public bool IsFloodSafe { get; set; } = true;
    public string? CoverImageUrl { get; set; }
    public List<string> ImageUrls { get; set; } = new();
}
