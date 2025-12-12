-- Part 01 Functions
-- using iti 
--problem 01
create function GetMonthName(@InputDate date)
 returns varchar(50)
 begin 
     declare @MonthName varchar(50)
	 set @MonthName = DATENAME(MONTH,@InputDate)
	 return @MonthName
 end
 
 select dbo.GetMounthName('2003-7-11')

 -- problem 02
 create function GetNumbersBetween(@Num1 int ,@Num2 int)
 returns @t table ( Numbers int)
  as 
  begin

      declare @CurrentNumber int 
	  declare @End int 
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
	  while @CurrentNumber <= @End
	  begin
	  insert into @t
	  values(@CurrentNumber)
	  set @CurrentNumber +=1
	  end
	  return
  end
  
  select * from dbo.GetNumbersBetween(15,10)

  -- problem 03 
  create function GetStudentNamAndDeptName(@St_id int)
  returns table
   as 
       return (
	       select St_Fname+' '+St_Lname as fullName , Dept_Name
		   from Student S join Department D
		   on D.Dept_Id =S.Dept_Id
		   where S.St_Id = @St_id
	          )
     
	 select * from GetStudentNamAndDeptName(1)

  -- problem 04
  create function GetCheckStudentName (@st_id int)
  returns varchar(100)
  begin 
      declare @Massage varchar(100)
	  declare @Fname varchar(50)
	  declare @Lname varchar(50)
	    select @Fname=St_Fname , @Lname=St_Lname 
	    from Student
	    where St_Id = @st_id
	  if @Fname is null and @Lname is null
	       set @Massage = 'First name & last name are null' 
	  else if @Fname is null 
	       set @Massage =  'first name is null' 
	  else if @Lname is null
	       set @Massage = 'last name is null' 
	  else 
	       set @Massage =  'First name & last name are not null' 

		return @Massage
  end 

  select dbo.GetCheckStudentName(1)
  select dbo.GetCheckStudentName(13)

  -- problem 05 
  -- please cheses number (1,2,3) only 
  -- 1 is format -- YYYY-MM-DD
  -- 2 is format -- DD/MM/YYYY
  --3 is format  -- Month DD, YYYY
  create function GetDeprtMangeByDateFormat(@FormatType int)
  returns @t table(
                    deprtName varchar(100),
					deprtManage varchar(100),
					HiringDate  varchar(100)
                    )
	as
	   begin
	        insert into @t
	       select Dept_Name,Dept_Manager,
		   CASe 
		   when Manager_hiredate is null then 'no hiring date this manager'
		   when @FormatType = 1 then CONVERT(varchar, Manager_hiredate ,23)
		   when @FormatType = 2 then format ( Manager_hiredate ,'dd/MM/yyyy')
		   when @FormatType = 3 then format ( Manager_hiredate ,'MMMM dd ,yyyy')
		   else 'Invalid Format Type'
		   end
		   from Department
		   -- where Manager_hiredate is not null
		return
	   end

	select * from dbo.GetDeprtMangeByDateFormat(1)

	--problem 06 
   create function GetNameStudent(@Name varchar(50))
	returns @t table (
	                   NameStudent varchar(100)
					   )
	AS 
	BEGIN  
		 if @Name = 'first name' 
		   begin
		        insert into @t
				select isnull(St_Fname,'')
				from Student
		   end
		else if @Name = 'last name'
		  begin
		        insert into @t
				select isnull(St_Lname,'')
				from Student
		   end
		 else if @Name = 'full name'
		    begin
		        insert into @t
				select isnull(St_Fname,'')+' '+isnull(St_Lname,'')
				from Student
		     end
		else 
		begin
		insert into @t
		values('Invalid input!')
		end 
	return
	END
	
	select * from dbo.GetNameStudent('first name')
	select * from dbo.GetNameStudent('last name')
	select * from dbo.GetNameStudent('full name')

	-- problem 01 using MyCompany 
	create function dbo.GetEmployeesWorkingOnProject(@Pro_num int)
	 returns table 
	 as 
	    return (
		        select Fname +' '+Lname as employeesOfProject
				from Employee E join Works_for WF 
				on E.SSN=WF.ESSn
				where Pno =@Pro_num
			    )

	 select * from dbo.GetEmployeesWorkingOnProject(400)

