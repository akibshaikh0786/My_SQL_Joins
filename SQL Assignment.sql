create database Assignment;

use Assignment;

CREATE TABLE students (
student_id INT PRIMARY KEY,
student_name VARCHAR(50),
city VARCHAR(30)
);

INSERT INTO students VALUES
(1, 'Amit Sharma', 'Delhi'),
(2, 'Priya Verma', 'Mumbai'),
(3, 'Ravi Kumar', 'Pune'),
(4, 'Neha Singh', 'Delhi'),
(5, 'Rahul Mehta', 'Bangalore'),
(6, 'Kiran Joshi', 'Hyderabad');


CREATE TABLE courses (
course_id INT PRIMARY KEY,
course_name VARCHAR(50),
duration_months INT
);


INSERT INTO courses VALUES
(101, 'SQL Basics', 2),
(102, 'Python Programming', 3),
(103, 'Data Science', 4),
(104, 'Web Development', 5);


CREATE TABLE enrollments (
enrollment_id INT PRIMARY KEY,
student_id INT,
course_id INT,
enrollment_date DATE
);
INSERT INTO enrollments VALUES
(1001, 1, 101, '2025-06-01'),
(1002, 2, 102, '2025-06-02'),
(1003, 3, 103, '2025-06-03'),
(1004, 1, 102, '2025-06-04'),
(1005, 4, 104, '2025-06-05'),
(1006, 3, 101, '2025-06-06');

select * from enrollments;

select * 
from  students as s
inner join enrollments as e 
on s.student_id = e.student_id;

-- INNER JOIN (15 Questions)
-- 1. Retrieve all students with their enrolled course names.

select s.student_name , c.course_name
from students as s
inner join enrollments as e
on s.student_id = e.student_id
inner join courses as c
on e.course_id = c.course_id;


-- 2. Retrieve student names, course names, and enrollment dates.

select s.student_name , c.course_name , e.enrollment_date 
from students as s
inner join enrollments as e
on s.student_id = e.student_id
inner join courses as c
on e.course_id = c.course_id;



-- 3. List student names and course names where the course duration is more than 2 months.
select * from students;
select * from courses;
select * from enrollments;


select s.student_name , c.course_name 
from enrollments e
inner join students s 
on s.student_id = e.student_id 
inner join courses c
on c.course_id = e.course_id
where c.duration_months > 2;

-- 4. Retrieve all enrollments with student city.
select * from students;
select * from courses;
select * from enrollments;

select s.student_name , s.city , e.enrollment_id
from enrollments e
inner join students s
on s.student_id = e.student_id;

-- 5. Retrieve all enrollments with course duration.
select * from students;
select * from courses;
select * from enrollments;

select c.duration_months , e.* 
from enrollments e
inner join courses c 
on c.course_id = e.course_id
;


-- 6. List student names enrolled in 'SQL Basics'.
select * from students;
select * from courses;
select * from enrollments;

select s.student_name , c.course_name
from enrollments e
inner join students s
on s.student_id = e.student_id
inner join courses c
on c.course_id = e.course_id
where c.course_name = 'SQL Basics';


-- 7. Retrieve course names for students living in 'Delhi'.
select * from students;
select * from courses;
select * from enrollments;

select s.student_name, c.course_name , s.city
from enrollments e
inner join students s 
on s.student_id = e.student_id
inner join courses c 
on c.course_id = e.course_id
where s.city = 'Delhi'
;


-- 8. Find students enrolled in 'Data Science' with their cities.
select * from students;
select * from courses;
select * from enrollments;

select s.student_name , c.course_name , s.city
from enrollments e
inner join students s 
on s.student_id = e.student_id
inner join courses c 
on c.course_id = e.course_id
where course_name = 'Data Science';


-- 9. Retrieve student names, course names, and enrollment IDs.
select * from students;
select * from courses;
select * from enrollments;

select s.student_name , c.course_name , e.enrollment_id
from enrollments e 
inner join students s 
on s.student_id = e.student_id
inner join courses c 
on c.course_id = e.course_id;


-- 10. List student names with enrollment dates where course duration is less than 5 months.
select * from students;
select * from courses;
select * from enrollments;

