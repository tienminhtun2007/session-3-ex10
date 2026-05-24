create database CompanyDB;
create table Departments(
                            department_id bigserial primary key,
                            department_name varchar(100) not null
);

create table Employees(
                          emp_id bigserial primary key,
                          name varchar(100) not null,
                          dob date,
                          department_id bigint not null,

                          constraint fk_employees_departments
                              foreign key (department_id)
                                  references Departments(department_id)
);

create table Projects(
                         project_id bigserial primary key,
                         project_name varchar(100) not null,
                         start_date date not null,
                         end_date date
);

create table EmployeeProjects(
                                 emp_id bigint not null,
                                 project_id bigint not null,

                                 primary key (emp_id, project_id),

                                 constraint fk_employeeprojects_employees
                                     foreign key (emp_id)
                                         references Employees(emp_id),

                                 constraint fk_employeeprojects_projects
                                     foreign key (project_id)
                                         references Projects(project_id)
);