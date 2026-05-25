using LakbayPH.Api.Services;
using Microsoft.AspNetCore.Mvc;

namespace LakbayPH.Api.Controllers;

[ApiController]
[Route("api/ai")]
public class AiController : ControllerBase
{
    private readonly IAiService _ai;
    public AiController(IAiService ai) => _ai = ai;

    [HttpPost("chat")]
    public async Task<ActionResult<AiChatResponse>> Chat(
        [FromBody] AiChatRequest request,
        CancellationToken ct) =>
        Ok(await _ai.ChatAsync(request, ct));
}
