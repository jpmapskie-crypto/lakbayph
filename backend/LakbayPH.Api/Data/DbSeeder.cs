using LakbayPH.Api.Models;
using LakbayPH.Api.Services;
using Microsoft.EntityFrameworkCore;

namespace LakbayPH.Api.Data;

public static class DbSeeder
{
    public static async Task SeedAsync(AppDbContext db, IAuthService auth)
    {
        await db.Database.MigrateAsync();

        if (!await db.Places.AnyAsync())
        {
            db.Places.AddRange(GetPlaces());
        }
        if (!await db.Trips.AnyAsync())
        {
            db.Trips.AddRange(GetTrips());
        }
        if (!await db.Reviews.AnyAsync())
        {
            db.Reviews.AddRange(GetReviews());
        }
        if (!await db.Users.AnyAsync())
        {
            db.Users.AddRange(GetUsers(auth));
        }
        if (!await db.Notifications.AnyAsync())
        {
            db.Notifications.AddRange(GetNotifications());
        }
        await db.SaveChangesAsync();
    }

    private static List<User> GetUsers(IAuthService auth) => new()
    {
        new User
        {
            Id = "u1",
            Email = "demo@lakbayph.app",
            Name = "Demo User",
            PasswordHash = auth.HashPassword("demo1234"),
            AvatarEmoji = "🧭",
        },
        new User
        {
            Id = "u2",
            Email = "maria@lakbayph.app",
            Name = "Maria S.",
            PasswordHash = auth.HashPassword("maria1234"),
            AvatarEmoji = "🌸",
        },
        new User
        {
            Id = "u3",
            Email = "juan@lakbayph.app",
            Name = "Juan dela Cruz",
            PasswordHash = auth.HashPassword("juan1234"),
            AvatarEmoji = "🧑‍💻",
        },
    };

    private static List<Notification> GetNotifications()
    {
        var now = DateTime.UtcNow;
        return new()
        {
            new Notification
            {
                Id = "n1",
                Kind = NotificationKind.Flood,
                Title = "Flood alert · España Blvd",
                Body = "Knee-deep flooding reported · reroute suggested.",
                Unread = true,
                CreatedAt = now.AddMinutes(-2),
            },
            new Notification
            {
                Id = "n2",
                Kind = NotificationKind.Trip,
                Title = "Continue your trip to BGC",
                Body = "You're 12 min away from High Street. Tap to resume.",
                Unread = true,
                CreatedAt = now.AddMinutes(-12),
            },
            new Notification
            {
                Id = "n3",
                Kind = NotificationKind.Comfort,
                Title = "CR Verified · SM North 3F",
                Body = "Maria S. just confirmed clean conditions (9.4 Comfort).",
                Unread = false,
                CreatedAt = now.AddMinutes(-34),
            },
            new Notification
            {
                Id = "n4",
                Kind = NotificationKind.Ai,
                Title = "Lakbay suggests a Sunday plan",
                Body = "Antipolo + Sip & Gogh + Pinto Art Museum. 4h, ₱680.",
                Unread = false,
                CreatedAt = now.AddHours(-2),
            },
            new Notification
            {
                Id = "n5",
                Kind = NotificationKind.Community,
                Title = "You earned the \u201CCleanliness Sentinel\u201D badge",
                Body = "+50 Comfort Points · Lv. 5 unlocked",
                Unread = false,
                CreatedAt = now.AddHours(-4),
            },
            new Notification
            {
                Id = "n6",
                Kind = NotificationKind.System,
                Title = "Offline Manila pack updated",
                Body = "180 MB · refreshed with latest CR data.",
                Unread = false,
                CreatedAt = now.AddDays(-1),
            },
        };
    }

