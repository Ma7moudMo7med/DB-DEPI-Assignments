-- task 07
-- Part 01 Stored Procedures
-- problem 01
create proc GetNumberOfStudentPerDept @dep_num int
with encryption 
   as
      select COUNT(*) As NumberOfStudent
	  from Student
	  where Dept_Id =@dep_num

 exec 
GetNumberOfStudentPerDept 10

--problem 02
use MyCompany

alter proc CheckNumOfEmpInPro @Pro_id int
 with encryption
   as 
     declare @num int 
     select @num = COUNT(*)
	 from Works_for
	 where Pno =@Pro_id
	 if @num >= 3
	 begin
	    print 'The number of employees in the project '+ cast(@Pro_id as varchar) +' is 3 or more';
	end
	 else 
	 begin
	      print 'The following employees work for the project '+cast(@Pro_id as varchar) ;
		  select Fname , Lname
		  from Employee E join Works_for WF
		  on E.SSN=Wf.ESSn
		  where Pno =@Pro_id
	 end

CheckNumOfEmpInPro 700

  --problem 03

  alter proc ReplaceEmpInPro @OldEmp int, @NewEmp int, @ProNum int
  with encryption 
     as   
	    if not exists (
		                select * from Employee where SSN = @NewEmp
						)
          begin
		       print 'the New Employee does not exist.'
			   return;
		  end
		if not exists (
		                 select * from Works_for where ESSn = @OldEmp and Pno = @ProNum
					  )
			begin 
			     print 'the old employee is not assigned to this project.'
				 return;
			end
	   IF EXISTS (
                   SELECT * FROM Works_for WHERE ESSn = @NewEmp AND Pno = @ProNum
                  )
          BEGIN 
               PRINT 'New employee is already assigned to this project.';
               RETURN;
          END
	   update Works_for
	   set ESSn = @NewEmp
	   where ESSn = @OldEmp and Pno =@ProNum ;
	    PRINT 'Employee replaced successfully.';

 ReplaceEmpInPro 223344,112233,100

 
 -- Part 03 Bonus 
 -- question number 3
 -- problem 01 

 create proc SP_GetMonthName @InputDate date 
  with encryption 
    as
	   declare @MonthName varchar(50)
	   set @MonthName = DATENAME(MONTH,@InputDate)
	   print 'Month name :' +@MonthName

SP_GetMonthName '2003-07-12'


 -- problem 02
create proc SP_GetNumbersBetween @Num1 int,@Num2 int
 with encryption
    as 
	    declare @CurrentNumber int 
	    declare @End int 

          create table #TempNumber (num int)

	     if @Num1 > @Num2 
	       begin
	       set @CurrentNumber = @Num2
		   set @End = @Num1
		   end
	    else 
	       begin
	       set @CurrentNumber = @Num1
		   set @End = @Num2
		   end
		while @CurrentNumber <=@End
		begin 
		     insert into #TempNumber (num) values(@CurrentNumber)
		     set @CurrentNumber +=1
		end
		select * from #TempNumber 

SP_GetNumbersBetween 15 ,10

 --problem 03 
 create proc SP_GetCheckStudentName @St_id int 
  with encryption 
     as 
	   select St_Fname +' ' +St_Lname as FullName , Dept_Name
	   from Student S join Department D
	   on d.Dept_Id = s.Dept_Id 
	   where S.St_Id = @St_id

SP_GetCheckStudentName 10

--problem 04
Alter proc SP_GetCheckStudentName @St_id int
 with encryption 
   as  
	  declare @Fname varchar(50)
	  declare @Lname varchar(50)
	    select @Fname=St_Fname , @Lname=St_Lname 
	    from Student
	    where St_Id = @st_id
	  if @Fname is null and @Lname is null
	      print 'First name & last name are null' 
	  else if @Fname is null 
	      print 'first name is null' 
	  else if @Lname is null
	      Print 'last name is null' 
	  else 
	     Print  'First name & last name are not null'


-- problem 05
create proc SP_GetDeprtMangeByDateFormat @FormatType int 
 with encryption 
  as 
	       select Dept_Name as Dept_Name ,Dept_Manager as Dept_Manager ,
		   CASe 
		   when Manager_hiredate is null then 'no hiring date this manager'
		   when @FormatType = 1 then CONVERT(varchar, Manager_hiredate ,23)
		   when @FormatType = 2 then format ( Manager_hiredate ,'dd/MM/yyyy')
		   when @FormatType = 3 then format ( Manager_hiredate ,'MMMM dd ,yyyy')
		   else 'Invalid Format Type'
		   end  as hiredate
		   from Department

	 SP_GetDeprtMangeByDateFormat 1

-- problem 06
create proc SP_GetNameStudent  @Name varchar(50) 
with encryption 
  as 
      if @Name = 'first name' 
		   begin
				select isnull(St_Fname,'') as Fname
				from Student
		   end
	  else if @Name = 'last name'
		  begin
				select isnull(St_Lname,'') as Lname
				from Student
		   end
	 else if @Name = 'full name'
		    begin
				select isnull(St_Fname,'')+' '+isnull(St_Lname,'') as FullName 
				from Student
		     end
	else 
		print 'Invalid input!'


SP_GetNameStudent 'first name'

-- problem 07
create proc SP_GetEmployeesWorkingOnProject @Pro_num int
 with encryption 
  as
       select Fname +' '+Lname as employeesOfProject
				from Employee E join Works_for WF 
				on E.SSN=WF.ESSn
				where Pno =@Pro_num

SP_GetEmployeesWorkingOnProject 100

