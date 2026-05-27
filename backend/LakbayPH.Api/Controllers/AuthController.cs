using LakbayPH.Api.Models;
using LakbayPH.Api.Services;
using Microsoft.AspNetCore.Mvc;

namespace LakbayPH.Api.Controllers;

[ApiController]
[Route("api/auth")]
public class AuthController : ControllerBase
{
    private readonly IAuthService _auth;
    public AuthController(IAuthService auth) => _auth = auth;

    public record RegisterRequest(string Email, string Password, string? Name);
    public record LoginRequest(string Email, string Password);
    public record AuthResponse(string Id, string Email, string Name, string AvatarEmoji);

    private static AuthResponse ToResponse(User u) =>
        new(u.Id, u.Email, u.Name, u.AvatarEmoji);

    [HttpPost("register")]
    public async Task<ActionResult<AuthResponse>> Register([FromBody] RegisterRequest req)
    {
        if (string.IsNullOrWhiteSpace(req.Email) || string.IsNullOrWhiteSpace(req.Password))
            return BadRequest(new { message = "Email and password are required." });
        var user = await _auth.RegisterAsync(req.Email, req.Password, req.Name ?? string.Empty);
        if (user is null) return Conflict(new { message = "Email already registered." });
        return Ok(ToResponse(user));
    }

    [HttpPost("login")]
    public async Task<ActionResult<AuthResponse>> Login([FromBody] LoginRequest req)
    {
        var user = await _auth.LoginAsync(req.Email, req.Password);
        if (user is null) return Unauthorized(new { message = "Invalid email or password." });
        return Ok(ToResponse(user));
    }

    [HttpGet("me/{id}")]
    public async Task<ActionResult<AuthResponse>> Me(string id)
    {
        var user = await _auth.GetByIdAsync(id);
        return user is null ? NotFound() : Ok(ToResponse(user));
    }
}
