"""ТС-09: синтетические клиенты и показания. Фиксированное зерно — одинаковый результат при каждом запуске."""
import csv, random, sys

random.seed(20270101)
n = int(sys.argv[1]) if len(sys.argv) > 1 else 1000
with open("synthetic_readings.csv", "w", newline="", encoding="utf-8") as f:
    out = csv.writer(f)
    out.writerow(["account", "meter", "period", "day", "night"])
    for i in range(n):
        acc = f"77{i:08d}"
        base = random.randint(1000, 50000)
        for m in range(1, 7):
            day = base + m * random.randint(80, 300)
            night = (base // 3 + m * random.randint(30, 120)) if i % 3 == 0 else ""
            out.writerow([acc, f"M{i:06d}", f"2027-{m:02d}", day, night])
print("готово:", n, "лицевых счетов")