select s.student_name , e.enrollment_date , c.duration_months
from enrollments e
inner join students s 
on s.student_id = e.student_id
inner join courses c 
on c.course_id = e.course_id
where c.duration_months < 5;


-- 11. Retrieve student and course details for enrollment IDs greater than 1003.
select * from students;
select * from courses;
select * from enrollments;

select s.* , c.* , e.enrollment_id
from enrollments e 
inner join students s 
on s.student_id = e.student_id 
inner join courses c 
on c.course_id = e.course_id
where e.enrollment_id > 1003;


-- 12. Retrieve all students with their courses where enrollment date is after '2025-06-02'.
select * from students;
select * from courses;
select * from enrollments;

select s.student_id , s.student_name , c.course_name , e.enrollment_date
from enrollments e 
inner join students s 
on s.student_id = e.student_id
inner join courses c
on c.course_id = e.course_id
where e.enrollment_date > '2025-06-02';



-- 13. Retrieve the student name and course name for student ID 1.
select * from students;
select * from courses;
select * from enrollments;

select s.student_name , c.course_name 
from enrollments e
inner join students s
on s.student_id = e.student_id 
inner join courses c 
on c.course_id = e.course_id
where s.student_id = 1;



-- 14. List the course name and student name for courses with a duration of 3 months.
select * from students;
select * from courses;
select * from enrollments;

select s.student_name , c.course_name , c.duration_months
from enrollments e
inner join students s 
on s.student_id = e.student_id
inner join courses c 
on c.course_id = e.course_id
where c.duration_months = 3
;

-- 15. Retrieve enrollment details with student names for students living in 'Bangalore'
select * from students;
select * from courses;
select * from enrollments;

select e.* , s.student_name , s.city 
from enrollments e
inner join students s 
on s.student_id = e.student_id 
where s.city = 'Bangalore';


-- LEFT JOIN (15 Questions)
-- 16. Retrieve all students with their enrolled courses, including students not enrolled in any course.
select * from students;
select * from courses;
select * from enrollments;

select s.student_name , c.course_name 
from students s
left join enrollments e 
on s.student_id = e.student_id
left join courses c 
on c.course_id = e.course_id;




-- 17. List student names, course names, and enrollment dates for all students, including those without enrollments.
select * from students;
select * from courses;
select * from enrollments;


select s.student_name , c.course_name , e.enrollment_date 
from students s 
left join enrollments e 
on s.student_id = e.student_id
left join courses c 
on c.course_id = e.course_id;



-- 18. Find all students and their courses if enrolled; if not, show NULL for course.
select * from students;
select * from courses;
select * from enrollments;

select s.* , c.course_name 
from students s
left join enrollments e 
on s.student_id = e.student_id
left join courses c 
on c.course_id = e.course_id;


-- 19. List all students with their course names if they are enrolled in a course with a duration of 4 months.
select * from students;
select * from courses;
select * from enrollments;

select s.* , c.course_name
from students s 
left join enrollments e 
on s.student_id = e.student_id 
left join courses c 
on c.course_id = e.course_id 
and c.duration_months = 4;


-- 20. Retrieve all students and their enrollment dates if enrolled; if not, show NULL.
select * from students;
select * from courses;
select * from enrollments;

select s.* , e.enrollment_date
from students s 
left join enrollments e 
on s.student_id = e.student_id
;


-- 21. List student names with their enrollment dates for all students.
select * from students;
select * from courses;
select * from enrollments;


select s.student_name , e.enrollment_date
from students s
left join enrollments e 
on s.student_id = e.student_id  
;

-- 22. Find students living in 'Delhi' and their courses if enrolled.
select * from students;
select * from courses;
select * from enrollments;

select s.student_name , s.city , c.course_name
from students s 
left join enrollments e 
on s.student_id = e.student_id 
left join courses c 
on c.course_id = e.course_id
where s.city = 'Delhi';

-- 23. Retrieve all students with course details where available.
select * from students;
select * from courses;
select * from enrollments;

