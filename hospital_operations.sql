-- 1. Create Tables
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(50),
    age INT,
    city VARCHAR(30)
);

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    department VARCHAR(30),
    doctor_fee INT,
    status VARCHAR(20)
);

-- 2. Insert Data
INSERT INTO patients VALUES
(1, 'Ramesh Verma', 45, 'Lucknow'),
(2, 'Pooja Sharma', 29, 'Kanpur'),
(3, 'Amit Singh', 62, 'Lucknow'),
(4, 'Neha Gupta', 34, 'Varanasi'),
(5, 'Suresh Yadav', 51, 'Lucknow'),
(6, 'Anjali Mishra', 26, 'Prayagraj');

INSERT INTO appointments VALUES
(101, 1, 'Cardiology', 1200, 'Completed'),
(102, 2, 'Dermatology', 800, 'Completed'),
(103, 3, 'Cardiology', 1500, 'Completed'),
(104, 1, 'Orthopedics', 1000, 'Cancelled'),
(105, 4, 'Neurology', 1800, 'Completed'),
(106, 5, 'Cardiology', 1200, 'Completed'),
(107, 3, 'Neurology', 2000, 'Completed'),
(108, 2, 'Dermatology', 800, 'No-Show');

-- 3. Analytical Business Queries

-- Query 1: Department-wise Total Revenue (Sirf Completed appointments ka)
SELECT 
    department,
    COUNT(appointment_id) AS completed_visits,
    SUM(doctor_fee) AS total_revenue
FROM appointments
WHERE status = 'Completed'
GROUP BY department
ORDER BY total_revenue DESC;

-- Query 2: Senior Citizen Patients (Age >= 50) ka Total Spending (JOIN use karke)
SELECT 
    p.patient_name,
    p.age,
    p.city,
    SUM(a.doctor_fee) AS total_spent
FROM patients p
JOIN appointments a ON p.patient_id = a.patient_id
WHERE p.age >= 50 AND a.status = 'Completed'
GROUP BY p.patient_id, p.patient_name, p.age, p.city;

-- Query 3: Wo Patients jinhone abhi tak koi appointment book nahi ki (LEFT JOIN + IS NULL)
SELECT 
    p.patient_id,
    p.patient_name,
    p.city
FROM patients p
LEFT JOIN appointments a ON p.patient_id = a.patient_id
WHERE a.appointment_id IS NULL;

-- Query 4: Appointment Completion vs Cancellation Rate (CASE WHEN)
SELECT 
    department,
    COUNT(CASE WHEN status = 'Completed' THEN 1 END) AS completed_count,
    COUNT(CASE WHEN status IN ('Cancelled', 'No-Show') THEN 1 END) AS missed_count
FROM appointments
GROUP BY department;
