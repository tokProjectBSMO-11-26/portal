using Portal.Api;
using Xunit;

namespace Portal.Unit.Readings;

// ТС-05. Номер истории замените на номер issue «Передача показаний двухтарифного счётчика».
[Trait("Story", "142")]
public class ReadingRulesTests
{
    [Fact]
    public void Single_tariff_growth_is_valid() =>
        Assert.True(ReadingRules.IsValid(new ReadingRequest(100, 250)));

    [Fact]
    public void Decrease_is_invalid() =>
        Assert.False(ReadingRules.IsValid(new ReadingRequest(250, 100)));

    [Fact]
    public void Too_big_delta_is_invalid() =>
        Assert.False(ReadingRules.IsValid(new ReadingRequest(0, 20_000)));

    [Fact]
    public void Two_tariff_valid() =>
        Assert.True(ReadingRules.IsValid(new ReadingRequest(100, 150, 50, 70)));

    [Fact]
    public void Two_tariff_night_missing_is_invalid() =>
        Assert.False(ReadingRules.IsValid(new ReadingRequest(100, 150, 50, null)));

    [Fact]
    public void Two_tariff_night_decrease_is_invalid() =>
        Assert.False(ReadingRules.IsValid(new ReadingRequest(100, 150, 70, 50)));
}
