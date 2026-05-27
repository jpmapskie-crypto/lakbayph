using System.Security.Cryptography;
using System.Text;
using LakbayPH.Api.Data;
using LakbayPH.Api.Models;
using Microsoft.EntityFrameworkCore;

namespace LakbayPH.Api.Services;

public interface IAuthService
{
    Task<User?> RegisterAsync(string email, string password, string name);
    Task<User?> LoginAsync(string email, string password);
    Task<User?> GetByIdAsync(string id);
    Task<User?> GetByEmailAsync(string email);
    string HashPassword(string password);
    bool VerifyPassword(string password, string hash);
}

public class AuthService : IAuthService
{
    private readonly AppDbContext _db;
    public AuthService(AppDbContext db) => _db = db;

    public async Task<User?> RegisterAsync(string email, string password, string name)
    {
        email = email.Trim().ToLowerInvariant();
        if (await _db.Users.AnyAsync(u => u.Email == email)) return null;
        var user = new User
        {
            Email = email,
            Name = string.IsNullOrWhiteSpace(name) ? email.Split('@')[0] : name,
            PasswordHash = HashPassword(password),
        };
        _db.Users.Add(user);
        await _db.SaveChangesAsync();
        return user;
    }

    public async Task<User?> LoginAsync(string email, string password)
    {
        email = email.Trim().ToLowerInvariant();
        var user = await _db.Users.FirstOrDefaultAsync(u => u.Email == email);
        if (user is null) return null;
        return VerifyPassword(password, user.PasswordHash) ? user : null;
    }

    public Task<User?> GetByIdAsync(string id) =>
        _db.Users.FirstOrDefaultAsync(u => u.Id == id);

    public Task<User?> GetByEmailAsync(string email) =>
        _db.Users.FirstOrDefaultAsync(u => u.Email == email.ToLowerInvariant());

    public string HashPassword(string password)
    {
        using var sha = SHA256.Create();
        var bytes = sha.ComputeHash(Encoding.UTF8.GetBytes("lakbayph_salt::" + password));
        return Convert.ToBase64String(bytes);
    }

    public bool VerifyPassword(string password, string hash) =>
        HashPassword(password) == hash;
}
