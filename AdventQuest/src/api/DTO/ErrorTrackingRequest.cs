using System.Text.Json;

namespace AdventApi.DTO
{
    public class ErrorTrackingRequest
    {
        public string Type { get; set; } = string.Empty;
        public string Message { get; set; } = string.Empty;
        public JsonElement Details { get; set; }
    }
}
