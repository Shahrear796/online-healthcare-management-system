CREATE DATABASE IF NOT EXISTS online_health_care;
USE online_health_care;


CREATE TABLE IF NOT EXISTS users (
    `user_id` INT AUTO_INCREMENT PRIMARY KEY,
    `full_name` VARCHAR(255) NOT NULL,
    `email` VARCHAR(255) NOT NULL UNIQUE,
    `password` VARCHAR(255) NOT NULL,
    `role` ENUM('Admin', 'Doctor', 'Patient', 'Staff') NOT NULL DEFAULT 'Patient',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    `last_logged_in` TIMESTAMP NULL DEFAULT NULL
);


CREATE TABLE IF NOT EXISTS hospitals (
    `hospital_id` INT AUTO_INCREMENT PRIMARY KEY,
    `hospital_name` VARCHAR(150) NOT NULL,
    `hospital_address` VARCHAR(500) NOT NULL,
    `hospital_type` ENUM('Diagnostic Center', 'Clinic/Medical Center', 'Long-term Care Hospital') NOT NULL DEFAULT 'Diagnostic Center',
    `total_beds` INT NOT NULL,
    `available_beds` INT NOT NULL,
    `has_emergency_unit` BOOLEAN DEFAULT FALSE
);


CREATE TABLE IF NOT EXISTS doctors (
    `doctor_id` INT AUTO_INCREMENT PRIMARY KEY,
    `user_id` INT NOT NULL,
    `specialization` VARCHAR(100) NOT NULL,
    `qualification` VARCHAR(500) NOT NULL,
    FOREIGN KEY (`user_id`) REFERENCES users(`user_id`) ON DELETE CASCADE
);


CREATE TABLE IF NOT EXISTS doctors_at_hospitals (
    `relationship_id` INT AUTO_INCREMENT PRIMARY KEY,
    `doctor_id` INT NOT NULL,
    `hospital_id` INT NOT NULL,
    `consultation_fee` DECIMAL(10, 2),
    `schedule_details` VARCHAR(500),

    FOREIGN KEY (`doctor_id`) REFERENCES doctors(`doctor_id`) ON DELETE CASCADE,
    FOREIGN KEY (`hospital_id`) REFERENCES hospitals(`hospital_id`) ON DELETE CASCADE
);


CREATE TABLE IF NOT EXISTS patients (
    `patient_id` INT AUTO_INCREMENT PRIMARY KEY,
    `user_id` INT NOT NULL,
    `date_of_birth` DATE NOT NULL,
    `blood_group` VARCHAR(5),
    `contact_number` VARCHAR(20) NOT NULL,
    
    FOREIGN KEY (`user_id`) REFERENCES users(`user_id`) ON DELETE CASCADE
);


CREATE TABLE IF NOT EXISTS appointments (
    `appointment_id` INT AUTO_INCREMENT PRIMARY KEY,
    `patient_id` INT NOT NULL,
    `doctor_id` INT NOT NULL,
    `hospital_id` INT NOT NULL,
    `appointment_date` DATE NOT NULL,
    `appointment_time` TIME NOT NULL,
    `status` ENUM('Pending', 'Confirmed', 'Completed', 'Cancelled') DEFAULT 'Pending',
    `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (`patient_id`) REFERENCES patients(`patient_id`),
    FOREIGN KEY (`doctor_id`) REFERENCES doctors(`doctor_id`),
    FOREIGN KEY (`hospital_id`) REFERENCES hospitals(`hospital_id`)
);


-- CREATE TABLE IF NOT EXISTS medical_records

CREATE TABLE IF NOT EXISTS permissions (
    `permission_id` INT AUTO_INCREMENT PRIMARY KEY,
    `doctor_id` INT NOT NULL,
    `patient_id` INT NOT NULL,
    `can_view` BOOLEAN DEFAULT TRUE,
    `can_edit` BOOLEAN DEFAULT FALSE,

    FOREIGN KEY (`doctor_id`) REFERENCES doctors(`doctor_id`),
    FOREIGN KEY (`patient_id`) REFERENCES patients(`patient_id`)
);
