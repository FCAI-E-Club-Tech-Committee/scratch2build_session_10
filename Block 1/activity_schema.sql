PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS registrations;
DROP TABLE IF EXISTS activities;

-- TODO 1: Create the parent table `activities`
CREATE TABLE activities (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    title       TEXT NOT NULL,
    category    TEXT NOT NULL,
    max_seats   INTEGER DEFAULT 30,
    event_date  TEXT NOT NULL
);

-- TODO 2: Create the child table `registrations`
CREATE TABLE registrations (
    id             INTEGER PRIMARY KEY AUTOINCREMENT,
    student_name   TEXT NOT NULL,
    student_email  TEXT UNIQUE NOT NULL,
    activity_id    INTEGER NOT NULL,
    status         TEXT DEFAULT 'confirmed',
    FOREIGN KEY (activity_id) REFERENCES activities(id)
);

-- TODO 3: Insert seed data
INSERT INTO activities (title, category, max_seats, event_date) VALUES
    ('Intro to SQL Workshop', 'Tech', 25, '2025-11-03'),
    ('UI/UX Design Sprint', 'Design', 30, '2025-12-09'),
    ('Hackathon Kickoff', 'Competition', 50, '2026-01-15');

-- Rows 1 & 2: Explicit status
INSERT INTO registrations (student_name, student_email, activity_id, status) VALUES
    ('Alice Johnson', 'alice@example.com', 1, 'confirmed'),
    ('Bob Smith', 'bob@example.com', 1, 'waitlist');

-- Rows 3 & 4: Omit status to test DEFAULT 'confirmed'
INSERT INTO registrations (student_name, student_email, activity_id) VALUES
    ('Charlie Brown', 'charlie@example.com', 2),
    ('Diana Prince', 'diana@example.com', 3);

-- TODO 4: Verify with SELECT
SELECT * FROM activities;
SELECT * FROM registrations;