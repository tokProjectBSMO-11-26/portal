using System.Net;
using System.Net.Http.Json;
using Microsoft.AspNetCore.Mvc.Testing;
using Xunit;

namespace Portal.Integration;

// ТС-06: модуль целиком через HTTP. С первой реальной БД сюда добавляется PostgreSQL в контейнере.
public class ApiTests : IClassFixture<WebApplicationFactory<Program>>
{
    private readonly HttpClient _client;
    public ApiTests(WebApplicationFactory<Program> f) => _client = f.CreateClient();

    [Fact]
    public async Task Health_returns_ok() =>
        Assert.Equal(HttpStatusCode.OK, (await _client.GetAsync("/health")).StatusCode);

    [Fact]
    [Trait("Story", "142")]
    public async Task Two_tariff_reading_is_accepted()
    {
        var r = await _client.PostAsJsonAsync("/api/readings/check",
            new { previousDay = 100, day = 150, previousNight = 50, night = 70 });
        Assert.Equal(HttpStatusCode.OK, r.StatusCode);
    }
}
