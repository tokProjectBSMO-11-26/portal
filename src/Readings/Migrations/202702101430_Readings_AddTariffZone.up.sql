-- История #25: двухтарифный счётчик
-- КД-06, история «Передача показаний двухтарифного счётчика». Шаг 1 «расширение».
ALTER TABLE readings.reading ADD COLUMN IF NOT EXISTS value_day numeric(12,2);
ALTER TABLE readings.reading ADD COLUMN IF NOT EXISTS value_night numeric(12,2);
UPDATE readings.reading SET value_day = value WHERE value_day IS NULL;
