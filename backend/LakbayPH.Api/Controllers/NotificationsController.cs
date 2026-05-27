using LakbayPH.Api.Models;
using LakbayPH.Api.Services;
using Microsoft.AspNetCore.Mvc;

namespace LakbayPH.Api.Controllers;

[ApiController]
[Route("api/notifications")]
public class NotificationsController : ControllerBase
{
    private readonly INotificationService _service;
    public NotificationsController(INotificationService service) => _service = service;

    [HttpGet]
    public async Task<ActionResult<IReadOnlyList<Notification>>> List([FromQuery] string? userId) =>
        Ok(await _service.GetAllAsync(userId));

    [HttpPost]
    public async Task<ActionResult<Notification>> Create([FromBody] Notification notification) =>
        Ok(await _service.CreateAsync(notification));

    [HttpPost("{id}/read")]
    public async Task<IActionResult> MarkRead(string id) =>
        await _service.MarkReadAsync(id) ? NoContent() : NotFound();

    [HttpPost("read-all")]
    public async Task<ActionResult<object>> MarkAllRead([FromQuery] string? userId)
    {
        var count = await _service.MarkAllReadAsync(userId);
        return Ok(new { count });
    }
}
