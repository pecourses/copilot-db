--  Показати події категорії “Tech”
SELECT
  *
FROM
  events
WHERE
  category_id = (
    SELECT
      id
    FROM
      categories
    WHERE
      name = 'Tech'
  );

SELECT
  e.title,
  COUNT(r.id) AS registrations
FROM
  events e
  LEFT JOIN registrations r ON r.event_id = e.id
GROUP BY
  e.id
ORDER BY
  registrations;

SELECT
  e.title,
  COUNT(r.id) AS registrations
FROM
  events e
  JOIN registrations r ON r.event_id = e.id
GROUP BY
  e.id
ORDER BY
  registrations;

SELECT
  e.title,
  COUNT(r.id) AS registrations
FROM
  events e
  LEFT JOIN registrations r ON r.event_id = e.id
GROUP BY
  e.id
HAVING
  COUNT(r.id) > 0
ORDER BY
  registrations;

SELECT
  e.title,
  COUNT(r.id) AS registrations
FROM
  events e
  JOIN registrations r ON r.event_id = e.id
GROUP BY
  e.id
HAVING
  COUNT(r.id) > 1;

  -- Проектування
  -- Реалізація та підтримка бізнес-логіки
  -- Проектування при підтримці