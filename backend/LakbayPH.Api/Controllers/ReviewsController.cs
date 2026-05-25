using LakbayPH.Api.Models;
using LakbayPH.Api.Services;
using Microsoft.AspNetCore.Mvc;

namespace LakbayPH.Api.Controllers;

[ApiController]
[Route("api/reviews")]
public class ReviewsController : ControllerBase
{
    private readonly IReviewService _service;
    public ReviewsController(IReviewService service) => _service = service;

    [HttpGet]
    public async Task<ActionResult<IReadOnlyList<Review>>> List() =>
        Ok(await _service.GetAllAsync());

    [HttpGet("place/{placeId}")]
    public async Task<ActionResult<IReadOnlyList<Review>>> ForPlace(string placeId) =>
        Ok(await _service.GetForPlaceAsync(placeId));

    [HttpPost]
    public async Task<ActionResult<Review>> Create([FromBody] Review review) =>
        Ok(await _service.CreateAsync(review));
}
