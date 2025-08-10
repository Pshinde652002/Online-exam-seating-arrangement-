create database exam_seat_arrangement;

use exam_seat_arrangement;

CREATE TABLE STU_INFO
(
 STU_ID int auto_increment primary key,
 ROLL_NO nvarchar(10),
 PRN nvarchar(20),
 STU_NAME nvarchar(100),
 PHONE_NO nvarchar(10),
 EMAIL nvarchar(100),
 BRANCH_NAME nvarchar(50),
 YEAR nvarchar(10),
 SEMESTER nvarchar(10)
);

CREATE TABLE FACULTY_INFO
(
 FACULTY_ID int auto_increment primary key,
 FACULTY_NAME nvarchar(100),
 CLASSROOM_NO nvarchar(10),
 DEPARTMENT nvarchar(50),
 PHONE_NO nvarchar(10),
 EMAIL nvarchar(50),
 DATE nvarchar(20),
 TIME nvarchar(20)
);

CREATE TABLE SEAT_ARRANGEMENT
(
 SEAT_ID int auto_increment primary key,
 DEPARTMENT nvarchar(30),
 YEAR nvarchar(10),
 SEMESTER nvarchar(30),
 START_PRN nvarchar(20),
 END_PRN nvarchar(20),
 SUBJECT nvarchar(20),
 CLASSROOM_NO nvarchar(10),
 DATE nvarchar(20),
 TIME nvarchar(20)
);

CREATE TABLE CONTACT_US
(
 NAME nvarchar(50),
 EMAIL nvarchar(50),
 MESSAGE nvarchar(200)
);

CREATE TABLE ADMIN_BRANCH_CHOICE
(
 BRANCH_NAME nvarchar(100),
 YEAR nvarchar(20),
 SEMESTER nvarchar(50),
 SELECT_FORM nvarchar(100)
);

drop table stu_info
drop table contact_us