    private static List<Place> GetPlaces() => new()
    {
        new Place
        {
            Id = "p1",
            Name = "SM North EDSA — 3F Restroom",
            Category = PlaceCategory.Cr,
            Lat = 14.6566, Lng = 121.0309,
            Address = "North Avenue, Quezon City",
            ComfortScore = 9.4,
            Breakdown = new(9.6, 9.5, 9.2, 9.0),
            Tags = new() { "Free", "Bidet", "PWD", "Verified 2h ago" },
            CoverEmoji = "🚻",
            OpenHours = "Open · 10AM – 10PM",
            DistanceMeters = 320,
            ReviewCount = 184,
            LastVerifiedAt = DateTime.UtcNow.AddHours(-2),
            CoverImageUrl = "https://images.unsplash.com/photo-1554629947-334ff61d85dc?w=800",
            ImageUrls = new()
            {
                "https://images.unsplash.com/photo-1554629947-334ff61d85dc?w=800",
                "https://images.unsplash.com/photo-1584622650111-993a426fbf0a?w=800",
            },
        },
        new Place
        {
            Id = "p2",
            Name = "Mang Larry's Isawan",
            Category = PlaceCategory.Food,
            Lat = 14.6537, Lng = 121.0686,
            Address = "UP Diliman, Quezon City",
            ComfortScore = 8.7,
            Breakdown = new(8.4, 8.8, 8.6, 9.6),
            Tags = new() { "Budget", "Local Fave", "Open Late" },
            CoverEmoji = "🍢",
            OpenHours = "Open · 4PM – 1AM",
            DistanceMeters = 540,
            ReviewCount = 322,
            CoverImageUrl = "https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=800",
        },
        new Place
        {
            Id = "p3",
            Name = "Shell Select — EDSA",
            Category = PlaceCategory.Gas,
            Lat = 14.6280, Lng = 121.0420,
            Address = "EDSA cor. Quezon Ave",
            ComfortScore = 8.9,
            Breakdown = new(9.0, 9.2, 8.8, 8.4),
            Tags = new() { "24/7", "Clean CR", "EV Charging" },
            CoverEmoji = "⛽",
            OpenHours = "24/7",
            DistanceMeters = 1200,
            ReviewCount = 94,
            CoverImageUrl = "https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=800",
        },
        new Place
        {
            Id = "p4",
            Name = "Ayala Triangle Parking",
            Category = PlaceCategory.Parking,
            Lat = 14.5556, Lng = 121.0252,
            Address = "Ayala Avenue, Makati",
            ComfortScore = 9.1,
            Breakdown = new(9.0, 9.6, 9.2, 8.6),
            Tags = new() { "Safe", "CCTV", "Covered" },
            CoverEmoji = "🅿️",
            OpenHours = "24/7",
            DistanceMeters = 2200,
            ReviewCount = 56,
            CoverImageUrl = "https://images.unsplash.com/photo-1470224114660-3f6686c562eb?w=800",
        },
        new Place
        {
            Id = "p5",
            Name = "7-Eleven Katipunan",
            Category = PlaceCategory.Convenience,
            Lat = 14.6391, Lng = 121.0773,
            Address = "Katipunan Ave, QC",
            ComfortScore = 8.2,
            Breakdown = new(8.0, 8.4, 9.0, 8.4),
            Tags = new() { "24/7", "ATM", "Hot Meals" },
            CoverEmoji = "🏪",
            OpenHours = "24/7",
            DistanceMeters = 410,
            ReviewCount = 41,
            CoverImageUrl = "https://images.unsplash.com/photo-1587351021759-3e566b6af7cc?w=800",
        },
        new Place
        {
            Id = "p6",
            Name = "Evrocharge BGC Hub",
            Category = PlaceCategory.Charging,
            Lat = 14.5547, Lng = 121.0500,
            Address = "32nd St., BGC",
            ComfortScore = 9.0,
            Breakdown = new(9.0, 9.4, 8.8, 8.6),
            Tags = new() { "Fast Charge", "Café Inside", "Pet-friendly" },
            CoverEmoji = "🔌",
            OpenHours = "6AM – 12MN",
            DistanceMeters = 3400,
            ReviewCount = 28,
        },
        new Place
        {
            Id = "p7",
            Name = "BPI ATM — Glorietta 3",
            Category = PlaceCategory.Atm,
            Lat = 14.5520, Lng = 121.0246,
            Address = "Glorietta, Makati",
            ComfortScore = 8.4,
            Breakdown = new(8.6, 9.0, 8.8, 7.4),
            Tags = new() { "24/7", "Indoor", "PWD" },
            CoverEmoji = "🏧",
            OpenHours = "24/7",
            DistanceMeters = 1800,
            ReviewCount = 18,
        },
        new Place
        {
            Id = "p8",
            Name = "Intramuros Walking Tour",
            Category = PlaceCategory.Tourist,
            Lat = 14.5896, Lng = 120.9748,
            Address = "Intramuros, Manila",
            ComfortScore = 9.2,
            Breakdown = new(9.0, 9.2, 9.0, 9.6),
            Tags = new() { "Historic", "Family-friendly", "Photo Spot" },
            CoverEmoji = "🏛️",
            OpenHours = "Open · 8AM – 6PM",
            DistanceMeters = 8200,
            ReviewCount = 1820,
        },
        new Place
        {
            Id = "p9",
            Name = "Sip & Gogh Maginhawa",
            Category = PlaceCategory.HiddenGem,
            Lat = 14.6489, Lng = 121.0639,
            Address = "Maginhawa St., QC",
            ComfortScore = 9.5,
            Breakdown = new(9.4, 9.0, 9.2, 9.8),
            Tags = new() { "Hidden Gem", "Wi-Fi", "Pet-friendly", "Art Vibe" },
            CoverEmoji = "☕",
            OpenHours = "Open · 9AM – 11PM",
            DistanceMeters = 760,
            ReviewCount = 412,
        },
        new Place
        {
            Id = "p10",
            Name = "Robinson's Magnolia CR",
            Category = PlaceCategory.Cr,
            Lat = 14.6175, Lng = 121.0381,
            Address = "New Manila, QC",
            ComfortScore = 8.6,
            Breakdown = new(8.8, 8.8, 8.4, 8.4),
            Tags = new() { "Free", "Family Room", "Diaper Station" },
            CoverEmoji = "🚻",
            OpenHours = "Open · 10AM – 10PM",
            DistanceMeters = 1500,
            ReviewCount = 92,
        },
        new Place
        {
            Id = "p11",
            Name = "Tim Hortons BGC",
            Category = PlaceCategory.Coffee,
            Lat = 14.5530, Lng = 121.0480,
            Address = "7th Ave, BGC, Taguig",
            ComfortScore = 9.0,
            Breakdown = new(9.2, 9.0, 9.4, 8.4),
            Tags = new() { "Wi-Fi", "Outlets", "Pet-friendly" },
            CoverEmoji = "☕",
            OpenHours = "Open · 6AM – 11PM",
            DistanceMeters = 2800,
            ReviewCount = 218,
        },
        new Place
        {
            Id = "p12",
            Name = "Toby's Estate Salcedo",
            Category = PlaceCategory.Coffee,
            Lat = 14.5612, Lng = 121.0223,
            Address = "Salcedo Village, Makati",
            ComfortScore = 9.3,
            Breakdown = new(9.4, 9.2, 9.0, 8.8),
            Tags = new() { "Specialty", "Quiet", "Wi-Fi" },
            CoverEmoji = "☕",
            OpenHours = "Open · 7AM – 10PM",
            DistanceMeters = 2100,
            ReviewCount = 396,
        },
        new Place
        {
            Id = "p13",
            Name = "Antonio's Tagaytay",
            Category = PlaceCategory.DateSpot,
            Lat = 14.1153, Lng = 120.9621,
            Address = "Tagaytay-Calamba Rd., Cavite",
            ComfortScore = 9.6,
            Breakdown = new(9.7, 9.5, 8.9, 9.0),
            Tags = new() { "Romantic", "Garden", "Fine Dining" },
            CoverEmoji = "🌹",
            OpenHours = "Open · 11AM – 10PM",
            DistanceMeters = 58000,
            ReviewCount = 1240,
        },
        new Place
        {
            Id = "p14",
            Name = "Mind Museum Sunset",
            Category = PlaceCategory.DateSpot,
            Lat = 14.5478, Lng = 121.0510,
            Address = "JY Campos Park, BGC",
            ComfortScore = 9.1,
            Breakdown = new(9.0, 9.4, 9.2, 8.6),
            Tags = new() { "Couples", "Photo Spot", "Quiet" },
            CoverEmoji = "💕",
            OpenHours = "Open · 9AM – 6PM",
            DistanceMeters = 3200,
            ReviewCount = 178,
        },
        new Place
        {
            Id = "p15",
            Name = "Manila Ocean Park Sunset Walk",
            Category = PlaceCategory.DateSpot,
            Lat = 14.5781, Lng = 120.9748,
            Address = "Behind Quirino Grandstand, Manila",
            ComfortScore = 8.8,
            Breakdown = new(8.6, 9.0, 9.0, 8.8),
            Tags = new() { "Sunset", "Bayside", "Family-friendly" },
            CoverEmoji = "🌅",
            OpenHours = "Open · 10AM – 8PM",
            DistanceMeters = 9100,
            ReviewCount = 542,
        },
    };

