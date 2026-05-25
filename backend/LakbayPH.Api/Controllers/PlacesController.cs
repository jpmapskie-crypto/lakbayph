using LakbayPH.Api.Models;
using LakbayPH.Api.Services;
using Microsoft.AspNetCore.Mvc;

namespace LakbayPH.Api.Controllers;

[ApiController]
[Route("api/places")]
public class PlacesController : ControllerBase
{
    private readonly IPlaceService _service;
    public PlacesController(IPlaceService service) => _service = service;

    [HttpGet("nearby")]
    public async Task<ActionResult<IReadOnlyList<Place>>> Nearby(
        [FromQuery] double lat,
        [FromQuery] double lng,
        [FromQuery] PlaceCategory? category,
        [FromQuery] int radius = 1500) =>
        Ok(await _service.GetNearbyAsync(lat, lng, category, radius));

    [HttpGet("{id}")]
    public async Task<ActionResult<Place>> GetById(string id)
    {
        var p = await _service.GetByIdAsync(id);
        return p is null ? NotFound() : Ok(p);
    }

    [HttpPost("{id}/reviews")]
    public ActionResult<Review> AddReview(string id, [FromBody] Review review)
    {
        review.Id = Guid.NewGuid().ToString("N")[..8];
        review.PlaceId = id;
        review.CreatedAt = DateTime.UtcNow;
        return Created($"/api/places/{id}/reviews/{review.Id}", review);
    }
}
