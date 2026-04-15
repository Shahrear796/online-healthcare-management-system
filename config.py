import os
from dotenv import load_dotenv

# Load variables from .env
load_dotenv()

class Config:
    # 1. Security
    SECRET_KEY = os.getenv('SECRET_KEY', 'a_very_secret_default_key')

    # 2. MySQL Connection
    MYSQL_HOST = os.getenv('DB_HOST')
    MYSQL_USER = os.getenv('DB_USER')
    MYSQL_PASSWORD = os.getenv('DB_PASSWORD')
    MYSQL_DB = os.getenv('DB_NAME')

    # 3. App Settings
    DEBUG = True
    MAX_CONTENT_LENGTH = 16 * 1024 * 1024  # Limit uploads to 16MB