CREATE DATABASE hostel_db;
GO
USE hostel_db;
GO

CREATE TABLE WARDEN (
    warden_id   INT           PRIMARY KEY IDENTITY(1,1),
    name        VARCHAR(100)  NOT NULL,
    email       VARCHAR(100)  UNIQUE NOT NULL,
    block       VARCHAR(10)   NOT NULL
);

CREATE TABLE ROOM (
    room_id     INT           PRIMARY KEY IDENTITY(1,1),
    block       VARCHAR(10)   NOT NULL,
    capacity    INT           NOT NULL CHECK (capacity > 0),
    warden_id   INT,
    FOREIGN KEY (warden_id) REFERENCES WARDEN(warden_id)
);

CREATE TABLE STUDENT (
    student_id     INT          PRIMARY KEY IDENTITY(1,1),
    name           VARCHAR(100) NOT NULL,
    email          VARCHAR(100) UNIQUE NOT NULL,
    phone          VARCHAR(15)  NOT NULL,
    usn            VARCHAR(20)  UNIQUE NOT NULL,
    room_id        INT,
    allotment_date DATE,
    FOREIGN KEY (room_id) REFERENCES ROOM(room_id)
);

CREATE TABLE ATTENDANCE (
    attendance_id  INT         PRIMARY KEY IDENTITY(1,1),
    student_id     INT         NOT NULL,
    date           DATE        NOT NULL,
    status         VARCHAR(10) NOT NULL CHECK (status IN ('Present', 'Absent')),
    UNIQUE (student_id, date),
    FOREIGN KEY (student_id) REFERENCES STUDENT(student_id)
);

CREATE TABLE FEE (
    fee_id          INT           PRIMARY KEY IDENTITY(1,1),
    student_id      INT           NOT NULL,
    amount          DECIMAL(10,2) NOT NULL,
    payment_date    DATE,
    status          VARCHAR(10)   DEFAULT 'Pending' CHECK (status IN ('Paid','Pending')),
    FOREIGN KEY (student_id) REFERENCES STUDENT(student_id)
);





USE hostel_db;
GO

-- ── WARDENS ─────────────────────────────────────────────────────
INSERT INTO WARDEN (name, email, block) VALUES
('Rajesh Kumar',   'rajesh.kumar@hostel.com',   'A'),
('Sunita Sharma',  'sunita.sharma@hostel.com',  'B'),
('Mohan Das',      'mohan.das@hostel.com',       'C');

-- ── ROOMS ───────────────────────────────────────────────────────
INSERT INTO ROOM (block, capacity, warden_id) VALUES
('A', 3, 1),
('A', 3, 1),
('B', 2, 2),
('B', 2, 2),
('C', 4, 3),
('C', 4, 3);

-- ── STUDENTS ────────────────────────────────────────────────────
INSERT INTO STUDENT (name, email, phone, usn, room_id, allotment_date) VALUES
('Deekshitha',     'deekshitha@student.com',  '9876543210', 'NNM24CS074', 1, '2024-08-01'),
('Gamana Naik',    'gamana@student.com',       '9876543211', 'NNM24CS089', 1, '2024-08-01'),
('Priya Shetty',   'priya@student.com',        '9876543212', 'NNM24CS045', 2, '2024-08-02'),
('Asha Rao',       'asha@student.com',         '9876543213', 'NNM24CS031', 3, '2024-08-03'),
('Kavya Nair',     'kavya@student.com',        '9876543214', 'NNM24CS062', 4, '2024-08-03'),
('Rohan Hegde',    'rohan@student.com',        '9876543215', 'NNM24CS011', 5, '2024-08-04'),
('Anil Bhat',      'anil@student.com',         '9876543216', 'NNM24CS022', 5, '2024-08-04'),
('Sneha Patel',    'sneha@student.com',        '9876543217', 'NNM24CS078', 6, '2024-08-05');

-- ── ATTENDANCE ──────────────────────────────────────────────────
INSERT INTO ATTENDANCE (student_id, date, status) VALUES
(1, '2024-09-01', 'Present'),
(2, '2024-09-01', 'Present'),
(3, '2024-09-01', 'Absent'),
(4, '2024-09-01', 'Present'),
(5, '2024-09-01', 'Absent'),
(6, '2024-09-01', 'Present'),
(7, '2024-09-01', 'Present'),
(8, '2024-09-01', 'Absent'),

(1, '2024-09-02', 'Present'),
(2, '2024-09-02', 'Absent'),
(3, '2024-09-02', 'Absent'),
(4, '2024-09-02', 'Present'),
(5, '2024-09-02', 'Present'),
(6, '2024-09-02', 'Present'),
(7, '2024-09-02', 'Absent'),
(8, '2024-09-02', 'Present'),

