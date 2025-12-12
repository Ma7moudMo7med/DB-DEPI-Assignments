

-- task4 

--problem 01

use MyCompany

select Dnum ,Dname
from Departments
where MGRSSN = '968574'

-- problem 02
select Pnumber ,Pname ,Plocation
from Project
where Dnum = 10
-----------------------------------
use ITI

--problem 03

select distinct Ins_Name
from Instructor

--problem 04
select I.Ins_Name , d.Dept_Name
from Instructor I left join Department D
on d.Dept_Id = I.Dept_Id

--problem 05
select S.St_Fname+' '+s.St_Lname as fullName ,c.Crs_Name ,Grade
from Student S join Stud_Course SC
on S.St_Id=SC.St_Id
join Course C
on C.Crs_Id = SC.Crs_Id

--problem 06
select T.Top_Name , COUNT(*) as NumberOfCourse
from Topic T join Course C
on T.Top_Id = C.Top_Id
group by t.Top_Name

--problem 07
select st.St_Fname , sup.*
from Student st join Student sup
on sup.St_Id =st.St_super

---self studen 
------problem 08
---- join + insert 
----------uesin 
--1-Insert data into a table from existing data in other tables.
--2-Perform a JOIN to combine related information from multiple tables.
--3-Populate summary or reporting tables.
--4-Avoid manually inserting rows one by one.
--5-Filter data while inserting, using WHERE.
use ITI

create table Student_grade (
St_id int ,
Crs_Name NVARCHAR(100),
 Grade INT
);

insert into Student_grade (St_id , Crs_Name ,Grade)
select S.St_Id,c.Crs_Name,sc.Grade
from Student S join Stud_Course SC
on S.St_Id = Sc.St_Id
join Course C
on c.Crs_Id =sc.Crs_Id
where c.Crs_Name = 'HTML'

insert into Student_grade (St_id , Crs_Name ,Grade)
select S.St_Id,c.Crs_Name,sc.Grade
from Student S join Stud_Course SC
on S.St_Id = Sc.St_Id
join Course C
on c.Crs_Id =sc.Crs_Id


select *
from Student_grade


-------problem 09 
-- delete cairo students grades
delete SC
from Stud_Course SC,student S
where S.st_id=SC.st_id and s.st_address = 'cairo'
----------------------------------------------------------
---using subqury
delete sc
from Stud_Course sc
where SC.st_id in (select St_Id from Student where St_Address = 'cairo')


--- what are Normalization ? Normalization is a process in database design that organizes data to reduce redundancy and improve data integrity. 
--It involves dividing large, complex tables into smaller, more manageable ones and defining relationships between them.






