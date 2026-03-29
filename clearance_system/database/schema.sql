-- database/schema.sql
USE clearance_db;

-- Students table
CREATE TABLE IF NOT EXISTS students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(20) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    faculty VARCHAR(50),
    department VARCHAR(50),
    year_of_study INT,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Offices table
CREATE TABLE IF NOT EXISTS offices (
    id INT AUTO_INCREMENT PRIMARY KEY,
    office_name VARCHAR(50) NOT NULL,
    office_code VARCHAR(10) UNIQUE NOT NULL,
    description TEXT,
    location VARCHAR(100),
    max_queue INT DEFAULT 50,
    active BOOLEAN DEFAULT TRUE
);

-- Clearance status table
CREATE TABLE IF NOT EXISTS clearance (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    office_id INT NOT NULL,
    status ENUM('pending', 'cleared', 'not_applicable') DEFAULT 'pending',
    cleared_by VARCHAR(50),
    cleared_date TIMESTAMP NULL,
    remarks TEXT,
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    FOREIGN KEY (office_id) REFERENCES offices(id) ON DELETE CASCADE,
    UNIQUE KEY unique_clearance (student_id, office_id)
);

-- Queues table
CREATE TABLE IF NOT EXISTS queues (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    office_id INT NOT NULL,
    queue_number VARCHAR(20),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('waiting', 'called', 'completed', 'cancelled') DEFAULT 'waiting',
    called_at TIMESTAMP NULL,
    completed_at TIMESTAMP NULL,
    wait_time INT,
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    FOREIGN KEY (office_id) REFERENCES offices(id) ON DELETE CASCADE
);

-- Notifications table
CREATE TABLE IF NOT EXISTS notifications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    type ENUM('sms', 'email', 'in_app') NOT NULL,
    message TEXT NOT NULL,
    sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('sent', 'failed', 'pending') DEFAULT 'pending',
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE
);

-- Insert default offices
INSERT INTO offices (office_name, office_code, location, description) VALUES
('Finance Office', 'FIN', 'Main Building Room 101', 'Clear fee balances'),
('Library', 'LIB', 'Library Ground Floor', 'Return books and clear fines'),
('Department Office', 'DEPT', 'Faculty Building', 'Departmental clearance'),
('Faculty Office', 'FAC', 'Faculty Building Room 201', 'Faculty clearance'),
('Examinations Office', 'EXAM', 'Administration Block', 'Collect exam card');
