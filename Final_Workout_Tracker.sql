-- Schema and Tables --

drop schema if exists workout_tracker;
create schema workout_tracker;
use workout_tracker;

create table user (
	user_id int primary key,
    username varchar(50) not null unique,
    email varchar(100) not null unique,
    join_date date not null
);

create table exercise (
	exercise_id int Primary key,
    exercise_name varchar(60) not null unique,
    muscle_group varchar(50) not null,
    equipment_type varchar(50) not null
    );

create table workout_session (
	session_id int primary key,
    user_id int not null,
    session_date date not null,
    notes varchar(255),
    foreign key (user_id) references user(user_id)
);

create table workout_exercise (
	workout_exercise_id int primary key,
    session_id int not null,
    exercise_id int not null,
    foreign key (session_id) references workout_session(session_id),
    foreign key (exercise_id) references exercise(exercise_id)
);

create table set_record (
	set_id int primary key,
    workout_exercise_id int not null,
    set_number int not null,
    reps int not null check (reps > 0),
    weight_used decimal (6,2) not null check (weight_used >= 0),
    unique(workout_exercise_id, set_number),
    foreign key (workout_exercise_id) references workout_exercise(workout_exercise_id)
);

-- 2. Data Insert Statements --

insert into user (user_id, username, email, join_date) values
	(1, 'alex_lifts', 'alex_lifts@example.com', '2026-08-15'),
    (2, 'bri_strong', 'bri_strong@example.com', '2026-08-18'),
    (3, 'carlos_pr', 'carlos_pr@exampl.com', '2026-08-22');

insert into exercise (exercise_id, exercise_name, muscle_group, equipment_type) values
	(1, 'Back Squat', 'Legs', 'Barbell'),
    (2, 'Bench Press', 'Chest', 'Barbell'),
    (3, 'Deadlift', 'Back', 'Barbell'),
    (4, 'Lat Pulldown', 'Back', 'Cable Machine');
    
INSERT INTO workout_session (session_id, user_id, session_date, notes) VALUES
    (1, 1, '2026-09-07', NULL),
    (2, 2, '2026-09-07', NULL),
    (3, 3, '2026-09-07', NULL),
    (4, 1, '2026-09-28', NULL),
    (5, 2, '2026-09-28', NULL),
    (6, 3, '2026-09-28', NULL),
    (7, 1, '2026-10-05', 'Deload week'),
    (8, 2, '2026-10-05', 'Deload week'),
    (9, 3, '2026-10-05', 'Deload week'),
    (10, 1, '2026-10-26', NULL),
    (11, 2, '2026-10-26', NULL),
    (12, 3, '2026-10-26', NULL);

INSERT INTO workout_exercise (workout_exercise_id, session_id, exercise_id) VALUES
    (1, 1, 1), (2, 1, 2), (3, 1, 3), (4, 1, 4),
    (5, 2, 1), (6, 2, 2), (7, 2, 3), (8, 2, 4),
    (9, 3, 1), (10, 3, 2), (11, 3, 3), (12, 3, 4),
    (13, 4, 1), (14, 4, 2), (15, 4, 3), (16, 4, 4),
    (17, 5, 1), (18, 5, 2), (19, 5, 3), (20, 5, 4),
    (21, 6, 1), (22, 6, 2), (23, 6, 3), (24, 6, 4),
    (25, 7, 1), (26, 7, 2), (27, 7, 3), (28, 7, 4),
    (29, 8, 1), (30, 8, 2), (31, 8, 3), (32, 8, 4),
    (33, 9, 1), (34, 9, 2), (35, 9, 3), (36, 9, 4),
    (37, 10, 1), (38, 10, 2), (39, 10, 3), (40, 10, 4),
    (41, 11, 1), (42, 11, 2), (43, 11, 3), (44, 11, 4),
    (45, 12, 1), (46, 12, 2), (47, 12, 3), (48, 12, 4);

