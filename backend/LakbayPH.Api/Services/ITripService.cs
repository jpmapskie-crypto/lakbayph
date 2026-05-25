using LakbayPH.Api.Data;
using LakbayPH.Api.Models;
using Microsoft.EntityFrameworkCore;

namespace LakbayPH.Api.Services;

public interface ITripService
{
    Task<IReadOnlyList<Trip>> GetAllAsync();
    Task<Trip?> GetByIdAsync(string id);
    Task<Trip> CreateAsync(Trip t);
    Task<Trip> UpdateAsync(Trip t);
    Task<Trip> PlanSmartAsync(Trip t);
}

public class TripService : ITripService
{
    private readonly AppDbContext _context;

    public TripService(AppDbContext context)
    {
        _context = context;
    }

    public async Task<IReadOnlyList<Trip>> GetAllAsync() =>
        await _context.Trips.ToListAsync();

    public async Task<Trip?> GetByIdAsync(string id) =>
        await _context.Trips.FindAsync(id);

    public async Task<Trip> CreateAsync(Trip t)
    {
        t.Id = Guid.NewGuid().ToString("N")[..8];
        _context.Trips.Add(t);
        await _context.SaveChangesAsync();
        return t;
    }

    public async Task<Trip> UpdateAsync(Trip t)
    {
        _context.Trips.Update(t);
        await _context.SaveChangesAsync();
        return t;
    }

    public Task<Trip> PlanSmartAsync(Trip t)
    {
        // Stub: in production, run AI + place search to inject smart stops.
        t.Stops.Add(new TripStop("p1", "Clean CR — SM North", "20 min", 9.4, "🚻"));
        return Task.FromResult(t);
    }
}