    private static List<Trip> GetTrips() => new()
    {
        new Trip
        {
            Id = "t1",
            Title = "Weekend in Tagaytay",
            CoverEmoji = "🌋",
            OriginLat = 14.5995, OriginLng = 120.9842,
            DestLat = 14.1153, DestLng = 120.9621,
            OriginLabel = "Manila",
            DestinationLabel = "Tagaytay",
            StartAt = DateTime.UtcNow.AddDays(3),
            EndAt = DateTime.UtcNow.AddDays(5),
            Status = TripStatus.Upcoming,
            Mode = TravelMode.Drive,
            EstimatedCostPhp = 1800,
            Stops = new()
            {
                new TripStop("p3", "Shell Select — EDSA", "20 min", 8.9, "⛽"),
                new TripStop("p9", "Bulalo stop at Mahogany Market", "1h 20m", 8.6, "🍲"),
            },
        },
        new Trip
        {
            Id = "t2",
            Title = "Daily commute — Cubao to Makati",
            CoverEmoji = "🚇",
            OriginLat = 14.6228, OriginLng = 121.0535,
            DestLat = 14.5547, DestLng = 121.0244,
            OriginLabel = "Cubao",
            DestinationLabel = "Ayala",
            StartAt = DateTime.UtcNow.AddHours(-1),
            Status = TripStatus.Ongoing,
            Mode = TravelMode.Commute,
            EstimatedCostPhp = 35,
            Progress = 0.42,
            Stops = new()
            {
                new TripStop("p7", "BPI ATM — Glorietta", "18 min", 8.4, "🏧"),
            },
        },
        new Trip
        {
            Id = "t3",
            Title = "Banaue Rice Terraces",
            CoverEmoji = "🌾",
            OriginLat = 14.5995, OriginLng = 120.9842,
            DestLat = 16.9089, DestLng = 121.0584,
            OriginLabel = "Manila",
            DestinationLabel = "Banaue",
            StartAt = DateTime.UtcNow.AddDays(-30),
            EndAt = DateTime.UtcNow.AddDays(-27),
            Status = TripStatus.Past,
            Mode = TravelMode.Drive,
            EstimatedCostPhp = 6200,
            Stops = new(),
        },
    };

