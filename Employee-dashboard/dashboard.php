<?php

session_start();

include("db.php");

/* CHECK LOGIN */

if(!isset($_SESSION['employee_id'])){

    header("Location: login.html");
    exit();
}

$employee_id = $_SESSION['employee_id'];

/* FETCH EMPLOYEE DETAILS */

$sql = "SELECT * FROM employees
WHERE employee_id='$employee_id'";

$result = mysqli_query($conn,$sql);

$row = mysqli_fetch_assoc($result);


/* =========================================
   PROFILE UPDATE REQUEST
========================================= */

if(isset($_POST['submit_edit_request'])){

    $employee_id =
    $_POST['employee_id'];

    $employee_name =
    $_POST['employee_name'];

    /* NEW VALUES */

    $new_phone =
    $_POST['new_phone'];

    $new_city =
    $_POST['new_city'];

    $new_state =
    $_POST['new_state'];

    /* FILE UPLOAD */

    $file_name =
    $_FILES['proof_document']['name'];

    $tmp_name =
    $_FILES['proof_document']['tmp_name'];

    $folder =
    "uploads/".$file_name;

    move_uploaded_file(
        $tmp_name,
        $folder
    );

    /* INSERT PHONE REQUEST */

    if($new_phone != $row['phone']){

        $insert_phone = "

        INSERT INTO profile_update_requests
        (
        employee_id,
        employee_name,
        field_name,
        old_value,
        new_value,
        uploaded_file,
        request_status
        )

        VALUES
        (
        '$employee_id',
        '$employee_name',
        'phone',
        '".$row['phone']."',
        '$new_phone',
        '$file_name',
        'Pending'
        )

        ";

        mysqli_query($conn,$insert_phone);
    }

    /* INSERT CITY REQUEST */

    if($new_city != $row['city']){

        $insert_city = "

        INSERT INTO profile_update_requests
        (
        employee_id,
        employee_name,
        field_name,
        old_value,
        new_value,
        uploaded_file,
        request_status
        )

        VALUES
        (
        '$employee_id',
        '$employee_name',
        'city',
        '".$row['city']."',
        '$new_city',
        '$file_name',
        'Pending'
        )

        ";

        mysqli_query($conn,$insert_city);
    }

    /* INSERT STATE REQUEST */

    if($new_state != $row['state']){

        $insert_state = "

        INSERT INTO profile_update_requests
        (
        employee_id,
        employee_name,
        field_name,
        old_value,
        new_value,
        uploaded_file,
        request_status
        )

        VALUES
        (
        '$employee_id',
        '$employee_name',
        'state',
        '".$row['state']."',
        '$new_state',
        '$file_name',
        'Pending'
        )

        ";

        mysqli_query($conn,$insert_state);
    }

    echo "

    <script>

    alert(
    'Profile Update Request Sent to HR'
    );

    window.location.href='dashboard.php';

    </script>

    ";

    exit();
}


/* =========================================
   LEAVE REQUEST
========================================= */

if(isset($_POST['submit_leave'])){

    $employee_id =
    $_SESSION['employee_id'];

    $employee_name =
    $_SESSION['name'];

    $leave_type =
    $_POST['leave_type'];

    $from_date =
    $_POST['from_date'];

    $to_date =
    $_POST['to_date'];

    $reason =
    $_POST['reason'];

    $ai_generated_mail =
    $_POST['ai_generated_mail'];

    $insert = "

    INSERT INTO leave_requests
    (
    employee_id,
    employee_name,
    leave_reason,
    from_date,
    to_date,
    leave_mail,
    status
    )

    VALUES
    (
    '$employee_id',
    '$employee_name',
    '$reason',
    '$from_date',
    '$to_date',
    '$ai_generated_mail',
    'Pending'
    )

    ";

    mysqli_query($conn,$insert);

    echo "

    <script>

    sessionStorage.setItem(
    'leaveSuccess',
    'true'
    );

    window.location.href='dashboard.php';

    </script>

    ";

    exit();
}

?>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<title>Employee Dashboard</title>

<link rel="stylesheet"
href="dashboard.css">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

</head>

<body>


<!-- ================= TOPBAR ================= -->

<header class="topbar">

    <div class="top-left">

        <img src="image.png"
        class="logo">

        <h2>EMPLOYEE PORTAL</h2>

    </div>

    <div class="top-right">

        <p id="sessionTimer">

            Session : 9m : 50s

        </p>

        <i class="fa-regular fa-bell"></i>


        <!-- PROFILE MENU -->

        <div class="profile-menu">

            <img src="profile.png"
            class="profile-pic"
            onclick="toggleMenu()">

            <div class="dropdown-menu"
            id="dropdownMenu">

                <div class="dropdown-header">

                    <?php echo htmlspecialchars($row['name']); ?>

                </div>

                <a href="#">

                    Change Password

                </a>

                <a href="logout.php">

                    Logout

                </a>

            </div>

        </div>

    </div>

