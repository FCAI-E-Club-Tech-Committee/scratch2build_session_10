-- ============================================================================
-- Block 2 – CRUD and JOIN Queries (Starter)
-- Copy everything below to the bottom of ../Block 1/activity_schema.sql
-- ============================================================================

-- TODO 1: Filtered query
-- Return id, student_name and student_email for registrations
-- where activity_id is 1 AND status is 'confirmed'.
SELECT id, student_name, student_email  
FROM registrations
WHERE activity_id = 1 AND status = 'confirmed';

-- TODO 2: Safe update
-- Change registration 2 from 'waitlist' to 'confirmed' using its primary key.

UPDATE registrations
SET status = 'confirmed'
WHERE id = 2;


-- TODO 3: Safe delete
-- Delete registration 4 using its primary key.

DELETE FROM registrations
WHERE id = 4;


-- TODO 4: Inner join
-- Show each registration's student_name and status together with the activity title,

SELECT student_name , status , title
FROM registrations
INNER JOIN activities
ON registrations.activity_id = activities.id
ORDER BY registrations.student_name;

-- sorted alphabetically by student_name.