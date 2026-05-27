using LakbayPH.Api.Models;
using Microsoft.EntityFrameworkCore;

namespace LakbayPH.Api.Data;

public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options)
    {
    }

    public DbSet<Place> Places { get; set; }
    public DbSet<Trip> Trips { get; set; }
    public DbSet<Review> Reviews { get; set; }
    public DbSet<User> Users { get; set; }
    public DbSet<Notification> Notifications { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        base.OnModelCreating(modelBuilder);

        // Configure Place entity
        modelBuilder.Entity<Place>(entity =>
        {
            entity.HasKey(e => e.Id);
            entity.Property(e => e.Name).IsRequired().HasMaxLength(200);
            entity.Property(e => e.Address).HasMaxLength(500);
            entity.Property(e => e.Category).IsRequired();
            entity.Property(e => e.ComfortScore).HasPrecision(3, 2);
            entity.Property(e => e.Lat).HasPrecision(10, 8);
            entity.Property(e => e.Lng).HasPrecision(11, 8);
            entity.Property(e => e.Tags).HasColumnType("nvarchar(max)");
            entity.Property(e => e.ImageUrls).HasColumnType("nvarchar(max)");
            entity.Property(e => e.CoverEmoji).HasMaxLength(10);
            entity.Property(e => e.CoverImageUrl).HasMaxLength(1000);
            entity.OwnsOne(e => e.Breakdown);
        });

        // Configure Trip entity
        modelBuilder.Entity<Trip>(entity =>
        {
            entity.HasKey(e => e.Id);
            entity.Property(e => e.Title).IsRequired().HasMaxLength(200);
            entity.Property(e => e.StartAt).IsRequired();
            entity.Property(e => e.EndAt);
            entity.Property(e => e.Mode).IsRequired();
            entity.OwnsMany(e => e.Stops);
        });

        // Configure Review entity
        modelBuilder.Entity<Review>(entity =>
        {
            entity.HasKey(e => e.Id);
            entity.Property(e => e.UserName).HasMaxLength(100);
            entity.Property(e => e.PlaceId).IsRequired();
            entity.Property(e => e.Rating).IsRequired();
            entity.Property(e => e.Body).HasMaxLength(1000);
        });

        // Configure User entity
        modelBuilder.Entity<User>(entity =>
        {
            entity.HasKey(e => e.Id);
            entity.Property(e => e.Email).IsRequired().HasMaxLength(200);
            entity.HasIndex(e => e.Email).IsUnique();
            entity.Property(e => e.Name).HasMaxLength(100);
            entity.Property(e => e.PasswordHash).IsRequired().HasMaxLength(500);
            entity.Property(e => e.AvatarEmoji).HasMaxLength(10);
        });

        // Configure Notification entity
        modelBuilder.Entity<Notification>(entity =>
        {
            entity.HasKey(e => e.Id);
            entity.Property(e => e.Title).IsRequired().HasMaxLength(200);
            entity.Property(e => e.Body).HasMaxLength(1000);
            entity.Property(e => e.Kind).IsRequired().HasConversion<string>();
            entity.HasIndex(e => e.UserId);
            entity.HasIndex(e => e.CreatedAt);
        });
    }
}
