-- CÁCH 1: Vá lỗi NOT IN bằng cách loại bỏ NULL trong Subquery
SELECT * FROM Courses
WHERE id NOT IN (
    SELECT course_id 
    FROM Enrollments 
    WHERE course_id IS NOT NULL
);

-- CÁCH 2: Dùng NOT EXISTS để an toàn tuyệt đối (Khuyên dùng)
SELECT c.*
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1 
    FROM Enrollments e 
    WHERE e.course_id = c.id
);