INSERT INTO set_record (set_id, workout_exercise_id, set_number, reps, weight_used) VALUES
    (1, 1, 1, 5, 185), (2, 1, 2, 5, 185),
    (3, 2, 1, 5, 135), (4, 2, 2, 4, 135),
    (5, 3, 1, 5, 225), (6, 3, 2, 5, 225),
    (7, 4, 1, 8, 100), (8, 4, 2, 8, 100),
    (9, 5, 1, 5, 115), (10, 5, 2, 4, 115),
    (11, 6, 1, 5, 85), (12, 6, 2, 5, 85),
    (13, 7, 1, 5, 145), (14, 7, 2, 5, 145),
    (15, 8, 1, 8, 70), (16, 8, 2, 7, 70),
    (17, 9, 1, 5, 225), (18, 9, 2, 5, 225),
    (19, 10, 1, 5, 165), (20, 10, 2, 5, 165),
    (21, 11, 1, 5, 275), (22, 11, 2, 4, 275),
    (23, 12, 1, 8, 130), (24, 12, 2, 8, 130),
    (25, 13, 1, 5, 200), (26, 13, 2, 4, 200),
    (27, 14, 1, 5, 150), (28, 14, 2, 5, 150),
    (29, 15, 1, 5, 240), (30, 15, 2, 5, 240),
    (31, 16, 1, 8, 110), (32, 16, 2, 7, 110),
    (33, 17, 1, 5, 125), (34, 17, 2, 5, 125),
    (35, 18, 1, 5, 95), (36, 18, 2, 5, 95),
    (37, 19, 1, 5, 160), (38, 19, 2, 4, 160),
    (39, 20, 1, 8, 80), (40, 20, 2, 8, 80),
    (41, 21, 1, 5, 240), (42, 21, 2, 5, 240),
    (43, 22, 1, 5, 180), (44, 22, 2, 4, 180),
    (45, 23, 1, 5, 290), (46, 23, 2, 5, 290),
    (47, 24, 1, 8, 140), (48, 24, 2, 8, 140),
    (49, 25, 1, 5, 170), (50, 25, 2, 5, 170),
    (51, 26, 1, 5, 125), (52, 26, 2, 5, 125),
    (53, 27, 1, 5, 205), (54, 27, 2, 5, 205),
    (55, 28, 1, 8, 95), (56, 28, 2, 8, 95),
    (57, 29, 1, 5, 105), (58, 29, 2, 5, 105),
    (59, 30, 1, 5, 75), (60, 30, 2, 5, 75),
    (61, 31, 1, 5, 130), (62, 31, 2, 5, 130),
    (63, 32, 1, 8, 60), (64, 32, 2, 8, 60),
    (65, 33, 1, 5, 205), (66, 33, 2, 5, 205),
    (67, 34, 1, 5, 155), (68, 34, 2, 5, 155),
    (69, 35, 1, 5, 245), (70, 35, 2, 5, 245),
    (71, 36, 1, 8, 120), (72, 36, 2, 8, 120),
    (73, 37, 1, 5, 215), (74, 37, 2, 5, 215),
    (75, 38, 1, 5, 160), (76, 38, 2, 4, 160),
    (77, 39, 1, 5, 260), (78, 39, 2, 5, 260),
    (79, 40, 1, 8, 120), (80, 40, 2, 8, 120),
    (81, 41, 1, 5, 135), (82, 41, 2, 4, 135),
    (83, 42, 1, 5, 100), (84, 42, 2, 5, 100),
    (85, 43, 1, 5, 170), (86, 43, 2, 5, 170),
    (87, 44, 1, 8, 85), (88, 44, 2, 7, 85),
    (89, 45, 1, 5, 255), (90, 45, 2, 5, 255),
    (91, 46, 1, 5, 195), (92, 46, 2, 5, 195),
    (93, 47, 1, 5, 310), (94, 47, 2, 4, 310),
    (95, 48, 1, 8, 150), (96, 48, 2, 8, 150);
    
-- 3. Queries --

