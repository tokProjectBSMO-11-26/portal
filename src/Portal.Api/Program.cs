using Portal.Api;

var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();
var version = Environment.GetEnvironmentVariable("APP_VERSION") ?? "local";

app.MapGet("/", () => Results.Text($"Северный ток. Клиентский портал {version}"));
app.MapGet("/health", () => Results.Ok(new { status = "ok" }));
app.MapGet("/version", () => Results.Ok(new { version }));
app.MapPost("/api/readings/check", (ReadingRequest r) =>
    ReadingRules.IsValid(r) ? Results.Ok(new { accepted = true }) : Results.BadRequest(new { accepted = false }));

app.Run();

public partial class Program { }
