-- Bài tập sửa lỗi Subquery cho Phòng Kế Toán
-- Mục tiêu: Tìm tất cả khóa học có mức giá bằng với bất kỳ khóa học nào của giảng viên Trần Văn A (id=5)

-- CÁCH 1: Sử dụng toán tử IN (Khuyên dùng vì dễ hiểu và xử lý được danh sách)
SELECT title, price
FROM Courses
WHERE price IN (
    SELECT price 
    FROM Courses 
    WHERE instructor_id = 5
);

-- CÁCH 2: Sử dụng toán tử ANY (Một cách viết khác tương đương với IN)
-- SELECT title, price
-- FROM Courses
-- WHERE price = ANY (
--     SELECT price 
--     FROM Courses 
--     WHERE instructor_id = 5
-- );
