using LakbayPH.Api.Data;
using LakbayPH.Api.Models;
using Microsoft.EntityFrameworkCore;

namespace LakbayPH.Api.Services;

public interface INotificationService
{
    Task<IReadOnlyList<Notification>> GetAllAsync(string? userId = null);
    Task<Notification> CreateAsync(Notification notification);
    Task<bool> MarkReadAsync(string id);
    Task<int> MarkAllReadAsync(string? userId = null);
}

public class NotificationService : INotificationService
{
    private readonly AppDbContext _db;
    public NotificationService(AppDbContext db) => _db = db;

    public async Task<IReadOnlyList<Notification>> GetAllAsync(string? userId = null)
    {
        var query = _db.Notifications.AsQueryable();
        if (!string.IsNullOrEmpty(userId))
        {
            query = query.Where(n => n.UserId == userId || n.UserId == null);
        }
        return await query.OrderByDescending(n => n.CreatedAt).ToListAsync();
    }

    public async Task<Notification> CreateAsync(Notification notification)
    {
        if (string.IsNullOrEmpty(notification.Id))
            notification.Id = Guid.NewGuid().ToString("N")[..8];
        notification.CreatedAt = DateTime.UtcNow;
        _db.Notifications.Add(notification);
        await _db.SaveChangesAsync();
        return notification;
    }

    public async Task<bool> MarkReadAsync(string id)
    {
        var n = await _db.Notifications.FirstOrDefaultAsync(x => x.Id == id);
        if (n is null) return false;
        n.Unread = false;
        await _db.SaveChangesAsync();
        return true;
    }

    public async Task<int> MarkAllReadAsync(string? userId = null)
    {
        var query = _db.Notifications.Where(n => n.Unread);
        if (!string.IsNullOrEmpty(userId))
            query = query.Where(n => n.UserId == userId || n.UserId == null);
        var items = await query.ToListAsync();
        foreach (var n in items) n.Unread = false;
        await _db.SaveChangesAsync();
        return items.Count;
    }
}
