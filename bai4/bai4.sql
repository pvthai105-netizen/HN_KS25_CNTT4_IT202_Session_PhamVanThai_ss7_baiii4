create database bai4;
use  bai4;

create table courses (
    course_id int primary key,
    title varchar(100)
);

create table enrollments (
    enrollment_id int primary key,
    course_id int null
);

insert into courses (course_id, title) values 
(1, 'javascript cơ bản'),
(2, 'mysql nâng cao'),
(3, 'react cho người mới');

insert into enrollments (enrollment_id, course_id) values 
(101, 1),
(102, null);

-- cách 1  not in 
select * from courses
where course_id not in (select course_id from enrollments where course_id is not null); 
-- kết quả sẽ bị rỗng vì :
-- not in sẽ so sanhs and mà vì nó sẽ trả về là true fale cho mỗi giá trị timf đc 
-- nhưng đối với null nó sẽ trả về unknown vâyj nên mọi so sánh trước đó đều sẽ trở thành unknown 
-- mà lại có where chỉ xét true false và unknown  nên luồng sẽ là tìm lấy id đó đi so sánh lần lượt với những id tìm đc trong subquerry
-- nếu gặp một giá trị là null sẽ trả về unkwnown nên sẽ bị chặn lại và trả về rỗng vì không có giá trị (kết quả có tham khảo từ nhiều nguồn trên mạng)
-- cách khắc phục chỉ cần chặn null trước bằng where trong truy vấn lồng


-- cách 2 not exists 
select * from courses c
where not exists (select 1 from enrollments e where e.course_id = c.course_id); 