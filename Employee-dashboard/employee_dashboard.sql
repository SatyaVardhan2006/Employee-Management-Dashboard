-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 07, 2026 at 03:47 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `employee_dashboard`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `log_id` int(11) NOT NULL,
  `user_id` varchar(10) DEFAULT NULL,
  `user_role` varchar(20) DEFAULT NULL,
  `activity` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `admin_id` varchar(8) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `designation` varchar(100) NOT NULL,
  `department` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `state` varchar(50) DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `experience_years` int(11) DEFAULT NULL,
  `qualification` varchar(100) DEFAULT NULL,
  `work_shift` varchar(30) DEFAULT NULL,
  `role_type` varchar(50) DEFAULT NULL,
  `access_level` varchar(30) DEFAULT NULL,
  `salary` int(11) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `password` varchar(100) NOT NULL,
  `profile_photo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`admin_id`, `full_name`, `designation`, `department`, `email`, `phone`, `gender`, `age`, `city`, `state`, `joining_date`, `experience_years`, `qualification`, `work_shift`, `role_type`, `access_level`, `salary`, `status`, `password`, `profile_photo`, `created_at`) VALUES
('81000001', 'Rajesh Kumar', 'System Admin', 'Administration', 'rajesh.admin@company.in', '9899001001', 'Male', 42, 'Hyderabad', 'Telangana', '2017-04-12', 18, 'MBA HR', 'General', 'Super Admin', 'High', 120000, 'Active', 'ADM81000001@', 'profiles/81000001.jpg', '2026-05-27 07:54:00'),
('81000002', 'Sneha Reddy', 'Operations Admin', 'Operations', 'sneha.admin@company.in', '9899001002', 'Female', 37, 'Bangalore', 'Karnataka', '2018-06-18', 13, 'MBA Operations', 'Morning', 'Admin', 'High', 110000, 'Active', 'ADM81000002@', 'profiles/81000002.jpg', '2026-05-27 07:54:00'),
('81000003', 'Arvind Sharma', 'IT Administrator', 'IT', 'arvind.admin@company.in', '9899001003', 'Male', 39, 'Pune', 'Maharashtra', '2016-08-21', 15, 'M.Tech CSE', 'Morning', 'Technical Admin', 'High', 125000, 'Active', 'ADM81000003@', 'profiles/81000003.jpg', '2026-05-27 07:54:00'),
('81000004', 'Priyanka Nair', 'Finance Admin', 'Finance', 'priyanka.admin@company.in', '9899001004', 'Female', 36, 'Chennai', 'Tamil Nadu', '2019-01-15', 12, 'MBA Finance', 'General', 'Finance Admin', 'Medium', 108000, 'Active', 'ADM81000004@', 'profiles/81000004.jpg', '2026-05-27 07:54:00'),
('81000005', 'Vamsi Krishna', 'Security Admin', 'Security', 'vamsi.admin@company.in', '9899001005', 'Male', 41, 'Hyderabad', 'Telangana', '2015-03-10', 17, 'B.Tech Cyber Security', 'Night', 'Security Admin', 'High', 130000, 'Active', 'ADM81000005@', 'profiles/81000005.jpg', '2026-05-27 07:54:00');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `employee_id` varchar(10) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `designation` varchar(100) DEFAULT NULL,
  `department` varchar(50) DEFAULT NULL,
  `salary` int(11) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `marital_status` varchar(20) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `state` varchar(50) DEFAULT NULL,
  `shift_timing` varchar(20) DEFAULT NULL,
  `date_of_joining` date DEFAULT NULL,
  `experience_years` int(11) DEFAULT NULL,
  `qualification` varchar(100) DEFAULT NULL,
  `blood_group` varchar(5) DEFAULT NULL,
  `work_mode` varchar(20) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `father_name` varchar(100) DEFAULT NULL,
  `mother_name` varchar(100) DEFAULT NULL,
  `spouse_name` varchar(100) DEFAULT NULL,
  `children` varchar(100) DEFAULT NULL,
  `siblings` varchar(100) DEFAULT NULL,
  `emergency_contact` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`employee_id`, `name`, `designation`, `department`, `salary`, `email`, `phone`, `gender`, `age`, `marital_status`, `city`, `state`, `shift_timing`, `date_of_joining`, `experience_years`, `qualification`, `blood_group`, `work_mode`, `status`, `father_name`, `mother_name`, `spouse_name`, `children`, `siblings`, `emergency_contact`, `address`) VALUES
('100001', 'Rahul Kumar', 'Developer', 'IT', 55000, 'rahul.kumar@company.in', '9876543201', 'Male', 26, 'Single', 'Hyderabad', 'Telangana', 'Morning', '2023-04-12', 2, 'B.Tech CSE', 'B+', 'Hybrid', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('100002', 'Anjali Sharma', 'HR Executive', 'HR', 48000, 'anjali.sharma@company.in', '9876543202', 'Female', 28, 'Married', 'Hyderabad', 'Telangana', 'General', '2022-06-18', 4, 'MBA HR', 'A+', 'Office', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('100003', 'Varun Reddy', 'Manager', 'Operations', 85000, 'varun.reddy@company.in', '9876543203', 'Male', 35, 'Married', 'Hyderabad', 'Telangana', 'Morning', '2020-01-15', 10, 'MBA', 'O+', 'Office', 'Active', 'MR Hello', NULL, NULL, NULL, NULL, NULL, NULL),
('100004', 'Kiran Rao', 'Team Lead', 'IT', 72000, 'kiran.rao@company.in', '9876543204', 'Male', 31, 'Married', 'Hyderabad', 'Telangana', 'Morning', '2021-03-22', 7, 'B.Tech IT', 'AB+', 'Hybrid', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('100005', 'Suresh Patel', 'Tester', 'QA', 45000, 'suresh.patel@company.in', '9876543205', 'Male', 27, 'Single', 'Hyderabad', 'Telangana', 'Night', '2023-08-10', 3, 'B.Sc Computers', 'B-', 'Hybrid', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('100006', 'Priya Nair', 'UI Designer', 'Design', 50000, 'priya.nair@company.in', '9876543206', 'Female', 25, 'Single', 'Bangalore', 'Karnataka', 'General', '2024-02-11', 2, 'B.Des', 'A+', 'WFH', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('100007', 'Arjun Singh', 'Backend Developer', 'IT', 62000, 'arjun.singh@company.in', '9876543207', 'Male', 29, 'Single', 'Bangalore', 'Karnataka', 'Morning', '2022-07-20', 5, 'B.Tech CSE', 'O+', 'Hybrid', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('100008', 'Sneha Verma', 'Recruiter', 'HR', 42000, 'sneha.verma@company.in', '9876543208', 'Female', 26, 'Single', 'Hyderabad', 'Telangana', 'General', '2023-05-15', 3, 'MBA HR', 'A-', 'Office', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('100009', 'Rohit Das', 'Data Analyst', 'Analytics', 68000, 'rohit.das@company.in', '9876543209', 'Male', 30, 'Married', 'Kolkata', 'West Bengal', 'Morning', '2021-11-18', 6, 'MCA', 'B+', 'Hybrid', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('100010', 'Meena Joshi', 'Finance Executive', 'Finance', 53000, 'meena.joshi@company.in', '9876543210', 'Female', 29, 'Married', 'Mumbai', 'Maharashtra', 'General', '2022-03-25', 5, 'MBA Finance', 'O-', 'Office', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('100011', 'Vikram Rao', 'Cloud Engineer', 'IT', 75000, 'vikram.rao@company.in', '9876543211', 'Male', 32, 'Married', 'Hyderabad', 'Telangana', 'Night', '2021-04-14', 8, 'B.Tech CSE', 'AB+', 'Hybrid', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('100012', 'Pooja Mehta', 'Business Analyst', 'Business', 65000, 'pooja.mehta@company.in', '9876543212', 'Female', 27, 'Single', 'Pune', 'Maharashtra', 'General', '2022-09-19', 4, 'MBA', 'A+', 'Office', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('100013', 'Ajay Kumar', 'System Admin', 'IT', 58000, 'ajay.kumar@company.in', '9876543213', 'Male', 33, 'Married', 'Hyderabad', 'Telangana', 'Night', '2020-10-01', 9, 'BCA', 'B+', 'Office', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('100014', 'Lavanya Reddy', 'Frontend Developer', 'IT', 60000, 'lavanya.reddy@company.in', '9876543214', 'Female', 24, 'Single', 'Hyderabad', 'Telangana', 'Morning', '2024-01-05', 2, 'B.Tech IT', 'O+', 'Hybrid', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('100015', 'Naveen Gupta', 'DevOps Engineer', 'IT', 78000, 'naveen.gupta@company.in', '9876543215', 'Male', 31, 'Married', 'Bangalore', 'Karnataka', 'Night', '2021-08-28', 7, 'B.Tech CSE', 'A+', 'Office', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('100016', 'Kavya Sharma', 'QA Engineer', 'QA', 47000, 'kavya.sharma@company.in', '9876543216', 'Female', 25, 'Single', 'Hyderabad', 'Telangana', 'Morning', '2023-06-17', 3, 'B.Sc IT', 'B-', 'Hybrid', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('100017', 'Manoj Verma', 'Network Engineer', 'IT', 64000, 'manoj.verma@company.in', '9876543217', 'Male', 34, 'Married', 'Delhi', 'Delhi', 'General', '2020-12-21', 10, 'B.Tech ECE', 'O+', 'Office', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('100018', 'Deepika Nair', 'Content Writer', 'Marketing', 40000, 'deepika.nair@company.in', '9876543218', 'Female', 26, 'Single', 'Bangalore', 'Karnataka', 'General', '2024-03-10', 2, 'MA English', 'A+', 'WFH', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('100019', 'Harish Yadav', 'Support Engineer', 'Support', 43000, 'harish.yadav@company.in', '9876543219', 'Male', 28, 'Single', 'Indore', 'Madhya Pradesh', 'Night', '2022-05-12', 4, 'Diploma CSE', 'O-', 'Hybrid', 'Active', 'Mr Hello', NULL, NULL, NULL, NULL, NULL, NULL),
('100020', 'Neha Kapoor', 'Marketing Executive', 'Marketing', 51000, 'neha.kapoor@company.in', '9876543220', 'Female', 30, 'Married', 'Delhi', 'Delhi', 'General', '2021-02-14', 6, 'MBA Marketing', 'B+', 'Office', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('100143', 'Jai', 'software', 'IT', 700000, 'jai@gmail.com', '1234567890', 'Male', 28, NULL, 'VSKP', 'AP', 'Morning', NULL, NULL, 'b.tech', NULL, NULL, 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('110066', 'Rahul Kumar', 'Software Engineer', 'IT', 58000, 'rahulkumar1@company.in', '9876501001', 'Male', 26, 'Single', 'Hyderabad', 'Telangana', 'Morning', '2023-02-14', 2, 'B.Tech CSE', 'B+', 'Hybrid', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('120034', 'Anjali Sharma', 'HR Executive', 'HR', 49000, 'anjalisharma1@company.in', '9876501002', 'Female', 29, 'Married', 'Bangalore', 'Karnataka', 'General', '2022-05-18', 5, 'MBA HR', 'A+', 'Office', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('130098', 'Varun Reddy', 'Team Lead', 'IT', 82000, 'varunreddy1@company.in', '9876501003', 'Male', 33, 'Married', 'Hyderabad', 'Telangana', 'Morning', '2020-11-09', 9, 'B.Tech IT', 'O+', 'Hybrid', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('140021', 'Sneha Patel', 'UI Designer', 'Design', 54000, 'snehapatel1@company.in', '9876501004', 'Female', 25, 'Single', 'Pune', 'Maharashtra', 'General', '2024-01-12', 2, 'B.Des', 'A-', 'WFH', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('150876', 'Kiran Rao', 'Backend Developer', 'IT', 67000, 'kiranrao1@company.in', '9876501005', 'Male', 28, 'Single', 'Chennai', 'Tamil Nadu', 'Night', '2022-08-25', 5, 'B.Tech CSE', 'B+', 'Hybrid', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('160455', 'Pooja Verma', 'Business Analyst', 'Business', 71000, 'poojaverma1@company.in', '9876501006', 'Female', 31, 'Married', 'Delhi', 'Delhi', 'Morning', '2021-03-14', 7, 'MBA', 'O+', 'Office', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('170032', 'Ajay Singh', 'DevOps Engineer', 'IT', 78000, 'ajaysingh1@company.in', '9876501007', 'Male', 30, 'Married', 'Bangalore', 'Karnataka', 'Night', '2021-07-21', 8, 'B.Tech CSE', 'AB+', 'Hybrid', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('180654', 'Neha Kapoor', 'Marketing Executive', 'Marketing', 52000, 'nehakapoor1@company.in', '9876501008', 'Female', 27, 'Single', 'Mumbai', 'Maharashtra', 'General', '2023-06-16', 4, 'MBA Marketing', 'B+', 'Office', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('190443', 'Rohit Das', 'Data Analyst', 'Analytics', 69000, 'rohitdas1@company.in', '9876501009', 'Male', 29, 'Single', 'Kolkata', 'West Bengal', 'Morning', '2022-04-11', 6, 'MCA', 'O-', 'Hybrid', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('200145', 'Meena Joshi', 'Finance Executive', 'Finance', 57000, 'meenajoshi1@company.in', '9876501010', 'Female', 32, 'Married', 'Ahmedabad', 'Gujarat', 'General', '2021-10-05', 8, 'MBA Finance', 'A+', 'Office', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('210764', 'Harish Yadav', 'Support Engineer', 'Support', 45000, 'harishyadav1@company.in', '9876501011', 'Male', 27, 'Single', 'Indore', 'Madhya Pradesh', 'Night', '2023-01-20', 3, 'Diploma CSE', 'B-', 'WFH', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('220398', 'Lavanya Reddy', 'Frontend Developer', 'IT', 61000, 'lavanyareddy1@company.in', '9876501012', 'Female', 24, 'Single', 'Hyderabad', 'Telangana', 'Morning', '2024-02-08', 2, 'B.Tech IT', 'O+', 'Hybrid', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('230145', 'Naveen Gupta', 'Cloud Engineer', 'IT', 84000, 'naveengupta1@company.in', '9876501013', 'Male', 34, 'Married', 'Noida', 'Uttar Pradesh', 'Night', '2020-12-12', 10, 'B.Tech CSE', 'A+', 'Office', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('240882', 'Deepika Nair', 'Content Writer', 'Marketing', 43000, 'deepikanair1@company.in', '9876501014', 'Female', 26, 'Single', 'Kochi', 'Kerala', 'General', '2023-09-18', 3, 'MA English', 'B+', 'WFH', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('250614', 'Suresh Patel', 'QA Tester', 'QA', 50000, 'sureshpatel1@company.in', '9876501015', 'Male', 28, 'Single', 'Surat', 'Gujarat', 'Morning', '2022-11-01', 5, 'B.Sc Computers', 'AB+', 'Hybrid', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('260119', 'Kavya Sharma', 'Recruiter', 'HR', 46000, 'kavyasharma1@company.in', '9876501016', 'Female', 25, 'Single', 'Jaipur', 'Rajasthan', 'General', '2023-07-24', 3, 'MBA HR', 'O+', 'Office', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('270745', 'Vikram Rao', 'Project Manager', 'Operations', 96000, 'vikramrao1@company.in', '9876501017', 'Male', 38, 'Married', 'Hyderabad', 'Telangana', 'Morning', '2019-04-15', 14, 'MBA', 'B+', 'Office', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('280533', 'Priya Mehta', 'System Administrator', 'IT', 62000, 'priyamehta1@company.in', '9876501018', 'Female', 30, 'Married', 'Bhopal', 'Madhya Pradesh', 'Night', '2021-09-13', 7, 'BCA', 'A-', 'Hybrid', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('290874', 'Arjun Singh', 'Cyber Security Analyst', 'Security', 88000, 'arjunsingh1@company.in', '9876501019', 'Male', 31, 'Married', 'Delhi', 'Delhi', 'Night', '2020-06-22', 9, 'M.Tech Cyber Security', 'O+', 'Office', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('300421', 'Divya Rao', 'Operations Executive', 'Operations', 51000, 'divyarao1@company.in', '9876501020', 'Female', 28, 'Single', 'Visakhapatnam', 'Andhra Pradesh', 'General', '2022-12-19', 4, 'MBA', 'B+', 'Hybrid', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('310245', 'Mohit Jain', 'Database Administrator', 'IT', 76000, 'mohitjain1@company.in', '9876501021', 'Male', 35, 'Married', 'Pune', 'Maharashtra', 'Morning', '2020-08-18', 11, 'MCA', 'A+', 'Office', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('320654', 'Aishwarya Nair', 'Graphic Designer', 'Design', 47000, 'aishwaryanair1@company.in', '9876501022', 'Female', 24, 'Single', 'Thiruvananthapuram', 'Kerala', 'General', '2024-03-04', 2, 'BFA', 'O+', 'WFH', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('330145', 'Manoj Kumar', 'Network Engineer', 'IT', 65000, 'manojkumar1@company.in', '9876501023', 'Male', 33, 'Married', 'Lucknow', 'Uttar Pradesh', 'Night', '2021-05-17', 8, 'B.Tech ECE', 'B-', 'Hybrid', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('340789', 'Shreya Kapoor', 'Legal Advisor', 'Legal', 72000, 'shreyakapoor1@company.in', '9876501024', 'Female', 34, 'Married', 'Mumbai', 'Maharashtra', 'General', '2020-10-29', 9, 'LLB', 'AB+', 'Office', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('350236', 'Tarun Reddy', 'Mobile App Developer', 'IT', 70000, 'tarunreddy1@company.in', '9876501025', 'Male', 27, 'Single', 'Hyderabad', 'Telangana', 'Morning', '2022-02-28', 5, 'B.Tech CSE', 'O+', 'Hybrid', 'Active', NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `employee_family_details`
--

CREATE TABLE `employee_family_details` (
  `family_id` int(11) NOT NULL,
  `employee_id` varchar(10) DEFAULT NULL,
  `father_name` varchar(100) DEFAULT NULL,
  `mother_name` varchar(100) DEFAULT NULL,
  `spouse_name` varchar(100) DEFAULT NULL,
  `children_count` int(11) DEFAULT 0,
  `child1_name` varchar(100) DEFAULT NULL,
  `child2_name` varchar(100) DEFAULT NULL,
  `siblings` text DEFAULT NULL,
  `emergency_contact` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `aadhaar_number` varchar(20) DEFAULT NULL,
  `pan_number` varchar(20) DEFAULT NULL,
  `blood_group` varchar(10) DEFAULT NULL,
  `marital_status` varchar(20) DEFAULT NULL,
  `proof_document` varchar(255) DEFAULT NULL,
  `request_status` varchar(20) DEFAULT 'Pending',
  `approved_by` varchar(10) DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `employee_registration_requests`
--

CREATE TABLE `employee_registration_requests` (
  `request_id` int(11) NOT NULL,
  `hr_id` varchar(20) DEFAULT NULL,
  `employee_id` varchar(20) DEFAULT NULL,
  `employee_name` varchar(100) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `designation` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `qualification` varchar(100) DEFAULT NULL,
  `work_mode` varchar(50) DEFAULT NULL,
  `salary` decimal(10,2) DEFAULT NULL,
  `document_file` varchar(255) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'Pending',
  `approved_by` varchar(20) DEFAULT NULL,
  `request_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employee_registration_requests`
--

INSERT INTO `employee_registration_requests` (`request_id`, `hr_id`, `employee_id`, `employee_name`, `department`, `designation`, `email`, `phone`, `gender`, `age`, `city`, `state`, `qualification`, `work_mode`, `salary`, `document_file`, `status`, `approved_by`, `request_date`) VALUES
(1, '51001', NULL, 'Lucky', 'IT', 'software', 'qewci@gamil.com', '1234567890', NULL, NULL, NULL, NULL, 'b.tech', NULL, 900000.00, 'gckh.pdf', 'Approved', '81000003', '2026-06-07 07:47:02'),
(2, '51007', NULL, 'QWER', 'TYU', 'ASD', 'ASD@gmil.com', '123', NULL, NULL, NULL, NULL, 'b.tech', NULL, 900000.00, 'gckh.pdf', 'Rejected', '81000003', '2026-06-07 07:57:35');

-- --------------------------------------------------------

--
-- Table structure for table `hr_data`
--

CREATE TABLE `hr_data` (
  `admin_id` varchar(6) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `designation` varchar(100) NOT NULL,
  `department` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `gender` varchar(10) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `state` varchar(50) DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `experience_years` int(11) DEFAULT NULL,
  `qualification` varchar(100) DEFAULT NULL,
  `work_shift` varchar(30) DEFAULT NULL,
  `role_type` varchar(50) DEFAULT NULL,
  `access_level` varchar(30) DEFAULT NULL,
  `salary` int(11) DEFAULT NULL,
  `status` varchar(20) DEFAULT NULL,
  `password` varchar(100) NOT NULL,
  `profile_photo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hr_data`
--

INSERT INTO `hr_data` (`admin_id`, `full_name`, `designation`, `department`, `email`, `phone`, `gender`, `age`, `city`, `state`, `joining_date`, `experience_years`, `qualification`, `work_shift`, `role_type`, `access_level`, `salary`, `status`, `password`, `profile_photo`, `created_at`) VALUES
('51001', 'Rajesh Kumar', 'HR Admin', 'Administration', 'rajesh.kumar@company.in', '9887001001', 'Male', 40, 'Hyderabad', 'Telangana', '2018-04-12', 15, 'MBA HR', 'General', 'Super Admin', 'High', 95000, 'Active', 'ADM51001@', 'profiles/51001.jpg', '2026-05-27 07:52:41'),
('51002', 'Sneha Reddy', 'Operations Admin', 'Operations', 'sneha.reddy@company.in', '9887001002', 'Female', 36, 'Bangalore', 'Karnataka', '2019-06-18', 12, 'MBA Operations', 'Morning', 'Admin', 'High', 92000, 'Active', 'ADM51002@', 'profiles/51002.jpg', '2026-05-27 07:52:41'),
('51003', 'Arvind Sharma', 'IT Admin', 'IT', 'arvind.sharma@company.in', '9887001003', 'Male', 38, 'Pune', 'Maharashtra', '2017-08-21', 14, 'M.Tech CSE', 'Morning', 'System Admin', 'High', 105000, 'Active', 'ADM51003@', 'profiles/51003.jpg', '2026-05-27 07:52:41'),
('51004', 'Priyanka Nair', 'Finance Admin', 'Finance', 'priyanka.nair@company.in', '9887001004', 'Female', 35, 'Chennai', 'Tamil Nadu', '2020-01-15', 11, 'MBA Finance', 'General', 'Finance Admin', 'Medium', 98000, 'Active', 'ADM51004@', 'profiles/51004.jpg', '2026-05-27 07:52:41'),
('51005', 'Vamsi Krishna', 'Security Admin', 'Security', 'vamsi.krishna.admin@company.in', '9887001005', 'Male', 41, 'Hyderabad', 'Telangana', '2016-03-10', 17, 'B.Tech Cyber Security', 'Night', 'Security Admin', 'High', 110000, 'Active', 'ADM51005@', 'profiles/51005.jpg', '2026-05-27 07:52:41'),
('51006', 'Keerthana Rao', 'HR Manager', 'HR', 'keerthana.rao@company.in', '9887001006', 'Female', 34, 'Visakhapatnam', 'Andhra Pradesh', '2019-09-14', 10, 'MBA HR', 'General', 'HR Admin', 'Medium', 97000, 'Active', 'ADM51006@', 'profiles/51006.jpg', '2026-05-27 07:52:41'),
('51007', 'Manoj Verma', 'System Administrator', 'IT', 'manoj.verma.admin@company.in', '9887001007', 'Male', 39, 'Delhi', 'Delhi', '2018-07-28', 13, 'MCA', 'Morning', 'Technical Admin', 'High', 102000, 'Active', 'ADM51007@', 'profiles/51007.jpg', '2026-05-27 07:52:41'),
('51008', 'Bhavana Kapoor', 'Admin Executive', 'Administration', 'bhavana.kapoor.admin@company.in', '9887001008', 'Female', 33, 'Mumbai', 'Maharashtra', '2021-02-11', 9, 'MBA', 'General', 'Admin Executive', 'Medium', 88000, 'Active', 'ADM51008@', 'profiles/51008.jpg', '2026-05-27 07:52:41'),
('51009', 'Rohit Mehta', 'Database Admin', 'IT', 'rohit.mehta@company.in', '9887001009', 'Male', 42, 'Noida', 'Uttar Pradesh', '2015-11-05', 18, 'M.Tech IT', 'Night', 'Database Admin', 'High', 115000, 'Active', 'ADM51009@', 'profiles/51009.jpg', '2026-05-27 07:52:41'),
('51010', 'Lavanya Sharma', 'Corporate Admin', 'Administration', 'lavanya.sharma@company.in', '9887001010', 'Female', 37, 'Bangalore', 'Karnataka', '2019-05-20', 12, 'MBA', 'General', 'Corporate Admin', 'Medium', 93000, 'Active', 'ADM51010@', 'profiles/51010.jpg', '2026-05-27 07:52:41'),
('51090', 'vijay', 'IT', 'cse', 'vijay@gmail.com', '2345678900', 'Male', 25, 'vskp', 'ap', NULL, NULL, 'Dergee', 'Morning', NULL, NULL, 500000, 'Active', '', NULL, '2026-06-07 11:55:21');

-- --------------------------------------------------------

--
-- Table structure for table `hr_profile_requests`
--

CREATE TABLE `hr_profile_requests` (
  `request_id` int(11) NOT NULL,
  `hr_id` varchar(10) DEFAULT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `department` varchar(50) DEFAULT NULL,
  `designation` varchar(50) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `state` varchar(50) DEFAULT NULL,
  `qualification` varchar(100) DEFAULT NULL,
  `proof_document` varchar(255) DEFAULT NULL,
  `request_status` varchar(20) DEFAULT 'Pending',
  `approved_by` varchar(10) DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hr_profile_requests`
