using LakbayPH.Api.Data;
using LakbayPH.Api.Models;
using Microsoft.EntityFrameworkCore;

namespace LakbayPH.Api.Services;

public interface IAuthService
{
    /// Returns the existing user matching the username, or creates one with
    /// the default trip-plan credit allowance.
    Task<User> SignInOrSignUpAsync(string username);
    Task<User?> GetByIdAsync(string id);
    Task<User?> GetByUsernameAsync(string username);

    /// Atomically decrements TripPlanCredits if any remain. Returns the
    /// updated user, or null when the user has no credits left.
    Task<User?> ConsumeTripPlanCreditAsync(string id);
}

public class AuthService : IAuthService
{
    private readonly AppDbContext _db;
    public AuthService(AppDbContext db) => _db = db;

    public async Task<User> SignInOrSignUpAsync(string username)
    {
        var normalized = NormalizeUsername(username);
        var user = await _db.Users.FirstOrDefaultAsync(u => u.Username == normalized);
        if (user != null) return user;
        user = new User
        {
            Username = normalized,
            TripPlanCredits = User.DefaultTripPlanCredits,
        };
        _db.Users.Add(user);
        await _db.SaveChangesAsync();
        return user;
    }

    public Task<User?> GetByIdAsync(string id) =>
        _db.Users.FirstOrDefaultAsync(u => u.Id == id);

    public Task<User?> GetByUsernameAsync(string username) =>
        _db.Users.FirstOrDefaultAsync(u => u.Username == NormalizeUsername(username));

    public async Task<User?> ConsumeTripPlanCreditAsync(string id)
    {
        var user = await _db.Users.FirstOrDefaultAsync(u => u.Id == id);
        if (user is null) return null;
        if (user.TripPlanCredits <= 0) return null;
        user.TripPlanCredits -= 1;
        await _db.SaveChangesAsync();
        return user;
    }

    private static string NormalizeUsername(string input) =>
        (input ?? string.Empty).Trim();
}
