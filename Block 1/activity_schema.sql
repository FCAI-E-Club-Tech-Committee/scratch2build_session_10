PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS registrations;
DROP TABLE IF EXISTS activities;
-- 1 
CREATE TABLE activities(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    category TEXT NOT NULL,
    max_seats INTEGER DEFAULT 30,
    event_date TEXT NOT NULL
);
-- 2
CREATE TABLE registration(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_name TEXT NOT NULL,
    student_email TEXT UNIQUE NOT NULL,
    activity_id INTEGER NOT NULL,
    status TEXT DEFAULT 'confirmed',
    FOREIGN KEY (activity_id) REFERENCES activities(id)
);

-- 3
INSERT INTO activities (title, category, event_date)
VALUES
('Tech' , 'BAckend' , '2026-10-9'),
('tech' , 'Fend' , '2026-10-9'),
('Tech' , 'BAckend' , '2026-10-9');


INSERT INTO registrations
(student_name, student_email, activity_id, status)
VALUES
('AHMED','ahmed@gmail.com',1,'Confirmed'),
('Mahmoud','Mah990@gmail.com',2,'Confirmed');

-- 4
SELECT * FROM activities;
SELECT * FROM registrations;












