</header>



<!-- ================= MAIN ================= -->

<div class="main-container">


<!-- ================= SIDEBAR ================= -->

<aside class="sidebar">


<!-- PROFILE -->

<div class="profile-section">

    <img src="profile.png"
    class="profile-img">

    <h3>

        <?php echo htmlspecialchars($row['name']); ?>

    </h3>

    <p>

        <?php echo htmlspecialchars($row['designation']); ?>

    </p>

    <span>

        ID :
        <?php echo htmlspecialchars($row['employee_id']); ?>

    </span>

</div>



<!-- MENU -->

<ul class="menu">

<li class="menu-item active"
data-target="dashboard-section">

<i class="fa-solid fa-table-columns"></i>

Dashboard

</li>


<li class="menu-item"
data-target="personal-section">

<i class="fa-regular fa-user"></i>

Personal Details

</li>


<li class="menu-item"
data-target="attendance-section">

<i class="fa-regular fa-calendar-check"></i>

Attendance Tracker

</li>


<li class="menu-item"
data-target="leave-section">

<i class="fa-regular fa-note-sticky"></i>

Leave Management

</li>


<li class="menu-item"
data-target="pending-section">

<i class="fa-solid fa-list-check"></i>

Pending Works

</li>


<li class="menu-item"
data-target="timesheet-section">

<i class="fa-regular fa-clock"></i>

Timesheet Approvals

</li>


<li class="menu-item"
data-target="shift-section">

<i class="fa-solid fa-business-time"></i>

Shift Scheduling

</li>


<li class="menu-item"
data-target="expense-section">

<i class="fa-solid fa-wallet"></i>

Expense & Reimbursement

</li>


<li class="menu-item"
data-target="safety-section">

<i class="fa-solid fa-shield"></i>

Compliance and Safety

</li>


<li class="menu-item"
data-target="resource-section">

<i class="fa-solid fa-book"></i>

Resource Booking

</li>


<li class="menu-item"
data-target="system-section">

<i class="fa-solid fa-gear"></i>

System Controls

</li>

</ul>



<!-- LOGOUT -->

<a href="logout.php"
class="logout-btn">

<i class="fa-solid fa-right-from-bracket"></i>

Logout

</a>

</aside>



<!-- ================= CONTENT ================= -->

<div class="content">


<!-- ================= DASHBOARD HOME ================= -->

<div class="dashboard-section"
id="dashboard-section">

<div class="dashboard-grid">


<div class="card dashboard-home-card"
onclick="openSection('personal-section')">

<i class="fa-regular fa-user"></i>

<h3>Personal Details</h3>

<p>Employee profile details</p>

</div>


<div class="card dashboard-home-card"
onclick="openSection('attendance-section')">

<i class="fa-regular fa-calendar-check"></i>

<h3>Attendance Tracker</h3>

<p>Track attendance records</p>

</div>


<div class="card dashboard-home-card"
onclick="openSection('leave-section')">

<i class="fa-regular fa-note-sticky"></i>

<h3>Leave Management</h3>

<p>Manage leave applications</p>

</div>


<div class="card dashboard-home-card"
onclick="openSection('pending-section')">

<i class="fa-solid fa-list-check"></i>

<h3>Pending Works</h3>

<p>View pending tasks</p>

</div>


<div class="card dashboard-home-card"
onclick="openSection('timesheet-section')">

<i class="fa-regular fa-clock"></i>

<h3>Timesheet Approvals</h3>

<p>Manage timesheet approvals</p>

</div>


<div class="card dashboard-home-card"
onclick="openSection('shift-section')">

<i class="fa-solid fa-business-time"></i>

<h3>Shift Scheduling</h3>

<p>View shift schedule</p>

</div>


<div class="card dashboard-home-card"
onclick="openSection('expense-section')">

<i class="fa-solid fa-wallet"></i>

<h3>Expense & Reimbursement</h3>

<p>Expense management</p>

</div>


<div class="card dashboard-home-card"
onclick="openSection('safety-section')">

<i class="fa-solid fa-shield"></i>

<h3>Compliance & Safety</h3>

<p>Safety compliance records</p>

</div>


<div class="card dashboard-home-card"
onclick="openSection('resource-section')">

<i class="fa-solid fa-book"></i>

<h3>Resource Booking</h3>

