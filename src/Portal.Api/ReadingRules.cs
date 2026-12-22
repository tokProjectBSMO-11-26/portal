namespace Portal.Api;

/// <summary>Показание счётчика: однотарифное (Night = null) или двухтарифное.</summary>
public record ReadingRequest(decimal PreviousDay, decimal Day, decimal? PreviousNight = null, decimal? Night = null);

/// <summary>Проверка правдоподобия показаний (модуль Readings).</summary>
public static class ReadingRules
{
    public const decimal MaxMonthlyDelta = 10_000m;

    public static bool IsValid(ReadingRequest r)
    {
        if (!IsZoneValid(r.PreviousDay, r.Day)) return false;
        if (r.Night is null && r.PreviousNight is null) return true;
        if (r.Night is null || r.PreviousNight is null) return false;
        return IsZoneValid(r.PreviousNight.Value, r.Night.Value);
    }

    private static bool IsZoneValid(decimal previous, decimal current) =>
        current >= previous && current - previous <= MaxMonthlyDelta;
}
