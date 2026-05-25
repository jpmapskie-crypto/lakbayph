using LakbayPH.Api.Models;
using LakbayPH.Api.Services;
using Microsoft.AspNetCore.Mvc;

namespace LakbayPH.Api.Controllers;

[ApiController]
[Route("api/trips")]
public class TripsController : ControllerBase
{
    private readonly ITripService _service;
    public TripsController(ITripService service) => _service = service;

    [HttpGet]
    public async Task<ActionResult<IReadOnlyList<Trip>>> List() =>
        Ok(await _service.GetAllAsync());

    [HttpPost]
    public async Task<ActionResult<Trip>> Create([FromBody] Trip trip) =>
        CreatedAtAction(nameof(List), await _service.CreateAsync(trip));

    [HttpPost("plan")]
    public async Task<ActionResult<Trip>> PlanSmart([FromBody] Trip trip) =>
        Ok(await _service.PlanSmartAsync(trip));
}