<p>Manage bookings</p>

</div>


<div class="card dashboard-home-card"
onclick="openSection('system-section')">

<i class="fa-solid fa-gear"></i>

<h3>System Controls</h3>

<p>System management</p>

</div>

</div>

</div>



<!-- ================= PERSONAL ================= -->

<div class="profile-card dashboard-section"
id="personal-section">

<button class="back-btn"
onclick="goDashboard()">

← Back to Dashboard

</button>

<h2>Personal Details</h2>


<!-- ACTION BUTTONS -->

<div class="action-buttons">

<button class="action-btn"
onclick="openAddModal()">

<i class="fa-solid fa-plus"></i>

Add Details

</button>


<button class="action-btn"
onclick="openEditModal()">

<i class="fa-solid fa-pen"></i>

Edit Request

</button>


<label class="action-btn"
for="documentInput">

<i class="fa-solid fa-upload"></i>

Upload Document

</label>

<input type="file"
id="documentInput"
style="display:none;">

</div>

<?php

$request_query = "

SELECT request_status

FROM profile_update_requests

WHERE employee_id='$employee_id'

AND request_status='Pending'

LIMIT 1

";

$request_result =
mysqli_query($conn,$request_query);

if(mysqli_num_rows($request_result) > 0){

    $request_status =
    "Pending HR Approval";

}else{

    $request_status =
    "No Request";
}

?>

<!-- REQUEST STATUS -->

<div class="request-status pending">

Request Status :
<?php echo $request_status; ?>

</div>


<!-- PROFILE GRID -->

<div class="profile-grid">

<div class="profile-box">

<label>Employee ID</label>

<p><?php echo $row['employee_id']; ?></p>

</div>

<div class="profile-box">

<label>Name</label>

<p><?php echo $row['name']; ?></p>

</div>

<div class="profile-box">

<label>Department</label>

<p><?php echo $row['department']; ?></p>

</div>

<div class="profile-box">

<label>Designation</label>

<p><?php echo $row['designation']; ?></p>

</div>

<div class="profile-box">

<label>Email</label>

<p><?php echo $row['email']; ?></p>

</div>

<div class="profile-box">

<label>Phone</label>

<p><?php echo $row['phone']; ?></p>

</div>

<div class="profile-box">

<label>Gender</label>

<p><?php echo $row['gender']; ?></p>

</div>

<div class="profile-box">

<label>Age</label>

<p><?php echo $row['age']; ?></p>

</div>

<div class="profile-box">

<label>City</label>

<p><?php echo $row['city']; ?></p>

</div>

<div class="profile-box">

<label>State</label>

<p><?php echo $row['state']; ?></p>

</div>

<div class="profile-box">

<label>Qualification</label>

<p><?php echo $row['qualification']; ?></p>

</div>

<div class="profile-box">

<label>Work Mode</label>

<p><?php echo $row['work_mode']; ?></p>

</div>


<!-- NEW FAMILY DETAILS -->

<div class="profile-box">

<label>Father Name</label>

<p>

<?php
echo !empty($row['father_name'])
? $row['father_name']
: 'Not Added';
?>

</p>

</div>


<div class="profile-box">

<label>Mother Name</label>

<p>

<?php
echo !empty($row['mother_name'])
? $row['mother_name']
: 'Not Added';
?>

</p>

</div>


<div class="profile-box">

<label>Spouse Name</label>

<p>

<?php
echo !empty($row['spouse_name'])
? $row['spouse_name']
: 'Not Added';
?>

</p>

</div>


<div class="profile-box">

<label>Children</label>

<p>

<?php
echo !empty($row['children'])
? $row['children']
: 'Not Added';
?>

</p>

</div>


<div class="profile-box">

<label>Siblings</label>

<p>

<?php
echo !empty($row['siblings'])
? $row['siblings']
: 'Not Added';
?>

</p>

</div>


<div class="profile-box">

<label>Emergency Contact</label>

<p>

<?php
echo !empty($row['emergency_contact'])
? $row['emergency_contact']
: 'Not Added';
?>

</p>

</div>


<div class="profile-box">

<label>Address</label>

<p>

<?php
echo !empty($row['address'])
? $row['address']
: 'Not Added';
?>

</p>

</div>


<div class="profile-box">

<label>Blood Group</label>

<p>

<?php
echo !empty($row['blood_group'])
? $row['blood_group']
: 'Not Added';
?>

</p>

</div>

</div>

</div>
<!-- EDIT MODAL -->

<div class="modal"
id="editModal">

<div class="modal-box">

<h2>Edit Personal Details</h2>

<form
method="POST"
action="profile_request.php"
enctype="multipart/form-data">