(1, '2024-09-03', 'Present'),
(2, '2024-09-03', 'Present'),
(3, '2024-09-03', 'Present'),
(4, '2024-09-03', 'Absent'),
(5, '2024-09-03', 'Present'),
(6, '2024-09-03', 'Absent'),
(7, '2024-09-03', 'Present'),
(8, '2024-09-03', 'Present');

-- ── FEES ────────────────────────────────────────────────────────
INSERT INTO FEE (student_id, amount, payment_date, status) VALUES
(1, 15000.00, '2024-08-05', 'Paid'),
(2, 15000.00, '2024-08-06', 'Paid'),
(3, 15000.00,  NULL,        'Pending'),
(4, 15000.00, '2024-08-07', 'Paid'),
(5, 15000.00,  NULL,        'Pending'),
(6, 15000.00, '2024-08-08', 'Paid'),
(7, 15000.00,  NULL,        'Pending'),
(8, 15000.00, '2024-08-09', 'Paid');





SELECT * FROM WARDEN;


SELECT * FROM STUDENT;

SELECT COUNT(*) AS total_attendance FROM ATTENDANCE;

SELECT status, COUNT(*) AS count FROM FEE GROUP BY status;


USE hostel_db;
GO

-- ══════════════════════════════════════════════════════
--  STUDENT MODULE QUERIES
-- ══════════════════════════════════════════════════════

-- 1. View a student's room and block details
SELECT S.name, S.usn, R.room_id, R.block, S.allotment_date
FROM STUDENT S
JOIN ROOM R ON S.room_id = R.room_id
WHERE S.usn = 'NNM24CS074';

-- 2. View a student's attendance records
SELECT S.name, A.date, A.status
FROM ATTENDANCE A
JOIN STUDENT S ON A.student_id = S.student_id
WHERE S.usn = 'NNM24CS074'
ORDER BY A.date;

-- 3. View a student's fee payment status
SELECT S.name, F.amount, F.payment_date, F.status
FROM FEE F
JOIN STUDENT S ON F.student_id = S.student_id
WHERE S.usn = 'NNM24CS074';

-- 4. View which warden is assigned to a student's block
SELECT S.name AS student, W.name AS warden, W.email, W.block
FROM STUDENT S
JOIN ROOM R   ON S.room_id   = R.room_id
JOIN WARDEN W ON R.warden_id = W.warden_id
WHERE S.usn = 'NNM24CS074';

-- 5. Monthly attendance summary for a student
SELECT
    S.name,
    COUNT(*)                                          AS total_days,
    SUM(CASE WHEN A.status = 'Present' THEN 1 END)   AS present,
    SUM(CASE WHEN A.status = 'Absent'  THEN 1 END)   AS absent,
    CAST(
        SUM(CASE WHEN A.status = 'Present' THEN 1.0 END)
        / COUNT(*) * 100
    AS DECIMAL(5,1))                                  AS attendance_pct
FROM ATTENDANCE A
JOIN STUDENT S ON A.student_id = S.student_id
WHERE S.usn = 'NNM24CS074'
GROUP BY S.name;


-- ══════════════════════════════════════════════════════
--  WARDEN MODULE QUERIES
-- ══════════════════════════════════════════════════════

-- 6. View all students in a warden's block
SELECT S.student_id, S.name, S.usn, S.phone, R.room_id
FROM STUDENT S
JOIN ROOM R ON S.room_id = R.room_id
WHERE R.warden_id = 1
ORDER BY R.room_id;

-- 7. Mark attendance for a student (warden action)
INSERT INTO ATTENDANCE (student_id, date, status)
VALUES (3, '2024-09-04', 'Present');

-- 8. Correct an attendance entry
UPDATE ATTENDANCE
SET status = 'Present'
WHERE student_id = 3 AND date = '2024-09-01';

-- 9. View today's attendance for a block
SELECT S.name, S.usn, A.status
FROM ATTENDANCE A
JOIN STUDENT S ON A.student_id = S.student_id
JOIN ROOM     R ON S.room_id   = R.room_id
WHERE R.warden_id = 1
  AND A.date = '2024-09-01'
ORDER BY S.name;


-- ══════════════════════════════════════════════════════
--  ROOM & FEE MANAGEMENT QUERIES
-- ══════════════════════════════════════════════════════

-- 10. Check room availability 
SELECT
    R.room_id,
    R.block,
    R.capacity,
    COUNT(S.student_id)              AS occupied,
    R.capacity - COUNT(S.student_id) AS seats_available
FROM ROOM R
LEFT JOIN STUDENT S ON R.room_id = S.room_id
GROUP BY R.room_id, R.block, R.capacity
HAVING COUNT(S.student_id) < R.capacity
ORDER BY R.block;

