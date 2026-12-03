/*
Faculty Advising System - Demo Seed Data
All names, IDs, classes, and the demo login below are fictional and exist
only so the app has something to show.

Run AFTER schema.sql, from the project root:
    mysql -u root -p advisingdb < database/seed.sql

Safe to re-run: existing rows are left alone or updated, never duplicated.

Demo login:  username: demo   password: demo1234
*/

USE advisingdb;

INSERT IGNORE INTO users (username, password_hash)
VALUES ('demo', SHA2('demo1234', 256));

INSERT INTO classinfo (courseID, courseName, type, credits) VALUES
    ('CSCI 1100', 'Introduction to Programming', 'Core', 3),
    ('CSCI 1150', 'Web Development Fundamentals', 'Core', 3),
    ('CSCI 1200', 'Database Concepts', 'Core', 3),
    ('CSCI 1250', 'Networking Basics', 'Core', 3),
    ('CSCI 2100', 'Server-Side Web Development', 'Core', 3),
    ('CSCI 2150', 'Data Structures', 'Core', 4),
    ('CSCI 2200', 'Systems Analysis and Design', 'Core', 3),
    ('CSCI 2900', 'Capstone Project', 'Core', 4),
    ('ENGL 1101', 'College Composition', 'Gen Ed', 3),
    ('MATH 1120', 'College Algebra', 'Gen Ed', 3),
    ('COMM 1140', 'Public Speaking', 'Gen Ed', 3),
    ('PSYC 1160', 'Introduction to Psychology', 'Gen Ed', 3),
    ('ECON 1180', 'Principles of Economics', 'Gen Ed', 3),
    ('ART 1190', 'Art Appreciation', 'Gen Ed', 3)
ON DUPLICATE KEY UPDATE
    courseName = VALUES(courseName),
    type       = VALUES(type),
    credits    = VALUES(credits);

INSERT INTO studentinfo (starID, FirstName, LastName, areaOfEmphasis, startSemester, classes, notes) VALUES
    ('aa1111aa', 'Jordan', 'Rivera', 'Web Development', '2025-08-25', '[[{"courseID":"CSCI 1100","courseTitle":"Introduction to Programming","credits":"3","status":"completed"},{"courseID":"ENGL 1101","courseTitle":"College Composition","credits":"3","status":"completed"},{"courseID":"MATH 1120","courseTitle":"College Algebra","credits":"3","status":"completed"}],[{"courseID":"CSCI 1150","courseTitle":"Web Development Fundamentals","credits":"3","status":"completed"},{"courseID":"CSCI 1200","courseTitle":"Database Concepts","credits":"3","status":"in-progress"},{"courseID":"COMM 1140","courseTitle":"Public Speaking","credits":"3","status":"in-progress"}],[{"courseID":"CSCI 2100","courseTitle":"Server-Side Web Development","credits":"3","status":"planned"},{"courseID":"PSYC 1160","courseTitle":"Introduction to Psychology","credits":"3","status":"planned"}],[]]', 'Demo student. Interested in front-end work; check on math credit transfer.'),
    ('bb2222bb', 'Taylor', 'Nguyen', 'Networking | Cybersecurity', '2024-08-26', '[[{"courseID":"CSCI 1100","courseTitle":"Introduction to Programming","credits":"3","status":"completed"},{"courseID":"CSCI 1250","courseTitle":"Networking Basics","credits":"3","status":"completed"},{"courseID":"ENGL 1101","courseTitle":"College Composition","credits":"3","status":"completed"}],[{"courseID":"CSCI 1200","courseTitle":"Database Concepts","credits":"3","status":"completed"},{"courseID":"ECON 1180","courseTitle":"Principles of Economics","credits":"3","status":"completed"}],[{"courseID":"CSCI 2200","courseTitle":"Systems Analysis and Design","credits":"3","status":"in-progress"},{"courseID":"ART 1190","courseTitle":"Art Appreciation","credits":"3","status":"in-progress"}],[{"courseID":"CSCI 2900","courseTitle":"Capstone Project","credits":"4","status":"planned"}]]', 'Demo student. On track to graduate next spring.'),
    ('cc3333cc', 'Sam', 'Okafor', 'Software Development', '2026-01-12', '[[{"courseID":"CSCI 1100","courseTitle":"Introduction to Programming","credits":"3","status":"in-progress"},{"courseID":"MATH 1120","courseTitle":"College Algebra","credits":"3","status":"in-progress"}],[{"courseID":"CSCI 2150","courseTitle":"Data Structures","credits":"4","status":"planned"}],[],[]]', '')
ON DUPLICATE KEY UPDATE
    FirstName      = VALUES(FirstName),
    LastName       = VALUES(LastName),
    areaOfEmphasis = VALUES(areaOfEmphasis),
    startSemester  = VALUES(startSemester),
    classes        = VALUES(classes),
    notes          = VALUES(notes);
