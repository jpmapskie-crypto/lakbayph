using Microsoft.AspNetCore.Mvc;

namespace LakbayPH.Api.Controllers;

public record FloodAlert(string Region, string Severity, string Message, DateTime ReportedAt);

[ApiController]
[Route("api/alerts")]
public class AlertsController : ControllerBase
{
    [HttpGet("flood")]
    public ActionResult<IEnumerable<FloodAlert>> Flood([FromQuery] string region = "metro-manila")
    {
        // Stub: in production wire to PAGASA / city data sources.
        return Ok(new[]
        {
            new FloodAlert("España Blvd, Manila", "Moderate",
                "Knee-deep flooding reported. Avoid if low-clearance vehicle.",
                DateTime.UtcNow.AddMinutes(-25)),
            new FloodAlert("EDSA Shaw", "Light",
                "Slow traffic from light flooding.",
                DateTime.UtcNow.AddHours(-1)),
        });
    }
}