-- Query 1 -- 
-- The personal records of all users on the compound lifts. --
-- The one rep max will be calculated by using the Epley formula: weight * (1 + reps/30) --

SELECT u.username, e.exercise_name,
       MAX(sr.weight_used) AS heaviest_lb,
       ROUND(MAX(IF(sr.reps = 1, sr.weight_used,
                    sr.weight_used * (1 + sr.reps / 30))), 1) AS est_1rm_lb
FROM set_record sr
JOIN workout_exercise we ON we.workout_exercise_id = sr.workout_exercise_id
JOIN workout_session ws  ON ws.session_id = we.session_id
JOIN user u              ON u.user_id = ws.user_id
JOIN exercise e          ON e.exercise_id = we.exercise_id
WHERE e.exercise_name IN ('Back Squat', 'Bench Press', 'Deadlift')
GROUP BY u.user_id, u.username, e.exercise_id, e.exercise_name
ORDER BY e.exercise_name, est_1rm_lb DESC;

-- Query 2 --
-- The total amount of training volume of all users ( sets, reps, weight * reps) --

SELECT u.username,
       COUNT(DISTINCT ws.session_id) AS sessions,
       COUNT(*) AS total_sets,
       SUM(sr.reps) AS total_reps,
       ROUND(SUM(sr.reps * sr.weight_used)) AS volume_lb
FROM set_record sr
JOIN workout_exercise we ON we.workout_exercise_id = sr.workout_exercise_id
JOIN workout_session ws  ON ws.session_id = we.session_id
JOIN user u              ON u.user_id = ws.user_id
JOIN exercise e          ON e.exercise_id = we.exercise_id
GROUP BY u.user_id, u.username
ORDER BY volume_lb DESC;

-- Query 3 --
-- The weekly volume trained for all users -- 
-- Also shows the trend -- 

SELECT FLOOR(DATEDIFF(ws.session_date, '2026-09-07') / 7) + 1 AS week_no,
       COUNT(DISTINCT ws.session_id) AS sessions,
       ROUND(SUM(sr.reps * sr.weight_used)) AS volume_lb,
       ROUND(SUM(sr.reps * sr.weight_used)
             / COUNT(DISTINCT ws.session_id)) AS avg_per_session_lb
FROM set_record sr
JOIN workout_exercise we ON we.workout_exercise_id = sr.workout_exercise_id
JOIN workout_session ws  ON ws.session_id = we.session_id
JOIN user u              ON u.user_id = ws.user_id
JOIN exercise e          ON e.exercise_id = we.exercise_id
GROUP BY week_no
ORDER BY week_no;

-- Query 4 -- 
-- All time personal records | all the dates of personal records --

WITH daily AS (
    SELECT ws.session_date, MAX(sr.weight_used) AS top_weight
    FROM set_record sr
    JOIN workout_exercise we ON we.workout_exercise_id = sr.workout_exercise_id
    JOIN workout_session ws  ON ws.session_id = we.session_id
    JOIN user u              ON u.user_id = ws.user_id
    JOIN exercise e          ON e.exercise_id = we.exercise_id
    WHERE u.username = 'alex_lifts' AND e.exercise_name = 'Bench Press'
    GROUP BY ws.session_date
), compared AS (
    SELECT session_date, top_weight,
           MAX(top_weight) OVER (ORDER BY session_date
               ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING) AS previous_best
    FROM daily
)
SELECT session_date, top_weight, previous_best
FROM compared
WHERE previous_best IS NULL OR top_weight > previous_best
ORDER BY session_date;

-- Query 5 --
-- exercises can be searched by their mucle groups and the equipment --

SET @muscle = 'Back';
SET @equipment = NULL;
SELECT exercise_name, muscle_group, equipment_type
FROM exercise
WHERE (@muscle IS NULL OR muscle_group = @muscle)
  AND (@equipment IS NULL OR equipment_type = @equipment)
ORDER BY exercise_name;

-- Query 6 --
-- measures which muscle group gets the most activation or the most work --

