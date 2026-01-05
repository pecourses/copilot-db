-- DML for events_platform schema (sample data)
-- USERS
INSERT INTO
  users (name, email, role)
VALUES
  ('Alice Smith', 'alice@example.com', 'admin'),
  ('Bob Ivanov', 'bob@example.com', 'user'),
  ('Carol Petrenko', 'carol@example.com', 'user'),
  ('Dmytro Kovalenko', 'dmytro@example.com', 'user');

-- CATEGORIES
INSERT INTO
  categories (name)
VALUES
  ('Web'),
  ('AI'),
  ('Design');

-- TAGS
INSERT INTO
  tags (name)
VALUES
  ('beginner'),
  ('frontend'),
  ('backend'),
  ('ml'),
  ('design');

-- EVENTS
INSERT INTO
  events (
    title,
    description,
    start_at,
    location,
    capacity,
    category_id
  )
VALUES
  (
    'Intro to Web Development-2',
    'Basics of HTML, CSS and JS',
    '2026-01-16 18:00:00',
    'Kyiv',
    100,
    1
  ),
  (
    'Deep Learning 101',
    'Introductory course on neural networks',
    '2026-02-10 10:00:00',
    'Lviv',
    50,
    2
  ),
  (
    'UI/UX Workshop',
    'Hands-on workshop on user interfaces',
    '2026-01-20 14:00:00',
    'Online',
    30,
    3
  ),
  (
    'Frontend Frameworks',
    'Compare React, Vue and Svelte',
    '2026-03-05 09:30:00',
    'Odesa',
    80,
    1
  );

-- EVENT_TAGS (event_id, tag_id)
-- assuming serial ids assigned in insertion order (events 1..4, tags 1..5)
INSERT INTO
  event_tags (event_id, tag_id)
VALUES
  (1, 1), -- Intro to Web: beginner
  (1, 2), -- Intro to Web: frontend
  (2, 1), -- Deep Learning: beginner
  (2, 4), -- Deep Learning: ml
  (3, 1), -- UI/UX: beginner
  (3, 5), -- UI/UX: design
  (4, 2), -- Frontend Frameworks: frontend
  (4, 3);

-- Frontend Frameworks: backend (comparison disucssion)
-- REGISTRATIONS
INSERT INTO
  registrations (user_id, event_id, status)
VALUES
  (2, 1, 'registered'), -- Bob -> Intro to Web
  (3, 1, 'registered'), -- Carol -> Intro to Web
  (3, 3, 'registered'), -- Carol -> UI/UX Workshop
  (4, 2, 'cancelled'), -- Dmytro -> Deep Learning (cancelled)
  (4, 4, 'registered');

-- Dmytro -> Frontend Frameworks
-- End of sample data