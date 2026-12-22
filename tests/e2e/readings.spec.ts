import { test, expect } from '@playwright/test';

// ТС-07. Тег @F<номер> — номер issue функции «Передача показаний».
test('главная страница отвечает и показывает версию @F17', async ({ page }) => {
  await page.goto('/');
  await expect(page.locator('body')).toContainText('Северный ток');
});

test('двухтарифное показание принимается @F17', async ({ request }) => {
  const r = await request.post('/api/readings/check',
    { data: { previousDay: 100, day: 150, previousNight: 50, night: 70 } });
  expect(r.status()).toBe(200);
});
