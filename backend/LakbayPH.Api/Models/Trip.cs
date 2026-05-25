namespace LakbayPH.Api.Models;

public enum TripStatus { Upcoming, Ongoing, Past }
public enum TravelMode { Drive, Commute, Walk, Bike }

public record TripStop(string PlaceId, string Name, string EtaLabel, double ComfortScore, string Emoji);

public class Trip
{
    public string Id { get; set; } = default!;
    public string Title { get; set; } = default!;
    public string CoverEmoji { get; set; } = "🧭";
    public string OriginLabel { get; set; } = "";
    public string DestinationLabel { get; set; } = "";
    public double OriginLat { get; set; }
    public double OriginLng { get; set; }
    public double DestLat { get; set; }
    public double DestLng { get; set; }
    public DateTime StartAt { get; set; }
    public DateTime? EndAt { get; set; }
    public TripStatus Status { get; set; }
    public TravelMode Mode { get; set; }
    public double EstimatedCostPhp { get; set; }
    public List<TripStop> Stops { get; set; } = new();
    public double Progress { get; set; }
}
