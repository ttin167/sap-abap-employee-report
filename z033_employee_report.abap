*&---------------------------------------------------------------------*
*& Report Z033_EMPLOYEE_REPORT
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT Z033_EMPLOYEE_REPORT.

TYPES: BEGIN OF ty_employee,
         emp_id     TYPE c LENGTH 5,
         emp_name   TYPE c LENGTH 20,
         department TYPE c LENGTH 10,
         salary     TYPE i,
       END OF ty_employee.


DATA: lt_employee TYPE TABLE OF ty_employee,
      ls_employee TYPE ty_employee.


PARAMETERS: p_dept TYPE c LENGTH 10.


START-OF-SELECTION.

  ls_employee-emp_id = 'E001'.
  ls_employee-emp_name = 'TIN'.
  ls_employee-department = 'IT'.
  ls_employee-salary = 1000.
  APPEND ls_employee TO lt_employee.

  ls_employee-emp_id = 'E002'.
  ls_employee-emp_name = 'AN'.
  ls_employee-department = 'HR'.
  ls_employee-salary = 900.
  APPEND ls_employee TO lt_employee.

  ls_employee-emp_id = 'E003'.
  ls_employee-emp_name = 'JOHN'.
  ls_employee-department = 'IT'.
  ls_employee-salary = 1500.
  APPEND ls_employee TO lt_employee.


  WRITE: / 'Employee Report'.
  WRITE: / '------------------------------'.

  LOOP AT lt_employee INTO ls_employee.

    IF ls_employee-department = p_dept.

      WRITE: / 'ID:', ls_employee-emp_id,
               'Name:', ls_employee-emp_name,
               'Dept:', ls_employee-department,
               'Salary:', ls_employee-salary.

    ENDIF.

  ENDLOOP.