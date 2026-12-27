using System.Text.Json.Serialization;

namespace RepoDownloadNotifier.Models;

[JsonSourceGenerationOptions(WriteIndented = true)]
[JsonSerializable(typeof(WatcherConfigurationDocument))]
internal partial class WatcherJsonContext : JsonSerializerContext;
