from flask import Flask, render_template, request, jsonify
import pyodbc

app = Flask(__name__)

# ── Database connection ──────────────────────────────────────────
def get_connection():
    conn = pyodbc.connect(
        "DRIVER={SQL Server};"
       "SERVER=localhost\\SQLEXPRESS;"
        "DATABASE=hostel_db;"
        "Trusted_Connection=yes;"
    )
    return conn

def query(sql, params=()):
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute(sql, params)
    columns = [col[0] for col in cursor.description]
    rows = [dict(zip(columns, row)) for row in cursor.fetchall()]
    conn.close()
    return rows

def execute(sql, params=()):
    conn = get_connection()
    cursor = conn.cursor()
    cursor.execute(sql, params)
    conn.commit()
    conn.close()

# ── Pages ────────────────────────────────────────────────────────
@app.route("/")
def index():
    return render_template("index.html")

# ── API: Dashboard ───────────────────────────────────────────────
@app.route("/api/dashboard")
def dashboard():
    total_students  = query("SELECT COUNT(*) AS n FROM STUDENT")[0]["n"]
    rooms_available = query("SELECT COUNT(*) AS n FROM vw_RoomOccupancy WHERE room_status = 'Available'")[0]["n"]
    rooms_full      = query("SELECT COUNT(*) AS n FROM vw_RoomOccupancy WHERE room_status = 'Full'")[0]["n"]
    fee_defaulters  = query("SELECT COUNT(*) AS n FROM vw_FeeDefaulters")[0]["n"]
    low_attendance  = query("SELECT COUNT(*) AS n FROM vw_AttendanceSummary WHERE attendance_pct < 75")[0]["n"]
    return jsonify({
        "total_students":  total_students,
        "rooms_available": rooms_available,
        "rooms_full":      rooms_full,
        "fee_defaulters":  fee_defaulters,
        "low_attendance":  low_attendance,
    })

# ── API: Students ────────────────────────────────────────────────
@app.route("/api/students")
def students():
    rows = query("SELECT * FROM vw_StudentProfile ORDER BY block, room_id")
    return jsonify(rows)

@app.route("/api/student/search")
def student_search():
    usn = request.args.get("usn", "")
    rows = query("SELECT * FROM vw_StudentProfile WHERE usn = ?", (usn,))
    return jsonify(rows)

# ── API: Attendance ──────────────────────────────────────────────
@app.route("/api/attendance")
def attendance():
    rows = query("SELECT * FROM vw_AttendanceSummary ORDER BY attendance_pct ASC")
    return jsonify(rows)

@app.route("/api/attendance/mark", methods=["POST"])
def mark_attendance():
    data = request.json
    try:
        # Lookup student_id from USN
        result = query("SELECT student_id FROM STUDENT WHERE usn = ?", (data["usn"],))
        if not result:
            return jsonify({"success": False, "error": "USN not found"}), 400
        student_id = result[0]["student_id"]
        execute(
            "INSERT INTO ATTENDANCE (student_id, date, status) VALUES (?, ?, ?)",
            (student_id, data["date"], data["status"])
        )
        return jsonify({"success": True})
    except Exception as e:
        return jsonify({"success": False, "error": str(e)}), 400

# ── API: Rooms ───────────────────────────────────────────────────
@app.route("/api/rooms")
def rooms():
    rows = query("SELECT * FROM vw_RoomOccupancy ORDER BY block, room_id")
    return jsonify(rows)

@app.route("/api/rooms/allocate", methods=["POST"])
def allocate_room():
    data = request.json
    try:
        # Check room has space
        room = query("SELECT * FROM vw_RoomOccupancy WHERE room_id = ?", (data["room_id"],))
        if not room:
            return jsonify({"success": False, "error": "Room not found"}), 400
        if room[0]["room_status"] == "Full":
            return jsonify({"success": False, "error": "Room is at full capacity"}), 400
        execute(
            "UPDATE STUDENT SET room_id = ?, allotment_date = GETDATE() WHERE usn = ?",
            (data["room_id"], data["usn"])
        )
        return jsonify({"success": True})
    except Exception as e:
        return jsonify({"success": False, "error": str(e)}), 400

# ── API: Fees ────────────────────────────────────────────────────
@app.route("/api/fees")
def fees():
    rows = query("""
        SELECT S.student_id, S.name, S.usn, R.block, F.amount, F.payment_date, F.status
        FROM FEE F
        JOIN STUDENT S ON F.student_id = S.student_id
        JOIN ROOM    R ON S.room_id    = R.room_id
        ORDER BY F.status DESC, R.block
    """)
    return jsonify(rows)

@app.route("/api/fees/pay", methods=["POST"])
def pay_fee():
    data = request.json
    try:
        execute(
            "UPDATE FEE SET status='Paid', payment_date=GETDATE() WHERE student_id=?",
            (data["student_id"],)
        )
        return jsonify({"success": True})
    except Exception as e:
        return jsonify({"success": False, "error": str(e)}), 400

if __name__ == "__main__":
    app.run(debug=True)