select s.* , c.* 
from students s 
left join enrollments e 
on s.student_id = e.student_id
left join courses c 
on c.course_id = e.course_id;

-- 24. Find all students and courses where course duration is 5 months.
select * from students;
select * from courses;
select * from enrollments;

select s.* , c.course_name , c.duration_months
from students s 
left join enrollments e 
on s.student_id = e.student_id
left join courses c 
on c.course_id = e.course_id
where c.duration_months = 5;


-- 25. Retrieve student names with course names for student IDs greater than 2.
select * from students;
select * from courses;
select * from enrollments;

select s.student_name , c.course_name 
from students s 
inner join enrollments e 
on s.student_id = e.student_id
inner join courses c 
on c.course_id = e.course_id 
where s.student_id > 2;


-- 26. List all students and their enrolled course names for students living in 'Pune'.
select s.* , c.course_name 
from students s 
inner join enrollments e 
on s.student_id = e.student_id 
inner join courses c 
on c.course_id = e.course_id
where s.city = 'Pune';

-- 27. Retrieve all students with enrollment IDs if they are enrolled.
select s.* , e.enrollment_id
from students s 
left join enrollments e
on s.student_id = e.student_id;

-- 28. List all students with courses they are enrolled in, even if the course name is 'Web Development' and the student is not enrolled.
select s.* , c.course_name 
from students s 
left join enrollments e
on s.student_id = e.student_id 
left join courses c 
on c.course_id = e.course_id;



-- 29. Retrieve all students with enrollment details for enrollment dates in June.
select s.* , e.* 
from students s
inner join enrollments e 
on s.student_id = e.student_id
;

-- 30. List all students and courses they are enrolled in, including students without enrollment
select s.* , c.*
from students s 
left join enrollments e 
on s.student_id = e.student_id 
left join courses c 
on c.course_id = e.course_id;


-- RIGHT JOIN (10 Questions)

-- 31. Retrieve all courses with enrolled student names, including courses with no enrolled students.


select c.* , s.student_name 
from courses c
right join enrollments e
on c.course_id = e.course_id
right join students s 
on s.student_id = e.student_id
;


-- 32. List course names with student names for all courses.
select c.*,s.*
from students s
right join enrollments e 
on s.student_id = e.student_id 
right join courses c 
on c.course_id = e.course_id
;


-- 33. Retrieve all courses with student details if enrolled.
select c.course_name , s.student_id, s.student_name,s.city
from students s
right join enrollments e
on s.student_id = e.student_id
right join courses c 
on c.course_id = e.course_id
;

-- 34. List courses and enrolled student names where course duration is 3 months.
select c.course_name, s.student_id ,s.student_name
from students s
right join enrollments e
on s.student_id = e.student_id
right join courses c
on c.course_id = e.course_id
where c.duration_months > 3
;


-- 35. Retrieve all courses with enrollment dates of students.
select c.course_name,e.enrollment_date
from enrollments e 
right join courses c
on c.course_id = e.course_id;


-- 36. Find courses and student names where course ID is 101.
select c.course_id ,c.course_name , s.student_name
from students s
right join enrollments e
on s.student_id = e.student_id
right join courses c 
on c.course_id = e.course_id
where c.course_id = 101;


-- 37. Retrieve course names and student names for enrollments made in June.
select c.course_name , s.student_name , e.enrollment_date
from students s
right join enrollments e
on s.student_id = e.student_id
right join courses c 
on c.course_id = e.course_id
-- where e.enrollment_date >= '2025-06-01' and e.enrollment_date <= '2025-06-30'   
-- where e.enrollment_date between '2025-06-01' and '2025-06-30' 
where month(e.enrollment_date) = 6
;


-- 38. List courses and student names for courses with a duration of 5 months.
select c.course_name,c.duration_months,s.student_name 
from students s 
right join enrollments e 
on s.student_id= e.student_id 
right join courses c 
on c.course_id = e.course_id 
where c.duration_months=5;


-- 39. Retrieve all courses and student names for students living in 'Mumbai'.
select c.course_name , s.student_name , s.city
from students s
right join enrollments e
on s.student_id = e.student_id
right join courses c
on c.course_id = e.course_id
and s.city = 'Mumbai';