SELECT e.muscle_group,
       COUNT(*) AS total_sets,
       ROUND(SUM(sr.reps * sr.weight_used)) AS volume_lb
FROM set_record sr
JOIN workout_exercise we ON we.workout_exercise_id = sr.workout_exercise_id
JOIN workout_session ws  ON ws.session_id = we.session_id
JOIN user u              ON u.user_id = ws.user_id
JOIN exercise e          ON e.exercise_id = we.exercise_id
GROUP BY e.muscle_group
ORDER BY total_sets DESC, volume_lb DESC;


-- Query 7  --
-- presents the certain sessions per users that were above the average volume trained from all the sessions --

SELECT u.username, COUNT(*) AS above_avg_sessions
FROM (SELECT ws.session_id, ws.user_id, SUM(sr.reps * sr.weight_used) AS vol
      FROM workout_session ws
      JOIN workout_exercise we ON we.session_id = ws.session_id
      JOIN set_record sr ON sr.workout_exercise_id = we.workout_exercise_id
      GROUP BY ws.session_id, ws.user_id) AS s
JOIN user u ON u.user_id = s.user_id
WHERE s.vol > (SELECT AVG(t.vol)
               FROM (SELECT SUM(sr.reps * sr.weight_used) AS vol
                     FROM workout_exercise we
                     JOIN set_record sr
                       ON sr.workout_exercise_id = we.workout_exercise_id
                     GROUP BY we.session_id) AS t)
GROUP BY u.user_id, u.username
ORDER BY above_avg_sessions DESC;

-- Query 8  -- 
-- shows the users where their heaviest deadlift was above the average weight of all users -- 

SELECT u.username, MAX(sr.weight_used) AS best_deadlift_lb
FROM set_record sr
JOIN workout_exercise we ON we.workout_exercise_id = sr.workout_exercise_id
JOIN workout_session ws  ON ws.session_id = we.session_id
JOIN user u              ON u.user_id = ws.user_id
JOIN exercise e          ON e.exercise_id = we.exercise_id
WHERE e.exercise_name = 'Deadlift'
GROUP BY u.user_id, u.username
HAVING MAX(sr.weight_used) >
       (SELECT AVG(b.best)
        FROM (SELECT MAX(sr2.weight_used) AS best
              FROM set_record sr2
              JOIN workout_exercise we2
                ON we2.workout_exercise_id = sr2.workout_exercise_id
              JOIN workout_session ws2 ON ws2.session_id = we2.session_id
              JOIN exercise e2 ON e2.exercise_id = we2.exercise_id
              WHERE e2.exercise_name = 'Deadlift'
              GROUP BY ws2.user_id) AS b)
ORDER BY best_deadlift_lb DESC;

-- Query 9 --
-- shows the heaviest set for all the exercises and also states which user it was --

SELECT DISTINCT e.exercise_name, u.username, sr.weight_used AS record_lb
FROM set_record sr
JOIN workout_exercise we ON we.workout_exercise_id = sr.workout_exercise_id
JOIN workout_session ws  ON ws.session_id = we.session_id
JOIN user u              ON u.user_id = ws.user_id
JOIN exercise e          ON e.exercise_id = we.exercise_id
WHERE sr.weight_used = (SELECT MAX(sr2.weight_used)
                        FROM set_record sr2
                        JOIN workout_exercise we2
                          ON we2.workout_exercise_id = sr2.workout_exercise_id
                        WHERE we2.exercise_id = e.exercise_id)
ORDER BY record_lb DESC;

-- Query 10 --
-- The attendance out of the 4 planned workouts --
-- weeks 1 , 4 , 5 , 8 --

SELECT u.username, COUNT(ws.session_id) AS logged,
       4 - COUNT(ws.session_id) AS missed,
       ROUND(100 * COUNT(ws.session_id) / 4, 1) AS attendance_pct