--

INSERT INTO `hr_profile_requests` (`request_id`, `hr_id`, `full_name`, `email`, `phone`, `department`, `designation`, `city`, `state`, `qualification`, `proof_document`, `request_status`, `approved_by`, `approved_at`, `created_at`) VALUES
(1, '', '', NULL, '', '', '', '', '', '', NULL, 'Pending', NULL, NULL, '2026-06-02 16:53:17'),
(2, '', '', NULL, '2345678901', '', '', '', '', '', NULL, 'Pending', NULL, NULL, '2026-06-02 16:56:13'),
(3, '', '', NULL, '2345678901', '', '', '', '', '', NULL, 'Pending', NULL, NULL, '2026-06-02 17:04:40'),
(4, '', '', NULL, '', '', '', '', '', '', NULL, 'Pending', NULL, NULL, '2026-06-02 17:11:00'),
(5, '', '', NULL, '2345678901', '', '', '', '', '', NULL, 'Pending', NULL, NULL, '2026-06-02 17:43:24');

-- --------------------------------------------------------

--
-- Table structure for table `leave_requests`
--

CREATE TABLE `leave_requests` (
  `leave_id` int(11) NOT NULL,
  `employee_id` varchar(20) DEFAULT NULL,
  `employee_name` varchar(100) DEFAULT NULL,
  `leave_reason` text DEFAULT NULL,
  `from_date` date DEFAULT NULL,
  `to_date` date DEFAULT NULL,
  `leave_mail` text DEFAULT NULL,
  `status` varchar(20) DEFAULT 'Pending',
  `approved_by` varchar(20) DEFAULT NULL,
  `request_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `approved_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `leave_requests`
--

INSERT INTO `leave_requests` (`leave_id`, `employee_id`, `employee_name`, `leave_reason`, `from_date`, `to_date`, `leave_mail`, `status`, `approved_by`, `request_date`, `approved_date`) VALUES
(1, '100001', '', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', '2026-06-04', '2026-06-11', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', 'Approved', NULL, '2026-06-01 07:09:24', NULL),
(2, '100001', '', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', '2026-06-04', '2026-06-19', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', 'Approved', NULL, '2026-06-01 07:09:48', NULL),
(3, '100001', '', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', '2026-06-18', '2026-06-26', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', 'Approved', NULL, '2026-06-01 07:48:47', NULL),
(4, '100001', '', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', '2026-06-12', '2026-06-24', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', 'Approved', NULL, '2026-06-01 07:52:53', NULL),
(5, '100001', '', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', '2026-06-12', '2026-06-25', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', 'Approved', NULL, '2026-06-01 07:53:27', NULL),
(6, '100003', '', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', '2026-06-12', '2026-06-24', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', 'Approved', NULL, '2026-06-01 07:59:48', NULL),
(7, '100003', '', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', '2026-06-04', '2026-06-06', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', 'Approved', NULL, '2026-06-01 08:02:09', NULL),
(8, '100003', '', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', '2026-06-12', '2026-06-13', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', 'Approved', NULL, '2026-06-01 08:23:25', NULL),
(9, '100003', '', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', '2026-06-05', '2026-06-06', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', 'Approved', NULL, '2026-06-01 08:40:37', NULL),
(10, '100001', '', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', '2026-06-05', '2026-06-11', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', 'Approved', NULL, '2026-06-02 07:38:30', NULL),
(11, '100001', '', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', '2026-06-05', '2026-06-19', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', 'Approved', '51003', '2026-06-02 12:56:59', NULL),
(12, '100001', '', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', '2026-06-05', '2026-06-17', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', 'Approved', '51003', '2026-06-02 12:57:29', NULL),
(13, '100001', '', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', '2026-06-06', '2026-06-13', '\r\nRespected HR,\r\n\r\nI request leave due to personal reasons.\r\n\r\nKindly approve my request.\r\n\r\nThank You.\r\n\r\n', 'Approved', '51001', '2026-06-02 18:01:47', NULL),
(14, '100001', '', 'fever', '2026-06-05', '2026-06-06', '\r\nSubject: Request for Leave / Work From Home Approval\r\n\r\nTo,\r\nThe HR Department,\r\n\r\nRespected Sir/Madam,\r\n\r\nI hope you are doing well. I would like to inform you that due to unavoidable and unforeseen circumstances, \r\nI may not be able to attend the office physically from [FROM DATE] to [TO DATE]. In this regard, I kindly request you to \r\nconsider granting me leave or permitting me to work from home for the mentioned day.\r\n\r\nI assure you that I will stay connected through all official communication channels and will complete my \r\nassigned responsibilities without affecting the workflow or team activities. Any pending tasks will be handled \r\nresponsibly and updated on time.\r\n\r\nI sincerely apologize for any inconvenience caused due to this situation and request your kind understanding \r\nand support. I would be grateful if you could approve my request.\r\n\r\nThank you for your consideration.\r\n\r\nYours sincerely,\r\n[Your Name]\r\n[Employee ID]\r\n[Department / Designation]\r\n\r\n', 'Approved', '51001', '2026-06-03 12:27:16', NULL),
(15, '100001', '', 'I want sick leave for two days', '2026-06-06', '2026-06-03', 'To,\r\nThe HR Department,\r\n\r\nRespected Sir/Madam,\r\n\r\nI am writing to inform you that I am suffering from health issues and have been advised to take rest. Due to my medical condition, I will not be able to attend work/college for the next few days.\r\n\r\nKindly grant me sick leave from June 3, 2026 to June 5, 2026. I will resume my duties once my health improves.\r\n\r\nI request you to approve my leave application.\r\n\r\nThank you for your understanding.\r\n\r\nYours sincerely,\r\nID:100001\r\nRahul kumar', 'Approved', '51001', '2026-06-05 08:24:25', NULL),
(16, '100003', '', 'Subject: Application for Sick Leave', '2026-06-10', '2026-06-19', '\r\nTo,\r\nThe HR Department,\r\nRespected Sir/Madam,\r\nI am writing to inform you that I am suffering from health issues and have been advised to take rest. Due to my medical condition, I will not be able to attend work/college for the next few days.\r\nKindly grant me sick leave from June 3, 2026 to June 5, 2026. I will resume my duties once my health improves.\r\nI request you to approve my leave application.\r\nThank you for your understanding.\r\nYours sincerely,\r\nid:100003\r\nVarun raddy', 'Approved', '51001', '2026-06-05 08:30:34', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `login_credentials`
--

CREATE TABLE `login_credentials` (
  `employee_id` varchar(10) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `login_credentials`
--

INSERT INTO `login_credentials` (`employee_id`, `password`) VALUES
('100001', 'EMP100001@'),
('100002', 'EMP100002@'),
('100003', 'EMP100003@'),
('100004', 'EMP100004@'),
('100005', 'EMP100005@'),
('100006', 'EMP100006@'),
('100007', 'EMP100007@'),
('100008', 'EMP100008@'),
('100009', 'EMP100009@'),
('100010', 'EMP100010@'),
('100011', 'EMP100011@'),
('100012', 'EMP100012@'),
('100013', 'EMP100013@'),
('100014', 'EMP100014@'),
('100015', 'EMP100015@'),
('100016', 'EMP100016@'),
('100017', 'EMP100017@'),
('100018', 'EMP100018@'),
('100019', 'EMP100019@'),
('100020', 'EMP100020@'),
('100143', 'EMP100143@'),
('110066', 'EMP110066@'),
('120034', 'EMP120034@'),
('130098', 'EMP130098@'),
('140021', 'EMP140021@'),
('150876', 'EMP150876@'),
('160455', 'EMP160455@'),
('170032', 'EMP170032@'),
('180654', 'EMP180654@'),
('190443', 'EMP190443@'),
('200145', 'EMP200145@'),
('210764', 'EMP210764@'),
('220398', 'EMP220398@'),
('230145', 'EMP230145@'),
('240882', 'EMP240882@'),
('250614', 'EMP250614@'),
('260119', 'EMP260119@'),
('270745', 'EMP270745@'),
('280533', 'EMP280533@'),
('290874', 'EMP290874@'),
('300421', 'EMP300421@'),
('310245', 'EMP310245@'),
('320654', 'EMP320654@'),
('330145', 'EMP330145@'),
('340789', 'EMP340789@'),
('350236', 'EMP350236@'),
('360912', 'EMP360912@'),
('371245', 'EMP371245@'),
('389654', 'EMP389654@'),
('401276', 'EMP401276@'),
('420987', 'EMP420987@'),
('431098', 'EMP431098@'),
('442310', 'EMP442310@'),
('453901', 'EMP453901@'),
('464782', 'EMP464782@'),
('475620', 'EMP475620@'),
('486532', 'EMP486532@'),
('497861', 'EMP497861@'),
('508214', 'EMP508214@'),
('51001', 'ADM51001@'),
('51002', 'ADM51002@'),
('51003', 'ADM51003@'),
('51004', 'ADM51004@'),
('51005', 'ADM51005@'),
('51006', 'ADM51006@'),
('51007', 'ADM51007@'),
('51008', 'ADM51008@'),
('51009', 'ADM51009@'),
('51010', 'ADM51010@'),
('51090', 'HR51090@'),
('519743', 'EMP519743@'),
('520186', 'EMP520186@'),
('531902', 'EMP531902@'),
('542671', 'EMP542671@'),
('553098', 'EMP553098@'),
('564720', 'EMP564720@'),
('575310', 'EMP575310@'),
('586421', 'EMP586421@'),
('597302', 'EMP597302@'),
('608715', 'EMP608715@'),
('619843', 'EMP619843@'),
('620954', 'EMP620954@'),
('631278', 'EMP631278@'),
('642590', 'EMP642590@'),
('653741', 'EMP653741@'),
('664182', 'EMP664182@'),
('675903', 'EMP675903@'),
('81000001', 'ADM81000001@'),
('81000002', 'ADM81000002@'),
('81000003', 'ADM81000003@'),
('81000004', 'ADM81000004@'),
('81000005', 'ADM81000005@');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `notification_id` int(11) NOT NULL,
  `user_id` varchar(10) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `status` varchar(20) DEFAULT 'Unread',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `profile_update_requests`
--

CREATE TABLE `profile_update_requests` (
  `request_id` int(11) NOT NULL,
  `employee_id` varchar(20) DEFAULT NULL,
  `employee_name` varchar(100) DEFAULT NULL,
  `field_name` varchar(100) DEFAULT NULL,
  `old_value` text DEFAULT NULL,
  `new_value` text DEFAULT NULL,
  `uploaded_file` varchar(255) DEFAULT NULL,
  `request_status` varchar(20) DEFAULT NULL,
  `approved_by` varchar(20) DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `profile_update_requests`
--

INSERT INTO `profile_update_requests` (`request_id`, `employee_id`, `employee_name`, `field_name`, `old_value`, `new_value`, `uploaded_file`, `request_status`, `approved_by`, `approved_at`, `created_at`) VALUES
(1, '100019', 'Harish Yadav', 'father_name', 'Not Added', 'hello mr', 'gckh.pdf', 'Approved', NULL, NULL, '2026-06-03 10:23:32'),
(2, '100019', 'Harish Yadav', 'father_name', 'Not Added', 'Mr Hello', 'gckh.pdf', 'Approved', NULL, NULL, '2026-06-03 10:25:30'),
(3, '100003', 'Varun Reddy', 'father_name', 'Not Added', 'MR Hello', 'gckh.pdf', 'Approved', NULL, NULL, '2026-06-05 08:31:22');

-- --------------------------------------------------------

--
-- Table structure for table `uploaded_documents`
--

CREATE TABLE `uploaded_documents` (
  `document_id` int(11) NOT NULL,
  `employee_id` varchar(10) DEFAULT NULL,
  `employee_role` varchar(20) DEFAULT NULL,
  `file_name` varchar(255) DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`log_id`);

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `phone` (`phone`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`employee_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `employee_family_details`
--
ALTER TABLE `employee_family_details`
  ADD PRIMARY KEY (`family_id`);

--
-- Indexes for table `employee_registration_requests`
--
ALTER TABLE `employee_registration_requests`
  ADD PRIMARY KEY (`request_id`);

--
-- Indexes for table `hr_data`
--
ALTER TABLE `hr_data`
  ADD PRIMARY KEY (`admin_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `phone` (`phone`);

--
-- Indexes for table `hr_profile_requests`
--
ALTER TABLE `hr_profile_requests`
  ADD PRIMARY KEY (`request_id`);

--
-- Indexes for table `leave_requests`
--
ALTER TABLE `leave_requests`
  ADD PRIMARY KEY (`leave_id`);

--
-- Indexes for table `login_credentials`
--
ALTER TABLE `login_credentials`
  ADD PRIMARY KEY (`employee_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`notification_id`);

--
-- Indexes for table `profile_update_requests`
--
ALTER TABLE `profile_update_requests`
  ADD PRIMARY KEY (`request_id`);

--
-- Indexes for table `uploaded_documents`
--
ALTER TABLE `uploaded_documents`
  ADD PRIMARY KEY (`document_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employee_family_details`
--
ALTER TABLE `employee_family_details`
  MODIFY `family_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `employee_registration_requests`
--
ALTER TABLE `employee_registration_requests`
  MODIFY `request_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `hr_profile_requests`
--
ALTER TABLE `hr_profile_requests`
  MODIFY `request_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `leave_requests`
--
ALTER TABLE `leave_requests`
  MODIFY `leave_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `notification_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `profile_update_requests`
--
ALTER TABLE `profile_update_requests`
  MODIFY `request_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `uploaded_documents`
--
ALTER TABLE `uploaded_documents`
  MODIFY `document_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `login_credentials` (`employee_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