select * from courses;

-- 40. Find all courses with their enrolled students or NULL if no student is enrolled.
select c.course_name , e.enrollment_id
from enrollments e 
right join courses c
on c.course_id = e.course_id;

use Assignment;

-- FULL JOIN (Simulated) (10 Questions)
-- 41. Retrieve all students and their enrolled courses, including students without enrollments and courses without students.

select s.student_name , c.course_name
from students s
left join enrollments e 
on s.student_id = e.student_id
left join courses c 
on c.course_id = e.course_id

union 

select s.student_name , c.course_name
from students s
right join enrollments e
on s.student_id = e.student_id
right join courses c 
on c.course_id = e.course_id;

select * from courses;

-- 42. List all students and course names using FULL JOIN simulation.
select s.student_name , c.course_name
from students s
left join enrollments e
on s.student_id = e.student_id
left join courses c
on c.course_id = e.course_id

union 

select s.student_name , c.course_name
from students s
right join enrollments e
on s.student_id = e.student_id
right join courses c 
on c.course_id = e.course_id;


-- 43. Retrieve all students and course details, including unmatched data.
select s.student_name , c.*
from students s
left join enrollments e
on s.student_id = e.student_id
left join courses c
on c.course_id = e.course_id

union 

select s.student_name , c.*
from students s
right join enrollments e
on s.student_id = e.student_id
right join courses c 
on c.course_id = e.course_id;


-- 44. Retrieve all enrollments, student names, and course names including unmatched students and courses.
select e.*, s.student_name , c.course_name
from students s
left join enrollments e
on s.student_id = e.student_id
left join courses c
on c.course_id = e.course_id

union 

select  e.*, s.student_name , c.course_name
from students s
right join enrollments e
on s.student_id = e.student_id
right join courses c 
on c.course_id = e.course_id;


-- 45. List student names with course names for all courses and students.
select s.student_name , c.course_name
from students s
left join enrollments e
on s.student_id = e.student_id
left join courses c
on c.course_id = e.course_id

union 

select  s.student_name , c.course_name
from students s
right join enrollments e
on s.student_id = e.student_id
right join courses c 
on c.course_id = e.course_id;


-- 46. Retrieve all students with courses enrolled and courses without any students using FULL JOIN.

select s.student_name , c.course_name
from students s
left join enrollments e
on s.student_id = e.student_id
left join courses c
on c.course_id = e.course_id

union 

select  s.student_name , c.course_name
from students s
right join enrollments e
on s.student_id = e.student_id
right join courses c 
on c.course_id = e.course_id;


-- 47. List all courses with enrolled students, including students without courses.


select s.student_name , c.course_name
from  courses c 
left join enrollments e
on c.course_id = e.course_id
left join students s
on s.student_id = e.student_id

union 

select  s.student_name , c.course_name
from  courses c 
right join enrollments e
on c.course_id = e.course_id
right join students s
on s.student_id = e.student_id;



-- 48. Retrieve all students and courses, showing NULL where there is no match.

select s.student_name , c.course_name
from students s
left join enrollments e
on s.student_id = e.student_id
left join courses c
on c.course_id = e.course_id

union 

select  s.student_name , c.course_name
from students s
right join enrollments e
on s.student_id = e.student_id
right join courses c 
on c.course_id = e.course_id;



-- 49. Find all students and courses using FULL JOIN simulation for reporting.

select s.student_name , c.course_name
from students s
left join enrollments e
on s.student_id = e.student_id
left join courses c
on c.course_id = e.course_id

union 

select  s.student_name , c.course_name
from students s
right join enrollments e
on s.student_id = e.student_id
right join courses c 
on c.course_id = e.course_id;



-- 50. Retrieve all students and courses, including students without enrollments and courses without enrollments

select s.student_name , c.course_name
from students s
left join enrollments e
on s.student_id = e.student_id
left join courses c
on c.course_id = e.course_id

union 

select  s.student_name , c.course_name
from students s
right join enrollments e
on s.student_id = e.student_id
right join courses c 
on c.course_id = e.course_id;


