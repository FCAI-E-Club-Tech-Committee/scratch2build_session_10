PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS registrations;
DROP TABLE IF EXISTS activities;

CREATE TABLE activities (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    title       TEXT NOT NULL,
    category    TEXT NOT NULL,
    max_seats   INTEGER DEFAULT 30,
    event_date  TEXT NOT NULL
);
CREATE TABLE registrations (
    id             INTEGER PRIMARY KEY AUTOINCREMENT,
    student_name   TEXT NOT NULL,
    student_email  TEXT UNIQUE NOT NULL,
    activity_id    INTEGER NOT NULL,
    status         TEXT DEFAULT 'confirmed',
    FOREIGN KEY (activity_id) REFERENCES activities(id)
);
INSERT INTO activities(title,category,max_seats,event_date) 
VALUES( 'football','ball',11,'1-2-2026'),
('basketball','ball',5,'2-1-2025'),
('volleyball','ball',5,'2-3-2024');

INSERT INTO registrations(student_name,student_email,activity_id,status)
VALUES('youssef','yoyo',1,'confirmed'),
('karem','koki',1,'waitlist'),
('mahmoud','moh',2),
('ahmed','ahm',3);

SELECT *
FROM activities ;
SELECT *
FROM registrations;

