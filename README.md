# Hostel Management System

A comprehensive web-based management solution for hostel administration, including student management, room allocation, attendance tracking, and fee collection.

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Database Setup](#database-setup)
- [Running the Application](#running-the-application)
- [API Endpoints](#api-endpoints)
- [Usage Guide](#usage-guide)
- [Database Schema](#database-schema)
- [Views & Reports](#views--reports)
- [Security Features](#security-features)

---

## 🎯 Overview

The **Hostel Management System** is designed to streamline hostel administration by automating key processes:

- 👥 **Student Management**: Register, search, and manage student information
- 🛏️ **Room Allocation**: Allocate rooms to students with occupancy tracking
- 📍 **Attendance Tracking**: Mark and monitor student attendance with low-attendance alerts
- 💰 **Fee Management**: Track payment status and identify fee defaulters
- 📊 **Dashboard Analytics**: Real-time overview of hostel metrics

---

## ✨ Features

### Dashboard
- Total students count
- Available and full rooms
- Fee defaulters count
- Students with low attendance (<75%)
- Complete student listing with room assignments

### Students Module
- View all students with their details
- Search students by USN (University Seat Number)
- Display: Name, USN, Email, Phone, Block, Room, Warden

### Attendance Module
- Mark daily attendance for students (Present/Absent)
- View attendance summary with percentage calculation
- Identify students with attendance below 75%
- Track present and absent days

### Rooms Module
- Allocate rooms to students
- Real-time room occupancy tracking
- Display capacity, occupied seats, and vacant seats
- Room status: Available, Full, Empty

### Fees Module
- Track fee payment status (Paid/Pending)
- View all student fee records
- Mark fees as paid
- Generate fee defaulter reports

---

## 🛠️ Tech Stack

| Component | Technology |
|-----------|------------|
| **Frontend** | HTML5, CSS3, JavaScript (Vanilla) |
| **Backend** | Python, Flask |
| **Database** | Microsoft SQL Server (SQL Server Express) |
| **Server** | Flask Development Server |
| **UI Framework** | Custom CSS with Dark Theme |
| **Font** | DM Sans, DM Mono (Google Fonts) |

---

## 📁 Project Structure

```
hostel-room-allocation-and-attendence-/
├── index.html           # Frontend UI (single-page application)
├── app.py              # Flask backend with API endpoints
├── SQLQuery1.sql       # Database schema, data, and views
└── README.md           # This file
```

---

## 📋 Prerequisites

Before running the application, ensure you have:

1. **Python 3.7+** - [Download](https://www.python.org/downloads/)
2. **Microsoft SQL Server Express** - [Download](https://www.microsoft.com/en-us/sql-server/sql-server-downloads)
3. **SQL Server Management Studio (SSMS)** - [Download](https://learn.microsoft.com/en-us/sql/ssms/download-sql-server-management-studio-ssms)
4. **pip** - Python package manager (usually comes with Python)

---

## 💻 Installation

### Step 1: Clone the Repository

```bash
git clone https://github.com/Deekshitha1129/hostel-room-allocation-and-attendence-.git
cd hostel-room-allocation-and-attendence-
```

### Step 2: Install Python Dependencies

```bash
pip install flask pyodbc
```

**Dependencies:**
- `flask` - Web framework for Python
- `pyodbc` - Database driver for SQL Server connections

### Step 3: Install SQL Server and SSMS

If not already installed, download and install:
- SQL Server Express: https://www.microsoft.com/sql-server
- SSMS: https://learn.microsoft.com/sql/ssms/download-sql-server-management-studio-ssms

---

## 🗄️ Database Setup

### Step 1: Create the Database

1. Open **SQL Server Management Studio**
2. Connect to your local SQL Server instance (`localhost\SQLEXPRESS`)
3. Open the file: `SQLQuery1.sql`
4. Execute all queries to create:
   - Database: `hostel_db`
   - Tables: WARDEN, ROOM, STUDENT, ATTENDANCE, FEE
   - Views: vw_StudentProfile, vw_RoomOccupancy, vw_FeeDefaulters, vw_AttendanceSummary
   - Triggers: trg_PreventOverbooking, trg_NoDuplicateAttendance

### Step 2: Verify Database

```sql
USE hostel_db;
SELECT * FROM STUDENT;
SELECT * FROM ROOM;
SELECT * FROM WARDEN;
```

The database includes sample data:
- **3 Wardens** (one per block: A, B, C)
- **6 Rooms** (2 rooms per block with capacity 2-4)
- **8 Students** (with varying room assignments)
- **Attendance records** for September 1-3, 2024
- **Fee records** (mix of Paid and Pending)

---

## 🚀 Running the Application

### Step 1: Configure Flask App (if needed)

In `app.py`, verify the SQL Server connection string:

```python
def get_connection():
    conn = pyodbc.connect(
        "DRIVER={SQL Server};"
        "SERVER=localhost\\SQLEXPRESS;"  # Your SQL Server instance
        "DATABASE=hostel_db;"
        "Trusted_Connection=yes;"
    )
    return conn
```

**Note:** Adjust `SERVER` if your SQL Server instance name is different.

### Step 2: Start the Flask Server

```bash
python app.py
```

You should see:
```
 * Serving Flask app 'app'
 * Debug mode: on
 * Running on http://127.0.0.1:5000
```

### Step 3: Access the Application

Open your browser and navigate to:
```
http://localhost:5000
```

---

## 🔌 API Endpoints

All endpoints return JSON responses and support the following operations:

### Dashboard API
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/dashboard` | Get dashboard metrics |

**Response:**
```json
{
  "total_students": 8,
  "rooms_available": 2,
  "rooms_full": 2,
  "fee_defaulters": 3,
  "low_attendance": 2
}
```

### Students API
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/students` | Get all students |
| GET | `/api/student/search?usn={usn}` | Search student by USN |

**Response:**
```json
[
  {
    "student_id": 1,
    "student_name": "Deekshitha",
    "usn": "NNM24CS074",
    "email": "deekshitha@student.com",
    "phone": "9876543210",
    "room_id": 1,
    "block": "A",
    "warden_name": "Rajesh Kumar"
  }
]
```

### Attendance API
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/attendance` | Get attendance summary |
| POST | `/api/attendance/mark` | Mark attendance |

**Mark Attendance Request:**
```json
{
  "usn": "NNM24CS074",
  "date": "2024-09-05",
  "status": "Present"
}
```

### Rooms API
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/rooms` | Get room occupancy |
| POST | `/api/rooms/allocate` | Allocate room to student |

**Allocate Room Request:**
```json
{
  "usn": "NNM24CS074",
  "room_id": 2
}
```

### Fees API
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/fees` | Get fee records |
| POST | `/api/fees/pay` | Mark fee as paid |

**Mark Fee Paid Request:**
```json
{
  "student_id": 1
}
```

---

## 📖 Usage Guide

### Dashboard
- View real-time statistics on hostel occupancy, attendance, and fees
- Click on any navigation item to switch modules

### Students
- **Search**: Enter USN (e.g., `NNM24CS074`) and click "Search"
- **Show All**: View complete student list with all details
- Contact students via displayed email and phone

### Attendance
- **Mark Attendance**: 
  - Enter student USN
  - Select date (defaults to today)
  - Choose Present or Absent
  - Click "Mark"
- **View Summary**: See attendance percentage for all students
- **Alerts**: Students with <75% attendance highlighted in red

### Rooms
- **Allocate Room**:
  - Enter student USN
  - Enter room ID (1-6)
  - Click "Allocate"
  - System prevents over-booking automatically
- **View Occupancy**: See capacity, occupied, and vacant seats per room

### Fees
- **Track Payments**: View status (Paid/Pending)
- **Mark Paid**: Click "Mark Paid" button to update status
- **Identify Defaulters**: Filter pending payments for follow-up

---

## 🗄️ Database Schema

### WARDEN Table
```sql
CREATE TABLE WARDEN (
    warden_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    block VARCHAR(10)  -- A, B, or C
);
```

### ROOM Table
```sql
CREATE TABLE ROOM (
    room_id INT PRIMARY KEY,
    block VARCHAR(10),
    capacity INT,
    warden_id INT (FK to WARDEN)
);
```

### STUDENT Table
```sql
CREATE TABLE STUDENT (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15),
    usn VARCHAR(20) UNIQUE,
    room_id INT (FK to ROOM),
    allotment_date DATE
);
```

### ATTENDANCE Table
```sql
CREATE TABLE ATTENDANCE (
    attendance_id INT PRIMARY KEY,
    student_id INT (FK to STUDENT),
    date DATE,
    status VARCHAR(10),  -- Present or Absent
    UNIQUE (student_id, date)
);
```

### FEE Table
```sql
CREATE TABLE FEE (
    fee_id INT PRIMARY KEY,
    student_id INT (FK to STUDENT),
    amount DECIMAL(10,2),
    payment_date DATE,
    status VARCHAR(10)  -- Paid or Pending
);
```

---

## 📊 Views & Reports

### Built-in Database Views

1. **vw_StudentProfile** - Complete student information with room and warden details
2. **vw_RoomOccupancy** - Room status with capacity and occupancy metrics
3. **vw_FeeDefaulters** - Students with pending fee payments
4. **vw_AttendanceSummary** - Attendance statistics with percentage calculation
5. **vw_BlockA_Students**, **vw_BlockB_Students**, **vw_BlockC_Students** - Block-wise student lists

### Available Reports

1. **Occupancy Summary** - Block-wise occupancy percentage
2. **Low Attendance Report** - Students with <75% attendance
3. **Fee Defaulters List** - Students with pending payments
4. **Full Dashboard Report** - Complete hostel metrics
5. **Block-wise Attendance** - Daily attendance by block
6. **Warden Activity Report** - Performance metrics by warden

---

## 🔒 Security Features

### Database Constraints
- **Unique Constraints**: Email, Phone, USN (no duplicates)
- **Check Constraints**: Status validation (Present/Absent), Room capacity validation
- **Foreign Keys**: Referential integrity across all tables

### Data Integrity Triggers
- **trg_PreventOverbooking**: Prevents room over-allocation
- **trg_NoDuplicateAttendance**: Prevents duplicate attendance entries for same student/date

### Application Security
- **Input Validation**: Server-side validation on all API endpoints
- **Error Handling**: Graceful error messages with toast notifications
- **SQL Parameters**: All queries use parameterized statements to prevent SQL injection

---

## 🐛 Troubleshooting

### Connection Issues

**Error: "Database connection failed"**
- Verify SQL Server is running: `services.msc` → Look for "SQL Server (SQLEXPRESS)"
- Check connection string in `app.py`
- Ensure database name is `hostel_db`

### Port Already in Use

**Error: "Address already in use"**
```bash
# Change port in app.py
app.run(debug=True, port=5001)
```

### SQL Server Driver Issues

**Error: "No SQL Server driver found"**
```bash
# Install the driver
pip install pyodbc
# Download and install: https://docs.microsoft.com/en-us/sql/connect/odbc/download-odbc-driver-for-sql-server
```

---

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/YourFeature`)
3. Commit your changes (`git commit -m 'Add YourFeature'`)
4. Push to the branch (`git push origin feature/YourFeature`)
5. Open a Pull Request

---

## 📝 License

This project is licensed under the MIT License - see LICENSE file for details.

---

## 👤 Author

**Deekshitha** - [GitHub Profile](https://github.com/Deekshitha1129)

---

## 📞 Support

For issues, questions, or suggestions:
- Open an issue on [GitHub Issues](https://github.com/Deekshitha1129/hostel-room-allocation-and-attendence-/issues)
- Contact via email (check GitHub profile)

---

## 🗓️ Version History

- **v1.0** (Initial Release) - June 2024
  - Dashboard with key metrics
  - Student management
  - Room allocation system
  - Attendance tracking
  - Fee management
  - Database views and triggers

---

**Last Updated:** June 2, 2026

