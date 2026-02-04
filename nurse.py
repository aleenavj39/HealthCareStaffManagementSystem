from flask import *
from database import *
nurse=Blueprint('nurse',__name__)

# @nurse.route('/nurse_home', methods=['GET', 'POST'])
# def nurse_home():
#     data = {}
#     qtr = "SELECT * FROM nurse_attendance where nurse_id='%s'"%(session['nid'])
#     data['view'] = select(qtr)  # select() should return a list of dictionaries
#     if 'mark_attendance' in request.form:
#         print("Form submitted")
#         status = request.form['status']
#         # Insert attendance record into the DB
#         qr = "INSERT INTO nurse_attendance VALUES (null, '%s', curdate(), '%s')" % (session['nid'], status)
#         insert(qr)
#         flash("Attendance submitted successfully.",qr)
#     return render_template('nurse_home.html', data=data)

@nurse.route('/nurse_home', methods=['GET', 'POST'])
def nurse_home():
    data = {}
    nurse_id = session['nid']

    # 🔹 Check today's attendance
    today_check = """
        SELECT * FROM nurse_attendance
        WHERE nurse_id='%s' AND attendance_date=CURDATE()
    """ % nurse_id

    today_attendance = select(today_check)

    # 🔹 Form submission
    if 'mark_attendance' in request.form:

        if today_attendance:
            # Already marked
            flash("Today's attendance already marked.", "warning")
        else:
            status = request.form['status']
            qr = """
                INSERT INTO nurse_attendance
                VALUES (NULL, '%s', CURDATE(), '%s')
            """ % (nurse_id, status)

            insert(qr)
            flash("Attendance marked successfully.", "success")

    # 🔹 View attendance history
    qtr = """
        SELECT * FROM nurse_attendance
        WHERE nurse_id='%s'
        ORDER BY attendance_date DESC
    """ % nurse_id

    data['view'] = select(qtr)

    return render_template('nurse_home.html', data=data)



@nurse.route('/nurse_view_assignedward',methods=['get','post'])
def nurse_view_assignedward():
    data={}
    qtr="select * from departments inner join doctor using (department_id) inner join ward_assignment using (doctor_id) inner join ward using (ward_id) where ward_assignment.nurse_id='%s'"%(session['nid'])
    data['view']=select(qtr)

    return render_template('nurse_view_assignedward.html',data=data) 

@nurse.route('/nurse_request_leave', methods=['GET', 'POST'])
def nurse_request_leave():
    data = {}
    # Fetch all leave requests from the DB
    qtr = "SELECT * FROM nurse_leave where nurse_id='%s'"%(session['nid'])
    data['view'] = select(qtr)
    print(qtr,"iiiiiiiiiiiioooooooooo")  # select() should return a list of dictionaries
    print("Fetched leave requests:", data['view'])
    if 'submit' in request.form:
        print("Form submitted")
        FromDate = request.form['from_date']
        ToDate = request.form['to_date']
        Reason = request.form['reason']
        # Insert leave request into the DB
        qr = "INSERT INTO nurse_leave  VALUES (null, '%s', '%s', '%s', '%s', 'pending')" % (session['nid'],FromDate, ToDate, Reason)
        insert(qr)
        flash("Leave request submitted successfully.",qr)
        return redirect(url_for('nurse.nurse_request_leave'))   

    return render_template('nurse_request_leave.html', data=data)