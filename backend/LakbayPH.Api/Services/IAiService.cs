namespace LakbayPH.Api.Services;

public record AiChatRequest(string Message, double? Lat, double? Lng);
public record AiChatResponse(string Reply, List<string> PlaceRefs);

public interface IAiService
{
    Task<AiChatResponse> ChatAsync(AiChatRequest request, CancellationToken ct);
}

/// <summary>
/// Stub AI service. In production, swap this with an OpenAI / Gemini
/// implementation that streams tokens via SSE.
/// </summary>
public class AiService : IAiService
{
    public Task<AiChatResponse> ChatAsync(AiChatRequest r, CancellationToken ct)
    {
        var msg = r.Message.ToLowerInvariant();
        string reply;
        var refs = new List<string>();

        if (msg.Contains("cr") || msg.Contains("restroom"))
        {
            reply = "Heto ang dalawang malinis na CRs malapit sayo (Comfort Score 9.0+).";
            refs.AddRange(new[] { "p1", "p10" });
        }
        else if (msg.Contains("tagaytay"))
        {
            reply = "Plano: Leave 6:30 AM, gas + CR sa Shell EDSA, bulalo sa Mahogany Market, sunset sa Picnic Grove.";
            refs.AddRange(new[] { "p3", "p9" });
        }
        else
        {
            reply = "Sige! Hanapin ko ang pinakamasayang options para sayo based sa Comfort Score at distansya.";
        }

        return Task.FromResult(new AiChatResponse(reply, refs));
    }
}
