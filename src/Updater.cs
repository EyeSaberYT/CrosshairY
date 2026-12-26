using System.Net.Http;
using System.Text.Json;
using System.Threading.Tasks;

namespace CrosshairY;

internal static class Updater
{
    private const string Owner = "EyeSaberYT";
    private const string Repo  = "CrosshairY";

    public sealed record Release(string Tag, string HtmlUrl);

    private static HttpClient CreateClient()
    {
        var http = new HttpClient();
        http.DefaultRequestHeaders.UserAgent.ParseAdd("CrosshairY-Updater");
        return http;
    }

    public static async Task<Release?> GetLatestAsync()
    {
        try
        {
            using var http = CreateClient();
            http.Timeout = TimeSpan.FromSeconds(10);

            var json = await http.GetStringAsync($"https://api.github.com/repos/{Owner}/{Repo}/releases/latest");
            using var doc = JsonDocument.Parse(json);
            var root = doc.RootElement;

            if (!root.TryGetProperty("tag_name", out var tagEl)) return null;
            var tag  = tagEl.GetString() ?? "";
            var html = root.TryGetProperty("html_url", out var h) ? h.GetString() ?? "" : "";

            return new Release(tag, html);
        }
        catch
        {
            return null;
        }
    }

    public static bool IsNewer(string current, string tag)
    {
        var t = tag.TrimStart('v', 'V');
        return Version.TryParse(current, out var cv)
            && Version.TryParse(t, out var tv)
            && tv > cv;
    }
}
