-- 1. 
SELECT id, student_name, student_email
FROM registrations
WHERE activity_id = 1
  AND status = 'confirmed';

-- 2. 
UPDATE registrations
SET status = 'confirmed'
WHERE id = 2;

-- 3. 
DELETE FROM registrations
WHERE id = 4;

-- 4. 
SELECT r.student_name, r.status, a.title
FROM registrations AS r
INNER JOIN activities AS a
    ON r.activity_id = a.id
ORDER BY r.student_name ASC;