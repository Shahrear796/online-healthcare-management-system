from flask import Flask, request, render_template
import os
from dotenv import load_dotenv
from config import Config
from database import models

DEBUG = True

load_dotenv()

app = Flask(__name__)

app.config.from_object(Config)

@app.route('/')
def index():
    return render_template("index.html")


@app.route("/login", methods=["GET", "POST"])
def login():
    if request.method == "GET":
        return render_template("login.html")
    
    if request.method == "POST":
        print(request.form)
        return render_template("login.html")
    

@app.route("/register", methods=["GET", "POST"])
def register():
    if request.method == "GET":
        return render_template("register.html")

    if request.method == "POST":
        print(request.form)
        return render_template("register.html")
    
    
@app.route('/doctor-dashboard')
def doctor_dashboard():
    return render_template('doctor_dashboard.html')

@app.route('/patient-portal')
def patient_portal():
    return render_template('patient_portal.html')

@app.route('/hospital-staff-portal')
def hospital_staff_portal():
    return render_template('hospital_staff_portal.html')

@app.route('/admin-portal')
def admin_portal():
    return render_template('admin_portal.html')

@app.route('/test-db')
def test_db():
    try:
        cursor = models.mysql.connection.cursor()
        cursor.execute("SHOW TABLES;")
        tables = cursor.fetchall()
        cursor.close()
        
        return (f"Database Connected! Tables found:\n{tables}")
    except Exception as e:
        return (f"Database Connection Failed: {str(e)}")    


if __name__ == "__main__":
    models.mysql.init_app(app)
    app.run(debug=DEBUG)