    private static List<Review> GetReviews() => new()
    {
        new Review
        {
            Id = "r1",
            PlaceId = "p1",
            PlaceName = "SM North EDSA — 3F Restroom",
            UserName = "Maria S.",
            UserAvatarEmoji = "👩🏻",
            Rating = 4.8,
            ComfortScore = 9.4,
            Body = "Sobrang linis ngayong umaga! May tissue at bidet. Verified ko nasa 3rd floor near foodcourt.",
            CreatedAt = DateTime.UtcNow.AddHours(-2),
            Likes = 42,
            Comments = 8,
        },
        new Review
        {
            Id = "r2",
            PlaceId = "p9",
            PlaceName = "Sip & Gogh Maginhawa",
            UserName = "Carlo R.",
            UserAvatarEmoji = "👨🏽",
            Rating = 4.9,
            ComfortScore = 9.5,
            Body = "Hidden gem talaga. Mabilis ang Wi-Fi, may outlets sa bawat table, at pet-friendly. Latte art on point.",
            CreatedAt = DateTime.UtcNow.AddHours(-7),
            Likes = 128,
            Comments = 22,
        },
        new Review
        {
            Id = "r3",
            PlaceId = "p2",
            PlaceName = "Mang Larry's Isawan",
            UserName = "Anna L.",
            UserAvatarEmoji = "👩🏽",
            Rating = 4.6,
            ComfortScore = 8.7,
            Body = "Sulit pa rin after all these years! ₱20 isaw, may sukang special. Pumila kami ng 10 mins lang.",
            CreatedAt = DateTime.UtcNow.AddDays(-1),
            Likes = 76,
            Comments = 11,
        },
        new Review
        {
            Id = "r4",
            PlaceId = "p4",
            PlaceName = "Ayala Triangle Parking",
            UserName = "Liam D.",
            UserAvatarEmoji = "🧑🏻",
            Rating = 4.7,
            ComfortScore = 9.1,
            Body = "Safe and well-lit at night. CCTV everywhere. Pricey pero worth it kung may importanteng meeting.",
            CreatedAt = DateTime.UtcNow.AddDays(-2),
            Likes = 34,
            Comments = 4,
        },
    };
}