<input type="hidden"
name="employee_id"
value="<?php echo $employee_id; ?>">

<input type="hidden"
name="employee_name"
value="<?php echo $row['name']; ?>">

<label>Phone</label>

<input type="text"
name="new_phone"
value="<?php echo $row['phone']; ?>">

<label>City</label>

<input type="text"
name="new_city"
value="<?php echo $row['city']; ?>">

<label>State</label>

<input type="text"
name="new_state"
value="<?php echo $row['state']; ?>">

<label>Upload Proof</label>

<input type="file"
name="proof_document"
required>

<div class="modal-buttons">

<button type="submit"
name="submit_edit_request">

Submit Request

</button>

<button type="button"
onclick="closeEditModal()">

Cancel

</button>

</div>

</form>

</div>

</div>
<!-- ADD MODAL -->

<div class="modal"
id="addModal">

<div class="modal-box">

<h2>Add New Details</h2>

<form
method="POST"
action="profile_request.php"
enctype="multipart/form-data">

<input type="hidden"
name="employee_id"
value="<?php echo $employee_id; ?>">

<input type="hidden"
name="employee_name"
value="<?php echo $row['name']; ?>">

<label>Select Field</label>

<select name="field_name">

<option value="father_name">
Father Name
</option>

<option value="mother_name">
Mother Name
</option>

<option value="spouse_name">
Spouse Name
</option>

<option value="blood_group">
Blood Group
</option>

<option value="address">
Address
</option>

<option value="emergency_contact">
Emergency Contact
</option>

</select>

<label>Enter Value</label>

<input type="text"
name="new_value"
required>

<label>Upload Proof</label>

<input type="file"
name="proof_document"
required>

<div class="modal-buttons">

<button type="submit"
name="submit_add_request">

Submit Request

</button>

<button type="button"
onclick="closeAddModal()">

Cancel

</button>

</div>

</form>

</div>

</div>

<!-- ================= ATTENDANCE ================= -->

<div class="card dashboard-section"
id="attendance-section">

<button class="back-btn"
onclick="goDashboard()">

← Back to Dashboard

</button>

<h2>Attendance Tracker</h2>

</div>



<!-- ================= LEAVE ================= -->

<div class="card dashboard-section"
id="leave-section">
<button class="back-btn"
onclick="goDashboard()">

← Back to Dashboard

</button>

<h2>Leave Management</h2>

<form method="POST" 
class="leave-form"
enctype="multipart/form-data">
<div class="form-grid">

<div class="form-group">

<label>Leave Type</label>

<select name="leave_type" required>

<option value="">Select</option>

<option value="Sick Leave">Sick Leave</option>

<option value="Casual Leave">Casual Leave</option>

<option value="Emergency Leave">Emergency Leave</option>

<option value="Work From Home">Work From Home</option>

</select>

</div>


<div class="form-group">

<label>From Date</label>

<input type="date"
name="from_date"
required>

</div>


<div class="form-group">

<label>To Date</label>

<input type="date"
name="to_date"
required>

</div>


<div class="form-group full-width">

<label>Subject</label>

<textarea
name="reason"
rows="4"
required></textarea>

</div>


<div class="form-group full-width">

<label>Mail</label>

<textarea
name="ai_generated_mail"
rows="10"
required>

</textarea>

</div>

</div>


<button type="submit"
name="submit_leave"
class="action-btn">

Submit Leave Request

</button>

</form>
</div>

<!-- ================= PENDING ================= -->

<div class="card dashboard-section"
id="pending-section">

<button class="back-btn"
onclick="goDashboard()">

← Back to Dashboard

</button>

<h2>Pending Works</h2>

</div>



<!-- ================= TIMESHEET ================= -->

<div class="card dashboard-section"
id="timesheet-section">

<button class="back-btn"
onclick="goDashboard()">

← Back to Dashboard

</button>

<h2>Timesheet Approvals</h2>

</div>



<!-- ================= SHIFT ================= -->

<div class="card dashboard-section"
id="shift-section">

<button class="back-btn"
onclick="goDashboard()">

← Back to Dashboard

</button>

<h2>Shift Scheduling</h2>

</div>



<!-- ================= EXPENSE ================= -->

<div class="card dashboard-section"
id="expense-section">

<button class="back-btn"
onclick="goDashboard()">

← Back to Dashboard

</button>

<h2>Expense & Reimbursement</h2>

</div>



<!-- ================= SAFETY ================= -->

<div class="card dashboard-section"
id="safety-section">

<button class="back-btn"
onclick="goDashboard()">

← Back to Dashboard

</button>

<h2>Compliance & Safety</h2>

