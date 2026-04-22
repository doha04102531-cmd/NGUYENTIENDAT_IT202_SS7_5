-- tính độc lập subquery này tính toán một giá trị duy nhất hoàn toàn độc lập với các dòng dữ liệu cụ thể đang được duyệt ở bảng chính
-- Khác với việc dùng GROUP BY, scalar subquery trả về kết quả như một cột ảo
-- cho phép giữ lại thông tin của từng bản ghi trong khi vẫn so sánh được với dữ liệu tổng thể


select 
    title, 
    price, 
    price - (select avg(price) from Courses) as Price_Difference
from 
    Courses;
