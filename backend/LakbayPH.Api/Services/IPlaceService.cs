using LakbayPH.Api.Data;
using LakbayPH.Api.Models;
using Microsoft.EntityFrameworkCore;

namespace LakbayPH.Api.Services;

public interface IPlaceService
{
    Task<IReadOnlyList<Place>> GetNearbyAsync(double lat, double lng,
        PlaceCategory? category = null, int radiusMeters = 1500);
    Task<Place?> GetByIdAsync(string id);
    Task<Place> CreateAsync(Place place);
}

public class PlaceService : IPlaceService
{
    private readonly AppDbContext _context;

    public PlaceService(AppDbContext context)
    {
        _context = context;
    }

    public async Task<IReadOnlyList<Place>> GetNearbyAsync(double lat, double lng,
        PlaceCategory? category = null, int radiusMeters = 1500)
    {
        var query = _context.Places.AsQueryable();
        if (category is { } c) query = query.Where(p => p.Category == c);
        return await query.ToListAsync();
    }

    public async Task<Place?> GetByIdAsync(string id) =>
        await _context.Places.FindAsync(id);

    public async Task<Place> CreateAsync(Place place)
    {
        _context.Places.Add(place);
        await _context.SaveChangesAsync();
        return place;
    }
}