</div>



<!-- ================= RESOURCE ================= -->

<div class="card dashboard-section"
id="resource-section">

<button class="back-btn"
onclick="goDashboard()">

← Back to Dashboard

</button>

<h2>Resource Booking</h2>

</div>



<!-- ================= SYSTEM ================= -->

<div class="card dashboard-section"
id="system-section">

<button class="back-btn"
onclick="goDashboard()">

← Back to Dashboard

</button>

<h2>System Controls</h2>

</div>

</div>
<div id="leaveNotification">

✔ Leave Request Submitted Successfully

</div>


<!-- ================= JAVASCRIPT ================= -->

<script>

/* SESSION TIMER */

let totalSeconds = 590;

const timerElement =
document.getElementById("sessionTimer");

function updateTimer(){

    let minutes =
    Math.floor(totalSeconds / 60);

    let seconds =
    totalSeconds % 60;

    seconds =
    seconds < 10 ? "0" + seconds : seconds;

    timerElement.innerHTML =
    "Session : " + minutes + "m : " + seconds + "s";

    if(totalSeconds > 0){

        totalSeconds--;

    }

    else{

        alert("Session Expired");

        window.location.href =
        "logout.php";
    }
}

setInterval(updateTimer,1000);


/* RESET TIMER */

function resetTimer(){

    totalSeconds = 590;
}

document.onclick = resetTimer;

document.onmousemove = resetTimer;

document.onkeypress = resetTimer;

document.onscroll = resetTimer;


/* DASHBOARD NAVIGATION */

const menuItems =
document.querySelectorAll(".menu-item");

const sections =
document.querySelectorAll(".dashboard-section");


/* SHOW ONLY DASHBOARD FIRST */

sections.forEach(section => {

    section.style.display = "none";

});

document.getElementById(
"dashboard-section"
).style.display = "block";


/* SIDEBAR CLICK */

menuItems.forEach(item => {

    item.addEventListener("click", () => {

        const target =
        item.getAttribute("data-target");

        sections.forEach(section => {

            section.style.display = "none";

        });

        document.getElementById(target)
        .style.display = "block";

        menuItems.forEach(el => {

            el.classList.remove("active");

        });

        item.classList.add("active");

    });

});


/* RECTANGLE CARD CLICK */

function openSection(id){
    menuItems.forEach(item => {

    item.classList.remove("active");

    if(item.getAttribute("data-target") === id){

        item.classList.add("active");
    }
});

    sections.forEach(section => {

        section.style.display = "none";

    });

    document.getElementById(id)
    .style.display = "block";
}


/* BACK TO DASHBOARD */

function goDashboard(){

    sections.forEach(section => {

        section.style.display = "none";

    });

    document.getElementById(
    "dashboard-section"
    ).style.display = "block";


    menuItems.forEach(item => {

        item.classList.remove("active");

    });


    document.querySelector(
    '[data-target="dashboard-section"]'
    ).classList.add("active");
}

/* PROFILE DROPDOWN */

function toggleMenu(){

    document
    .getElementById("dropdownMenu")
    .classList
    .toggle("show");
}


/* CLOSE DROPDOWN */

window.onclick = function(event){

    if(!event.target.matches('.profile-pic')){

        var dropdown =
        document.getElementById("dropdownMenu");

        if(dropdown.classList.contains('show')){

            dropdown.classList.remove('show');
        }
    }
}

</script>

<script>

window.onload = function(){

    if(sessionStorage.getItem('leaveSuccess') === 'true'){

        const notification =
        document.getElementById(
        'leaveNotification'
        );

        notification.style.display = 'block';

        notification.classList.add('show');

        setTimeout(()=>{

            notification.classList.remove(
            'show'
            );

            notification.style.display = 'none';

            sessionStorage.removeItem(
            'leaveSuccess'
            );

        },2000);
    }
}

</script>
<script>

function openEditModal(){

document.getElementById(
'editModal'
).style.display='flex';

}

function closeEditModal(){

document.getElementById(
'editModal'
).style.display='none';

}

function openAddModal(){

document.getElementById(
'addModal'
).style.display='flex';

}

function closeAddModal(){

document.getElementById(
'addModal'
).style.display='none';

}

</script>
<script>
/* AUTO UPDATE */

document.querySelector(
'input[name="from_date"]'
).addEventListener(
'change',
updateLeaveMail
);

document.querySelector(
'input[name="to_date"]'
).addEventListener(
'change',
updateLeaveMail
);

document.querySelector(
'select[name="leave_type"]'
).addEventListener(
'change',
updateLeaveMail
);

</script>
</body>
</html>