FROM user u
LEFT JOIN workout_session ws ON ws.user_id = u.user_id
GROUP BY u.user_id, u.username
ORDER BY attendance_pct DESC, u.username;

-- Query 11 --
-- The change in weight with the compound lifts from week 1 to week 8 --

SELECT x.username, x.exercise_name, x.week1_lb, x.week8_lb,
       x.week8_lb - x.week1_lb AS gain_lb,
       ROUND(100 * (x.week8_lb - x.week1_lb) / x.week1_lb, 1) AS gain_pct
FROM (SELECT u.username, e.exercise_name,
             MAX(CASE WHEN ws.session_date < '2026-09-14'
                      THEN sr.weight_used END) AS week1_lb,
             MAX(CASE WHEN ws.session_date >= '2026-10-26'
                      THEN sr.weight_used END) AS week8_lb
      FROM set_record sr
JOIN workout_exercise we ON we.workout_exercise_id = sr.workout_exercise_id
JOIN workout_session ws  ON ws.session_id = we.session_id
JOIN user u              ON u.user_id = ws.user_id
JOIN exercise e          ON e.exercise_id = we.exercise_id
      WHERE e.exercise_name IN ('Back Squat', 'Bench Press', 'Deadlift')
      GROUP BY u.user_id, u.username, e.exercise_id, e.exercise_name) AS x
ORDER BY gain_pct DESC;

-- Query 12 --
-- The average reps and weights per exercise --

SELECT e.exercise_name, COUNT(*) AS total_sets,
       ROUND(AVG(sr.reps), 2) AS avg_reps,
       ROUND(AVG(sr.weight_used), 1) AS avg_weight_lb
FROM exercise e
JOIN workout_exercise we ON we.exercise_id = e.exercise_id
JOIN set_record sr ON sr.workout_exercise_id = we.workout_exercise_id
GROUP BY e.exercise_id, e.exercise_name
ORDER BY avg_weight_lb DESC;

-- Query 13 --
-- The sets and volume of all equipment types --

SELECT e.equipment_type, COUNT(*) AS total_sets,
       ROUND(SUM(sr.reps * sr.weight_used)) AS volume_lb
FROM exercise e
JOIN workout_exercise we ON we.exercise_id = e.exercise_id
JOIN set_record sr ON sr.workout_exercise_id = we.workout_exercise_id
GROUP BY e.equipment_type
ORDER BY volume_lb DESC;

-- Query 14 --
-- checks for fatigue, which is basically how often does the rep fall lower than the first rep for all exercises --

SELECT u.username, COUNT(*) AS exercises_done,
       SUM(s2.reps < s1.reps) AS rep_drops,
       ROUND(100 * AVG(s2.reps < s1.reps), 1) AS drop_pct
FROM workout_exercise we
JOIN set_record s1 ON s1.workout_exercise_id = we.workout_exercise_id
                  AND s1.set_number = 1
JOIN set_record s2 ON s2.workout_exercise_id = we.workout_exercise_id
                  AND s2.set_number = 2
JOIN workout_session ws ON ws.session_id = we.session_id
JOIN user u ON u.user_id = ws.user_id
GROUP BY u.user_id, u.username
ORDER BY drop_pct DESC;

-- Query 15 --
-- Week 4 Average weight per set while being compared to the deload --

SELECT e.exercise_name,
       ROUND(AVG(CASE WHEN ws.session_date BETWEEN '2026-09-28'
                 AND '2026-10-04' THEN sr.weight_used END), 1) AS week4_lb,
       ROUND(AVG(CASE WHEN ws.notes = 'Deload week'
                 THEN sr.weight_used END), 1) AS deload_lb
FROM set_record sr
JOIN workout_exercise we ON we.workout_exercise_id = sr.workout_exercise_id
JOIN workout_session ws  ON ws.session_id = we.session_id
JOIN user u              ON u.user_id = ws.user_id
JOIN exercise e          ON e.exercise_id = we.exercise_id
GROUP BY e.exercise_id, e.exercise_name
ORDER BY e.exercise_name;