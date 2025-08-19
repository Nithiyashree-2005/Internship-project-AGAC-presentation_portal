# app.py (Flask backend using direct MySQL connector, with file upload support)
from flask import Flask, render_template, request, redirect, url_for, flash, session
import mysql.connector
import os
from werkzeug.utils import secure_filename

import smtplib
from email.mime.text import MIMEText
from email.mime.multipart import MIMEMultipart

# Your Gmail credentials
GMAIL_USER = "paperportal2025@gmail.com"
GMAIL_PASSWORD = "jhno qwog vatu avtr"

def send_email(to_email, student_name, title):
    try:
        msg = MIMEMultipart()
        msg['From'] = GMAIL_USER
        msg['To'] = to_email
        msg['Subject'] = "📄 Paper Submission Successful"

        body = f"""
        Dear {student_name},

        Your paper titled "{title}" has been successfully submitted to our portal.

        Thank you,
        Conference Team
        """
        msg.attach(MIMEText(body, 'plain'))

        server = smtplib.SMTP('smtp.gmail.com', 587)
        server.starttls()
        server.login(GMAIL_USER, GMAIL_PASSWORD)
        server.sendmail(GMAIL_USER, to_email, msg.as_string())
        server.quit()
        print("✅ Email sent successfully")
    except Exception as e:
        print("❌ Error sending email:", e)


app = Flask(__name__)
app.secret_key = "supersecretkey"

# File Upload Configuration
UPLOAD_FOLDER = os.path.join('static', 'uploads')
ALLOWED_EXTENSIONS = {'pdf', 'doc', 'docx'}
app.config['UPLOAD_FOLDER'] = UPLOAD_FOLDER

# MySQL Configuration
mydb = mysql.connector.connect(
    host="localhost",
    user="root",
    password="shree-krishna",
    database="paperdb"
)
cursor = mydb.cursor(dictionary=True)

def allowed_file(filename):
    return '.' in filename and filename.rsplit('.', 1)[1].lower() in ALLOWED_EXTENSIONS

@app.route('/')
def home():
    return render_template('home_page.html')

@app.route('/submit', methods=['GET', 'POST'])
def submit_paper():
    if request.method == 'POST':
        try:
            doc_upload_path = None
            uploaded_file = request.files.get('doc_upload')

            if uploaded_file and uploaded_file.filename != '' and allowed_file(uploaded_file.filename):
                filename = secure_filename(uploaded_file.filename)
                if not os.path.exists(app.config['UPLOAD_FOLDER']):
                    os.makedirs(app.config['UPLOAD_FOLDER'])
                file_path = os.path.join(app.config['UPLOAD_FOLDER'], filename)
                uploaded_file.save(file_path)
                doc_upload_path = file_path

            sql = """
                INSERT INTO submission
                (student_name, student_id, email, college, stream, course, title, abstract, doc_upload_path, status)
                VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
            """
            values = (
                request.form['student_name'],
                request.form['student_id'],
                request.form['email'],
                request.form['college'],
                request.form['stream'],
                request.form['course'],
                request.form['title'],
                request.form['abstract'],
                doc_upload_path,
                'Pending'
            )
            cursor.execute(sql, values)
            mydb.commit()
            to_email = request.form['email']
            print("📧 Sending email to:", to_email)  
            send_email(to_email, request.form['student_name'], request.form['title'])


            return redirect(url_for('submission_success'))
        except mysql.connector.Error as err:
            flash("❌ Error submitting paper: " + str(err), "danger")
            return redirect(url_for('submit_paper'))
    return render_template('submit_paper.html')

@app.route('/submission-success')
def submission_success():
    return render_template('submission_success.html')

@app.route('/view', methods=['GET', 'POST'])
def view_submission():
    submissions = None
    if request.method == 'POST':
        email = request.form['email']
        cursor.execute("SELECT * FROM submission WHERE email = %s", (email,))
        submissions = cursor.fetchall()
    return render_template('view_submission.html', submissions=submissions)

@app.route('/admin-login', methods=['GET', 'POST'])
def admin_login():
    if request.method == 'POST':
        username = request.form['username']
        password = request.form['password']

        conn = mysql.connector.connect(
            host='localhost',
            user='root',
            password='shree-krishna',
            database='paperdb'
        )
        cursor = conn.cursor()
        query = "SELECT * FROM admins WHERE username = %s AND password = %s"
        cursor.execute(query, (username, password))
        admin = cursor.fetchone()
        conn.close()

        if admin:
            session['admin'] = True
            return redirect(url_for('admin_view'))
        else:
            flash("Invalid login", "danger")

    return render_template('admin.html')

@app.route('/admin-view')
def admin_view():
    if not session.get('admin'):
        return redirect(url_for('admin_login'))

    name_filter = request.args.get('name')
    status_filter = request.args.get('status')

    query = "SELECT * FROM submission WHERE 1=1"
    params = []

    if name_filter:
        query += " AND student_name LIKE %s"
        params.append(f"%{name_filter}%")
    if status_filter:
        query += " AND status = %s"
        params.append(status_filter)

    cursor.execute(query, tuple(params))
    results = cursor.fetchall()
    return render_template('admin_dashboard.html', submissions=results)

@app.route('/update-status/<int:id>/<status>')
def update_status(id, status):
    if not session.get('admin'):
        return redirect(url_for('admin_login'))

    cursor.execute("UPDATE submission SET status = %s WHERE id = %s", (status, id))
    mydb.commit()
    return redirect(url_for('admin_view'))

@app.route('/about')
def about_us():
    return render_template('about_us.html')

@app.route('/paper/<int:id>', endpoint='paper_detail')
def view_paper_detail(id):
    cursor.execute("SELECT * FROM submission WHERE id = %s", (id,))
    paper = cursor.fetchone()
    if not paper:
        return "Paper not found", 404
    return render_template('paper_detail.html', paper=paper)

@app.route('/instructions')
def instructions():
    return render_template('instructions.html')

@app.route('/admin-page')
def admin_page():
    return render_template('admin_page.html')

@app.route('/logout')
def logout():
    session.pop('admin', None)
    return redirect(url_for('home'))

if __name__ == '__main__':
    app.run(debug=True)
