-- BeatBlitz Awards: database setup
-- Run with:  mysql -u root -p < schema.sql
-- Creates the "Project" database, its tables and a sample set of nominees.

DROP DATABASE IF EXISTS Project;
CREATE DATABASE Project;
USE Project;

-- Award categories shown in the main menu
CREATE TABLE Awards (
  Award_Name VARCHAR(50) NOT NULL,
  Award_ID   INT PRIMARY KEY
);

-- Voter accounts (created through Sign Up)
CREATE TABLE Credentials (
  Username VARCHAR(50) PRIMARY KEY,
  Password VARCHAR(50) NOT NULL
);

-- Admin accounts (added directly in the database)
CREATE TABLE Admin (
  Username VARCHAR(50) PRIMARY KEY,
  Password VARCHAR(50) NOT NULL
);

CREATE TABLE Song_of_the_Year (
  ID     INT PRIMARY KEY,
  Artist VARCHAR(60) NOT NULL,
  Song   VARCHAR(60) NOT NULL,
  Album  VARCHAR(60) NOT NULL,
  Count  INT NOT NULL DEFAULT 0
);

CREATE TABLE Best_Music_Video (
  ID     INT PRIMARY KEY,
  Artist VARCHAR(60) NOT NULL,
  Song   VARCHAR(60) NOT NULL,
  Album  VARCHAR(60) NOT NULL,
  Count  INT NOT NULL DEFAULT 0
);

CREATE TABLE Album_of_the_Year (
  ID     INT PRIMARY KEY,
  Artist VARCHAR(60) NOT NULL,
  Album  VARCHAR(60) NOT NULL,
  Count  INT NOT NULL DEFAULT 0
);

INSERT INTO Awards VALUES
  ('Song of the Year', 1),
  ('Best Music Video', 2),
  ('Album of the Year', 3);

-- Demo admin login: change it before using this anywhere real
INSERT INTO Admin VALUES ('admin', 'admin123');

INSERT INTO Song_of_the_Year VALUES
  (101, 'Miley Cyrus',    'Flowers',         'Endless Summer Vacation', 0),
  (102, 'Olivia Rodrigo', 'vampire',         'GUTS',                    0),
  (103, 'Taylor Swift',   'Anti-Hero',       'Midnights',               0),
  (104, 'David Kushner',  'Daylight',        'Daylight',                0),
  (105, 'The Weeknd',     'Blinding Lights', 'After Hours',             0);

INSERT INTO Best_Music_Video VALUES
  (201, 'Taylor Swift',   'Anti-Hero',       'Midnights',               0),
  (202, 'Olivia Rodrigo', 'vampire',         'GUTS',                    0),
  (203, 'Miley Cyrus',    'Flowers',         'Endless Summer Vacation', 0),
  (204, 'The Weeknd',     'Blinding Lights', 'After Hours',             0);

INSERT INTO Album_of_the_Year VALUES
  (301, 'Taylor Swift',   'Midnights',               0),
  (302, 'Olivia Rodrigo', 'GUTS',                    0),
  (303, 'Miley Cyrus',    'Endless Summer Vacation', 0),
  (304, 'The Weeknd',     'After Hours',             0);