-- 11. Allocate a room to a student
UPDATE STUDENT
SET room_id = 2, allotment_date = '2024-09-05'
WHERE usn = 'NNM24CS045';

-- 12. Update fee status to Paid
UPDATE FEE
SET status = 'Paid', payment_date = '2024-09-05'
WHERE student_id = 3;



USE hostel_db;
GO

-- ══════════════════════════════════════════════════════
--  VIEWS 
-- ══════════════════════════════════════════════════════

-- 1. Full student profile view 
CREATE VIEW vw_StudentProfile AS
SELECT
    S.student_id,
    S.name          AS student_name,
    S.usn,
    S.email,
    S.phone,
    R.room_id,
    R.block,
    W.name          AS warden_name,
    W.email         AS warden_email,
    S.allotment_date
FROM STUDENT S
JOIN ROOM   R ON S.room_id   = R.room_id
JOIN WARDEN W ON R.warden_id = W.warden_id;
GO

-- 2. Room occupancy view
CREATE VIEW vw_RoomOccupancy AS
SELECT
    R.room_id,
    R.block,
    R.capacity,
    COUNT(S.student_id)              AS occupied,
    R.capacity - COUNT(S.student_id) AS seats_available,
    CASE
        WHEN COUNT(S.student_id) >= R.capacity THEN 'Full'
        WHEN COUNT(S.student_id) = 0           THEN 'Empty'
        ELSE 'Available'
    END AS room_status
FROM ROOM R
LEFT JOIN STUDENT S ON R.room_id = S.room_id
GROUP BY R.room_id, R.block, R.capacity;
GO

-- 3. Fee defaulters view (pending payments)
CREATE VIEW vw_FeeDefaulters AS
SELECT
    S.student_id,
    S.name,
    S.usn,
    S.phone,
    R.block,
    F.amount,
    F.status
FROM FEE F
JOIN STUDENT S ON F.student_id = S.student_id
JOIN ROOM    R ON S.room_id    = R.room_id
WHERE F.status = 'Pending';
GO

-- 4. Attendance summary view 
CREATE VIEW vw_AttendanceSummary AS
SELECT
    S.student_id,
    S.name,
    S.usn,
    R.block,
    COUNT(*)                                         AS total_days,
    SUM(CASE WHEN A.status='Present' THEN 1 ELSE 0 END) AS present_days,
    SUM(CASE WHEN A.status='Absent'  THEN 1 ELSE 0 END) AS absent_days,
    CAST(
        SUM(CASE WHEN A.status='Present' THEN 1.0 ELSE 0 END)
        / COUNT(*) * 100
    AS DECIMAL(5,1))                                 AS attendance_pct
FROM ATTENDANCE A
JOIN STUDENT S ON A.student_id = S.student_id
JOIN ROOM    R ON S.room_id    = R.room_id
GROUP BY S.student_id, S.name, S.usn, R.block;
GO

-- 5. Warden block view
CREATE VIEW vw_BlockA_Students AS
SELECT S.name, S.usn, S.phone, R.room_id
FROM STUDENT S
JOIN ROOM R ON S.room_id = R.room_id
WHERE R.block = 'A';
GO

CREATE VIEW vw_BlockB_Students AS
SELECT S.name, S.usn, S.phone, R.room_id
FROM STUDENT S
JOIN ROOM R ON S.room_id = R.room_id
WHERE R.block = 'B';
GO

CREATE VIEW vw_BlockC_Students AS
SELECT S.name, S.usn, S.phone, R.room_id
FROM STUDENT S
JOIN ROOM R ON S.room_id = R.room_id
WHERE R.block = 'C';
GO


-- ══════════════════════════════════════════════════════
--  TRIGGERS 
-- ══════════════════════════════════════════════════════

-- 6. Prevent room overbooking
--    Fires before any student is assigned a room
CREATE TRIGGER trg_PreventOverbooking
ON STUDENT
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS (
        SELECT R.room_id
        FROM ROOM R
        JOIN STUDENT S ON R.room_id = S.room_id
        JOIN inserted  i ON i.room_id = R.room_id
        GROUP BY R.room_id, R.capacity
        HAVING COUNT(S.student_id) > R.capacity
    )
    BEGIN
        ROLLBACK TRANSACTION;
        RAISERROR('Room is at full capacity. Allocation denied.', 16, 1);
    END
END;
GO

-- 7. Prevent duplicate attendance entry for same student + date
CREATE TRIGGER trg_NoDuplicateAttendance
ON ATTENDANCE
AFTER INSERT
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM ATTENDANCE A
        JOIN inserted i ON A.student_id = i.student_id
                       AND A.date       = i.date
                       AND A.attendance_id <> i.attendance_id
    )
    BEGIN
        ROLLBACK TRANSACTION;
        RAISERROR('Attendance already marked for this student today.', 16, 1);
    END
