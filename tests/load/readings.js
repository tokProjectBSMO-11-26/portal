// ТС-08: нагрузка пикового дня передачи показаний (учебная версия, короткий прогон).
import http from 'k6/http';
import { check } from 'k6';

export const options = {
  vus: 50,
  duration: '30s',
  thresholds: { http_req_duration: ['p(95)<2000'], http_req_failed: ['rate<0.01'] },
};

export default function () {
  const r = http.post(`${__ENV.BASE_URL}/api/readings/check`,
    JSON.stringify({ previousDay: 100, day: 150 }), { headers: { 'Content-Type': 'application/json' } });
  check(r, { 'status 200': (x) => x.status === 200 });
}
