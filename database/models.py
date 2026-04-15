from werkzeug.security import generate_password_hash, check_password_hash
from datetime import datetime
from flask_mysqldb import MySQL

mysql = MySQL()

class User:
    
    def __init__(self, full_name=None, email=None, password=None, role="Patient"):
        self.user_id = None
        self.full_name = full_name
        self.email = email
        self.set_password(password)
        self.role = role
        self.created_at = None
        self.last_logged_in = None
        
    def set_password(self, password):
        self.password = generate_password_hash(password)
        
    def check_password(self, password):
        return check_password_hash(self.password, password)
    
    def save(self):
        cursor = mysql.connection.cursor()
        if self.user_id == None:
            query = "INSERT INTO users (`full_name`, `email`, `password`, `role`) VALUES (%s, %s, %s, %s)"
            cursor.execute(query, (self.full_name, self.email, self.password, self.role))
            
            self.user_id = cursor.lastrowid
            
            cursor.execute("SELECT `created_at` FROM users WHERE `user_id` = %s", (self.user_id,))
            
            result = cursor.fetchone()
            
            if result:
                self.created_at = result[0]

        else:
            query = "UPDATE users SET `full_name` = %s, `email` = %s, `password` = %s, `role` = %s, `last_logged_in` = %s WHERE user_id = %s"
            cursor.execute(query, (self.full_name, self.email, self.password, self.role, self.last_logged_in, self.user_id))
        
        mysql.connection.commit()
        cursor.close()
        
    @staticmethod
    def find_by_email(email):
        cursor = mysql.connection.cursor()
        cursor.execute("SELECT * FROM users WHERE email = %s", (email,))
        row = cursor.fetchone()
        cursor.close()
        
        if row:
            user = User() 
            user.user_id = row[0]
            user.full_name = row[1]
            user.email = row[2]
            user.password = row[3]
            user.role = row[4]
            user.created_at = row[5]
            user.last_logged_in = row[6]
            return user

        return None
        
    def record_login(self):
        self.last_logged_in = datetime.now()
        
        self.save()