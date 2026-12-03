/*
Faculty Advising System - Database Schema
Creates the database, application user, and tables.

Run once as a MySQL admin (e.g. root) from the project root:
    mysql -u root -p < database/schema.sql

Safe to re-run: nothing is dropped, existing tables and data are left alone.
The user/password below must match api/database/db.js. Change both if you
deploy this anywhere beyond your own machine.
*/

CREATE DATABASE IF NOT EXISTS advisingdb
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

CREATE USER IF NOT EXISTS 'adviser'@'localhost' IDENTIFIED BY 'Password01#';
GRANT SELECT, INSERT, UPDATE, DELETE ON advisingdb.* TO 'adviser'@'localhost';
FLUSH PRIVILEGES;

USE advisingdb;

-- Faculty accounts. password_hash is a SHA-256 hex digest (see README).
CREATE TABLE IF NOT EXISTS users (
    id            INT UNSIGNED NOT NULL AUTO_INCREMENT,
    username      VARCHAR(50)  NOT NULL,
    password_hash CHAR(64)     NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uq_users_username (username)
);

-- Class catalog shown in the class list. `type` must match the toggle buttons.
CREATE TABLE IF NOT EXISTS classinfo (
    courseID   VARCHAR(20)  NOT NULL,
    courseName VARCHAR(120) NOT NULL,
    type       ENUM('Core', 'Gen Ed') NOT NULL,
    credits    TINYINT UNSIGNED NOT NULL DEFAULT 3,
    PRIMARY KEY (courseID)
);

-- Students. starID must be a key: saving uses ON DUPLICATE KEY UPDATE.
-- Column names `classes` and `notes` are lowercase because script.js reads
-- student.classes / student.notes from the API response.
CREATE TABLE IF NOT EXISTS studentinfo (
    starID         VARCHAR(20)  NOT NULL,
    FirstName      VARCHAR(60)  NOT NULL DEFAULT '',
    LastName       VARCHAR(60)  NOT NULL DEFAULT '',
    areaOfEmphasis VARCHAR(255) NOT NULL DEFAULT '',
    startSemester  DATE         NULL,
    classes        LONGTEXT     NULL,  -- JSON: array of semesters, each an array of classes
    notes          TEXT         NULL,
    PRIMARY KEY (starID)
);
