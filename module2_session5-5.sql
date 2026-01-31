-- Yêu cầu:
-- Viết các câu lệnh SQL để:
-- Tính điểm trung bình của mỗi sinh viên
-- Chỉ hiển thị các sinh viên có:
-- điểm trung bình ≥ 7.0
SELECT student_id, AVG (score) AS total_TB
FROM scores
GROUP BY student_id
HAVING AVG (score) >= 7.0;

-- Hiển thị sinh viên có:
-- điểm trung bình cao nhất trong toàn bộ danh sách
-- Hiển thị các sinh viên có:
-- điểm trung bình cao hơn điểm trung bình chung của tất cả sinh viên
SELECT student_id , AVG (score) AS avg_total
FROM scores
GROUP BY student_id
HAVING AVG (score) = 
( SELECT MAX(avg_tb)
FROM (
SELECT AVG (score) AS avg_tb
FROM scores
GROUP BY student_id 
) AS temp
);
SELECT AVG (score) FROM scores;
SELECT student_id ,AVG (score) AS avg_total
FROM scores
GROUP BY student_id
HAVING AVG (score) > (SELECT AVG (score) FROM scores);