END;
GO



-- See full profiles of all students
SELECT * FROM vw_StudentProfile;

-- See which rooms are full vs available
SELECT * FROM vw_RoomOccupancy;

-- See who hasn't paid
SELECT * FROM vw_FeeDefaulters;

-- See everyone's attendance percentage
SELECT * FROM vw_AttendanceSummary;

-- Test the overbooking trigger 
-- This should FAIL with your custom error message:
UPDATE STUDENT
SET room_id = 3
WHERE usn = 'NNM24CS074';





USE hostel_db;
GO

-- ══════════════════════════════════════════════════════
--  ADMIN REPORT 1: Occupancy Summary
-- ══════════════════════════════════════════════════════

SELECT
    block,
    SUM(capacity)                    AS total_capacity,
    SUM(occupied)                    AS total_occupied,
    SUM(seats_available)             AS total_vacant,
    CAST(
        SUM(occupied) * 100.0
        / SUM(capacity)
    AS DECIMAL(5,1))                 AS occupancy_pct
FROM vw_RoomOccupancy
GROUP BY block
ORDER BY block;
GO

-- ══════════════════════════════════════════════════════
--  ADMIN REPORT 2: Students with Low Attendance (< 75%)
-- ══════════════════════════════════════════════════════

SELECT
    name,
    usn,
    block,
    present_days,
    total_days,
    attendance_pct,
    'WARNING: Low attendance' AS alert
FROM vw_AttendanceSummary
WHERE attendance_pct < 75
ORDER BY attendance_pct ASC;
GO

-- ══════════════════════════════════════════════════════
--  ADMIN REPORT 3: Fee Defaulters List
-- ══════════════════════════════════════════════════════

SELECT
    name,
    usn,
    block,
    phone,
    amount          AS fee_due,
    'Contact immediately' AS action
FROM vw_FeeDefaulters
ORDER BY block;
GO

-- ══════════════════════════════════════════════════════
--  ADMIN REPORT 4: Full Hostel Dashboard 
-- ══════════════════════════════════════════════════════

SELECT
    'Total Students'    AS metric,
    CAST(COUNT(*) AS VARCHAR) AS value
FROM STUDENT

UNION ALL

SELECT
    'Rooms Available',
    CAST(COUNT(*) AS VARCHAR)
FROM vw_RoomOccupancy
WHERE room_status = 'Available'

UNION ALL

SELECT
    'Rooms Full',
    CAST(COUNT(*) AS VARCHAR)
FROM vw_RoomOccupancy
WHERE room_status = 'Full'

UNION ALL

SELECT
    'Fee Defaulters',
    CAST(COUNT(*) AS VARCHAR)
FROM vw_FeeDefaulters

UNION ALL

SELECT
    'Low Attendance Students',
    CAST(COUNT(*) AS VARCHAR)
FROM vw_AttendanceSummary
WHERE attendance_pct < 75;
GO

-- ══════════════════════════════════════════════════════
--  ADMIN REPORT 5: Block-wise Attendance Today
-- ══════════════════════════════════════════════════════

SELECT
    R.block,
    COUNT(*)                                             AS total_students,
    SUM(CASE WHEN A.status = 'Present' THEN 1 ELSE 0 END) AS present_today,
    SUM(CASE WHEN A.status = 'Absent'  THEN 1 ELSE 0 END) AS absent_today
FROM ATTENDANCE A
JOIN STUDENT S ON A.student_id = S.student_id
JOIN ROOM    R ON S.room_id    = R.room_id
WHERE A.date = '2024-09-01'       -- change this date as needed
GROUP BY R.block
ORDER BY R.block;
GO

-- ══════════════════════════════════════════════════════
--  ADMIN REPORT 6: Warden Activity Report
-- ══════════════════════════════════════════════════════

SELECT
    W.name              AS warden,
    W.block,
    COUNT(S.student_id) AS students_managed,
    SUM(CASE WHEN F.status = 'Pending' THEN 1 ELSE 0 END) AS pending_fees_in_block,
    CAST(
        AVG(att.attendance_pct)
    AS DECIMAL(5,1))    AS avg_block_attendance
FROM WARDEN W
JOIN ROOM    R ON W.warden_id    = R.warden_id
JOIN STUDENT S ON R.room_id      = S.room_id
JOIN FEE     F ON S.student_id   = F.student_id
JOIN vw_AttendanceSummary att ON S.student_id = att.student_id
GROUP BY W.name, W.block
ORDER BY W.block;
GO