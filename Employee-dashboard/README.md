# Employee Management Dashboard

A web-based Employee Management Dashboard built with PHP, MySQL, HTML, CSS, and JavaScript. The application provides separate login flows and dashboard interfaces for employees, HR personnel, and administrators, with employee information management and approval workflows.

## Project Overview

The system is designed to centralize employee-related information and selected HR operations in one portal. Users sign in with an employee, HR, or administrator ID and are redirected to the dashboard associated with their account type.

## Technology Stack

- **Frontend:** HTML, CSS, JavaScript
- **Backend:** PHP
- **Database:** MySQL / MariaDB
- **Database access:** PHP MySQLi
- **UI icons:** Font Awesome (loaded through CDN)
- **Login verification:** Google reCAPTCHA integration

## Main Features

### Role-based login
- Login using an ID and password.
- The login handler checks the account against the credentials table.
- After successful authentication, the application checks whether the account belongs to an employee, HR user, or administrator and redirects to the corresponding dashboard.
- Includes a password visibility toggle, CAPTCHA verification, and logout/session handling.

### Employee dashboard
- Provides an employee-facing dashboard.
- Supports viewing employee information and submitting profile update requests.
- Supports uploading a supporting document with a profile request.
- Includes leave-related functionality in the project source.

### HR dashboard and workflows
- Provides a separate HR dashboard.
- Includes an employee registration request form that collects employee details and an uploaded document.
- Allows HR-related profile information and employee requests to be handled through the portal.

### Administrator dashboard
- Provides a separate administrator interface.
- Supports creating employee, HR, and administrator accounts.
- Checks whether an ID already exists before creating a new account.
- Displays employee registration requests and provides approve/reject actions.
- Includes leave request review and status history/search functionality in the dashboard source.

### Leave and profile approval
- Leave requests can be reviewed and marked as **Approved** or **Rejected**.
- Profile changes are submitted as requests rather than directly changing selected employee details.
- Request records store the old value, proposed new value, uploaded supporting document, and request status.

## Database

The included SQL file is named `employee_dashboard.sql`. It creates the `employee_dashboard` database schema and includes tables for:

- `employees`
- `admins`
- `hr_data`
- `login_credentials`
- `leave_requests`
- `employee_registration_requests`
- `profile_update_requests`
- `hr_profile_requests`
- `employee_family_details`
- `uploaded_documents`
- `notifications`
- `activity_logs`

The SQL dump also contains sample records for demonstration and local testing. Review and replace sample data before using the application in any real environment.

## Run Locally

This project requires a PHP and MySQL/MariaDB environment, such as XAMPP.

1. Install and start Apache and MySQL using XAMPP (or an equivalent PHP/MySQL environment).
2. Copy the project folder into the web server's document root (for XAMPP, usually `htdocs`).
3. Open phpMyAdmin and import `employee_dashboard.sql`.
4. Check `db.php` and update the database host, username, password, and database name to match your local setup.
5. Configure Google reCAPTCHA with your own site key and secret key. Do not publish secret keys in a public repository.
6. Open the login page through the local web server, for example: `http://localhost/Employee-dashboard/login.html`.

## Project Structure

```text
Employee-dashboard/
├── admin_dashboard.php
├── check_id.php
├── contact.html
├── dashboard.css
├── dashboard.php
├── db.php
├── employee_dashboard.sql
├── hr_dashboard.css
├── hr_dashboard.php
├── leave.php
├── login.html
├── login.js
├── login.php
├── logout.php
├── profile_request.php
├── style.css
└── uploads/
```

## Important Notes

- This repository contains the application source code and database dump; it is not a hosted/live deployment. Run it in a configured PHP/MySQL environment to use the application.
- The database dump contains sample employee, HR, and administrator records. Do not use real employee information in a public repository.
- Before making the repository public, remove or anonymize personal data and uploaded documents, and ensure that passwords, database credentials, CAPTCHA secrets, and other private configuration values are not committed.
- The current source should be reviewed and security-hardened before production use. In particular, use password hashing, prepared SQL statements, secure upload validation, and server-side authorization checks for sensitive actions.

## Author

**Satya Vardhan**  
GitHub: [SatyaVardhan2006](https://github.com/SatyaVardhan2006)
