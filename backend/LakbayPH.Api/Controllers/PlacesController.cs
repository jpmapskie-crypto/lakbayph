using LakbayPH.Api.Models;
using LakbayPH.Api.Services;
using Microsoft.AspNetCore.Mvc;

namespace LakbayPH.Api.Controllers;

[ApiController]
[Route("api/places")]
public class PlacesController : ControllerBase
{
    private readonly IPlaceService _service;
    private readonly IReviewService _reviewService;
    public PlacesController(IPlaceService service, IReviewService reviewService)
    {
        _service = service;
        _reviewService = reviewService;
    }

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

    [HttpGet("{id}/reviews")]
    public async Task<ActionResult<IReadOnlyList<Review>>> ListReviews(string id) =>
        Ok(await _reviewService.GetForPlaceAsync(id));

    [HttpPost("{id}/reviews")]
    public async Task<ActionResult<Review>> AddReview(string id, [FromBody] Review review)
    {
        review.PlaceId = id;
        var created = await _reviewService.CreateAsync(review);
        return Created($"/api/places/{id}/reviews/{created.Id}", created);
    }
}
