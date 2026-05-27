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

    public record SignInRequest(string Username);
    public record AuthResponse(
        string Id,
        string Username,
        string AvatarEmoji,
        int TripPlanCredits);

    private static AuthResponse ToResponse(User u) =>
        new(u.Id, u.Username, u.AvatarEmoji, u.TripPlanCredits);

    /// Signs the user in, creating the account on first use. Username is
    /// the only credential — no password or email is collected.
    [HttpPost("sign-in")]
    public async Task<ActionResult<AuthResponse>> SignIn([FromBody] SignInRequest req)
    {
        if (string.IsNullOrWhiteSpace(req.Username))
            return BadRequest(new { message = "Username is required." });
        if (req.Username.Trim().Length < 2)
            return BadRequest(new { message = "Username must be at least 2 characters." });
        var user = await _auth.SignInOrSignUpAsync(req.Username);
        return Ok(ToResponse(user));
    }

    [HttpGet("me/{id}")]
    public async Task<ActionResult<AuthResponse>> Me(string id)
    {
        var user = await _auth.GetByIdAsync(id);
        return user is null ? NotFound() : Ok(ToResponse(user));
    }

    /// Decrement the user's trip-plan credit. Returns 402 (Payment Required)
    /// when no credits remain so the client can prompt accordingly.
    [HttpPost("{id}/consume-credit")]
    public async Task<ActionResult<AuthResponse>> ConsumeCredit(string id)
    {
        var user = await _auth.ConsumeTripPlanCreditAsync(id);
        if (user is null)
        {
            var existing = await _auth.GetByIdAsync(id);
            if (existing is null) return NotFound();
            return StatusCode(StatusCodes.Status402PaymentRequired,
                new { message = "No trip-planning credits remaining.", credits = 0 });
        }
        return Ok(ToResponse(user));
    }
}
