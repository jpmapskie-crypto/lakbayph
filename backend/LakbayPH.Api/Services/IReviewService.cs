using LakbayPH.Api.Data;
using LakbayPH.Api.Models;
using Microsoft.EntityFrameworkCore;

namespace LakbayPH.Api.Services;

public interface IReviewService
{
    Task<IReadOnlyList<Review>> GetAllAsync();
    Task<IReadOnlyList<Review>> GetForPlaceAsync(string placeId);
    Task<Review> CreateAsync(Review review);
}

public class ReviewService : IReviewService
{
    private readonly AppDbContext _context;

    public ReviewService(AppDbContext context)
    {
        _context = context;
    }

    public async Task<IReadOnlyList<Review>> GetAllAsync() =>
        await _context.Reviews.OrderByDescending(r => r.CreatedAt).ToListAsync();

    public async Task<IReadOnlyList<Review>> GetForPlaceAsync(string placeId) =>
        await _context.Reviews
            .Where(r => r.PlaceId == placeId)
            .OrderByDescending(r => r.CreatedAt)
            .ToListAsync();

    public async Task<Review> CreateAsync(Review review)
    {
        review.Id = Guid.NewGuid().ToString("N")[..8];
        review.CreatedAt = DateTime.UtcNow;
        _context.Reviews.Add(review);
        await _context.SaveChangesAsync();
        return review;
    }
}
