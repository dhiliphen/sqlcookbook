use Employee;

-- Returning Query Results in a Specified Order
-- Get the employees from dept 10 and order From minimum to maximum
SELECT 
	ENAME ,sal ,job 
FROM 
	Emp
WHERE 
	DEPTNO = 10
ORDER BY
	SAL ASC

-- Get the employees from dept 10 and order From maximum to minimum
SELECT 
	ENAME ,sal ,job 
FROM 
	Emp
WHERE 
	DEPTNO = 10
ORDER BY
	SAL DESC

-- Get the employees from dept 10 and order the third column From maximum to minimum
SELECT 
	ENAME ,sal ,job 
FROM 
	Emp
WHERE 
	DEPTNO = 10
ORDER BY
	2 DESC

-- SORT BY MULTIPLE FIELDS
-- Arrange the records by deptno ascending and salary in descending order
SELECT 
	EMPNO, DEPTNO, SAL, ENAME, JOB
FROM 
	EMP
ORDER BY 
	DEPTNO ASC,
	SAL DESC

-- SORTING BY SUBSTRINGS
-- SUBSTRING FUNC IN MS SQL - SUBSTRING(VALUE, START, NUMBER OF CHARACTERS)
-- Get the empname and job. Arrange the records by the last
--	(contd.)2 characters of the job field 
-- the results would vary from the cookbook if using the query said in the book 
-- below are the results from the query run from the book
/* ENAME	JOB
MARTIN	SALESMAN
ALLEN	SALESMAN
WARD	SALESMAN
TURNER	SALESMAN
JONES	MANAGER
BLAKE	MANAGER
CLARK	MANAGER
KING	PRESIDENT
SMITH	CLERK
ADAMS	CLERK
JAMES	CLERK
MILLER	CLERK
FORD	ANALYST
SCOTT	ANALYST */
SELECT 
	ENAME, JOB
FROM 
	EMP
ORDER BY
	SUBSTRING(JOB,LEN(JOB)-1,2)

-- Sorting by Mixed Alphanumeric Data
-- view created
/*	CREATE VIEW V
	AS
	SELECT 
		ENAME + ' ' + str(DEPTNO) AS DATA
	FROM 
		EMP;

	SELECT 
		*
	FROM
		V
*/
-- sort by ename and deptno

/*-- sort by DEPTNO from the view --*/
SELECT 
	*
FROM(
SELECT 
	ENAME + ' ' +CAST(DEPTNO AS CHAR(2)) AS DATA
FROM 
	EMP)
	V 
ORDER BY 
	REPLACE(DATA,REPLACE(TRANSLATE(DATA,'0123456789','##########'),'#',''),'')

/*-- sort by ENAME from the view --*/
SELECT 
	*
FROM(
SELECT 
	ENAME + ' ' +CAST(DEPTNO AS CHAR(2)) AS DATA
FROM 
	EMP)
	V 
ORDER BY 
	REPLACE(TRANSLATE(DATA,'0123456789','##########'),'#','')


-- DEALING WITH NULLS WHILE SORTING 
-- sorting results while null comes in the results

select
	Ename, sal, comm
from 
	emp
order by
	comm asc

-- DEALING WITH NULL WHEN SORTING
-- add a new column is_null and assign
-- the  0 when there is null and 1 when it is not null
-- use it inside a nested query
-- further query the results and order by first the is_null column 
--	and then by the needed column here it is comm

-- for ascending
select empno, ename, sal, comm from
(select 
	empno, ename, sal, comm, 
	case 
		when 
			comm is null 
		then 
			0
		else	
			1
	end
		as is_null
from 
	emp) x
order by
	 is_null desc, comm 
	
-- for descending
select empno, ename, sal, comm from
(select 
	empno, ename, sal, comm, 
	case 
		when 
			comm is null 
		then 
			0
		else	
			1
	end
		as is_null
from 
	emp) x
order by
	 is_null desc, comm desc


-- SORTING ON A DATA-DEPENDENT KEY
-- conditionally sort based on commission or salary
-- if it is salesman then sort according to commission else consider salary
select 
	ename, sal, job, comm,
	CASE WHEN	
		job = 'SALESMAN'
	THEN
		COMM 
	ELSE
		SAL 
	END
		AS ORDERED
from
	emp
order by 
	ORDERED
