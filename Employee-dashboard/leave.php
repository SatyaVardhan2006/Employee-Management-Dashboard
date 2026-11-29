<?php

session_start();

include("db.php");

/* CHECK LOGIN */

if(!isset($_SESSION['employee_id'])){

    header("Location:login.html");

    exit();
}

$admin_id = $_SESSION['employee_id'];

$sql = "

SELECT * FROM hr_data

WHERE admin_id='$admin_id'

";

$result = mysqli_query($conn,$sql);

$row = mysqli_fetch_assoc($result);


/* APPROVE LEAVE */

if(isset($_GET['approve'])){

    $leave_id = $_GET['approve'];

    $update = "

    UPDATE leave_requests

    SET 
    status='Approved',
    approved_by='$admin_id'

    WHERE leave_id='$leave_id'

    ";

    mysqli_query($conn,$update);

    header("Location:leave.php");

    exit();
}


/* REJECT LEAVE */

if(isset($_GET['reject'])){

    $leave_id = $_GET['reject'];

    $update = "

    UPDATE leave_requests

    SET 
    status='Rejected',
    approved_by='$admin_id'

    WHERE leave_id='$leave_id'

    ";

    mysqli_query($conn,$update);

    header("Location:leave.php");

    exit();
}

?>

<!DOCTYPE html>

<html>

<head>

<title>Leave Approval Requests</title>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<link rel="stylesheet"

href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, sans-serif;
}

body{
    background:#f5f5f5;
    overflow-x:hidden;
}



/* ================= TOPBAR ================= */

.topbar{

    width:100%;
    height:65px;

    background:
    linear-gradient(
        90deg,
        #8b0000,
        #d10000
    );

    display:flex;
    justify-content:space-between;
    align-items:center;

    padding:0 20px;

    color:white;

    position:sticky;
    top:0;

    z-index:1000;
}

/* ================= TOP LEFT ================= */

.top-left{

    display:flex;

    align-items:center;

    gap:15px;
}

.logo{

    width:45px;

    height:45px;

    border-radius:8px;

    object-fit:cover;

    background:white;
}

.top-left h2{

    font-size:16px;

    letter-spacing:1px;

    color:white;

    font-weight:700;
}


/* ================= TOP RIGHT ================= */

.top-right{

    display:flex;

    align-items:center;

    gap:18px;

    margin-left:auto;

    padding-right:0px;
}
.top-right > *{

    flex-shrink:0;
}

/* ================= SESSION TIMER ================= */

#sessionTimer{

    font-weight:bold;

    background:rgba(255,255,255,0.15);

    padding:10px 16px;

    border-radius:10px;

    font-size:13px;

    color:white;

    white-space:nowrap;
}


/* ================= BELL ICON ================= */

.top-right i{

    color:white;

    font-size:18px;

    cursor:pointer;

    transition:0.3s;
}

.top-right i:hover{

    transform:scale(1.1);
}


/* ================= PROFILE MENU ================= */

.profile-menu{

    position:relative;

    display:flex;

    align-items:center;
}


/* ================= PROFILE IMAGE ================= */

.profile-pic{

    width:42px;

    height:42px;

    border-radius:50%;

    border:2px solid white;

    object-fit:cover;

    cursor:pointer;

    display:block;
}


/* ================= DROPDOWN ================= */

.dropdown-menu{

    position:absolute;

    top:58px;

    right:0;

    width:220px;

    background:white;

    border-radius:16px;

    overflow:hidden;

    box-shadow:0 10px 25px rgba(0,0,0,0.15);

    display:none;

    z-index:9999;
}

.dropdown-menu.show{

    display:block;
}

.dropdown-header{

    padding:16px 18px;

    font-size:18px;

    font-weight:700;

    color:#c40000;

    border-bottom:1px solid #eee;
}

.dropdown-menu a{

    display:flex;

    align-items:center;

    gap:10px;

    padding:16px 18px;

    text-decoration:none;

    color:#333;

    font-size:15px;

    transition:0.3s;
}

.dropdown-menu a:hover{

    background:#fff2f2;

    color:#c40000;
}
.top-right{

    margin-left:auto;

    display:flex;

    align-items:center;

    justify-content:flex-end;

    gap:18px;

    min-width:max-content;
}

#sessionTimer{

    font-weight:bold;

    background:rgba(255,255,255,0.15);

    padding:8px 14px;

    border-radius:8px;

    font-size:13px;
}

.top-right i{

    cursor:pointer;

    transition:0.3s;
}

.top-right i:hover{

    transform:scale(1.1);
}



/* ================= MAIN ================= */

.main-container{

    display:flex;

    height:calc(100vh - 65px);

    overflow:hidden;
}


/* ================= SIDEBAR ================= */

.sidebar{

    width:260px;

    background:white;

    border-right:1px solid #eee;

    padding-bottom:20px;

    overflow-y:auto;

    height:100%;
}


/* ================= PROFILE ================= */

.profile-section{

    text-align:center;

    padding:25px 15px;

    border-bottom:1px solid #eee;
}

.profile-img{

    width:90px;
    height:90px;

    border-radius:50%;

    border:3px solid #b00000;

    object-fit:cover;

    margin-bottom:15px;
}

.profile-section h3{

    font-size:18px;

    margin-bottom:5px;
}

.profile-section p{

    color:#666;

    font-size:14px;

    margin-bottom:5px;
}

.profile-section span{

    color:#b00000;

    font-size:14px;

    font-weight:600;
}


/* ================= MENU ================= */

.menu{

    list-style:none;

    padding:15px;
}

.menu li{

    padding:14px;

    margin-bottom:8px;

    border-radius:10px;

    display:flex;
    align-items:center;

    gap:12px;

    font-size:14px;

    cursor:pointer;

    transition:0.3s;

    border-left:4px solid transparent;
}

.menu li:hover{

    background:#fff0f0;

    color:#b00000;

    transform:translateX(3px);
}

.menu-item.active{

    background:#fff0f0;

    color:#b00000;

    border-left:4px solid #b00000;

    font-weight:bold;

    transform:translateX(3px);
}


/* ================= LOGOUT ================= */

.logout-btn{

    width:85%;
    height:48px;

    margin:20px auto;

    border-radius:10px;

    background:
    linear-gradient(
        90deg,
        #8b0000,
        #d10000
    );

    color:white;

    text-decoration:none;

    font-size:15px;
    font-weight:600;

    display:flex;
    justify-content:center;
    align-items:center;

    gap:10px;

    transition:0.3s;
}

.logout-btn:hover{

    transform:translateY(-2px);

    box-shadow:0 6px 15px rgba(0,0,0,0.15);
}



/* ================= BACK BUTTON ================= */

.back-dashboard{

    position:absolute;

    top:78px;

    right:25px;

    z-index:100;
}

.back-dashboard a{

    text-decoration:none;

    background:#c40000;

    color:white;

    padding:12px 24px;

    border-radius:14px;

    font-size:14px;

    font-weight:600;

    display:inline-block;

    transition:0.3s;
}

.back-dashboard a:hover{

    background:#990000;
}



/* ================= MAIN CONTENT ================= */

.main-content{

    padding-top:35px;
}



/* ================= PAGE HEADER ================= */

.page-header{

    margin-bottom:35px;
}

.page-header h1{

    font-size:42px;

    color:#222;

    margin-bottom:10px;
}

.page-header p{

    color:#666;

    font-size:17px;
}



/* ================= REQUEST CONTAINER ================= */

.requests-container{

    display:flex;

    flex-direction:column;

    gap:25px;
}



/* ================= REQUEST BOX ================= */

.request-box{

    background:white;

    padding:30px;

    border-radius:24px;

    border-left:6px solid #c40000;

    box-shadow:0 6px 22px rgba(0,0,0,0.08);

    transition:0.3s ease;
}

.request-box:hover{

    transform:translateY(-4px);

    box-shadow:0 12px 28px rgba(0,0,0,0.12);
}

.request-box h3{

    font-size:24px;

    color:#222;

    margin-bottom:18px;
}

.request-box p{

    font-size:16px;

    color:#444;

    margin-bottom:12px;

    line-height:1.7;
}



/* ================= BUTTONS ================= */

.button-group{

    margin-top:22px;
}

button{

    padding:12px 24px;

    border:none;

    border-radius:12px;

    cursor:pointer;

    margin-right:14px;

    font-size:14px;

    font-weight:700;

    transition:0.3s;
}

.approve{

    background:#16a34a;

    color:white;
}

.approve:hover{

    background:#15803d;
}

.reject{

    background:#dc2626;

    color:white;
}

.reject:hover{

    background:#b91c1c;
}



/* ================= EMPTY MESSAGE ================= */

.no-request{

    background:white;

    padding:45px;

    border-radius:24px;

    text-align:center;

    font-size:26px;

    color:#666;

    box-shadow:0 5px 20px rgba(0,0,0,0.08);
}

.leave-mail-box{

    background:#f8f8f8;

    border:1px solid #ddd;

    padding:18px;

    border-radius:14px;

    margin-top:10px;

    white-space:pre-wrap;

    line-height:1.8;

    color:#333;

    font-size:15px;
}

/* ================= SCROLLBAR ================= */

::-webkit-scrollbar{

    width:8px;
}

::-webkit-scrollbar-thumb{

    background:#c40000;

    border-radius:10px;
}

</style>

<!-- ================= TOPBAR ================= -->

<header class="topbar">

    <div class="top-left">

        <img src="image.png"
        class="logo">

        <h2>HR PORTAL</h2>

    </div>

    <div class="top-right">

        <div class="session-box">

            <p id="sessionTimer">

                Session : 9m : 50s

            </p>

        </div>

        <div class="notification-icon">

            <i class="fa-regular fa-bell"></i>

        </div>

        <!-- PROFILE MENU -->

        <div class="profile-menu">

            <img src="profile.png"
            class="profile-pic"
            onclick="toggleMenu()">

            <div class="dropdown-menu"
            id="dropdownMenu">

                <div class="dropdown-header">

                    <?php echo htmlspecialchars($row['full_name']); ?>

                </div>

                <a href="#">

                    <i class="fa-solid fa-key"></i>

                    Change Password

                </a>

                <a href="logout.php">

                    <i class="fa-solid fa-right-from-bracket"></i>

                    Logout

                </a>

            </div>

        </div>

    </div>
<div class="back-dashboard">

    <?php

$backPage = "hr_dashboard.php";

if(isset($_GET['from'])){

    if($_GET['from'] == 'admin'){

        $backPage = "admin_dashboard.php";
    }

    elseif($_GET['from'] == 'hr'){

        $backPage = "hr_dashboard.php";
    }
}

?>

<a href="<?php echo $backPage; ?>">

← Back to Dashboard

</a>

</div>
</header>


<!-- ================= MAIN CONTENT ================= -->

<div class="main-content">

    <div class="page-header">

<h1>Leave Approval Requests</h1>

<p>
Review and manage employee leave applications
</p>

<?php if(isset($_GET['from']) && $_GET['from']=="admin"){ ?>

<a href="leave_history.php"
class="history-btn">

View History

</a>

<?php } ?>

</div>



    <div class="requests-container">

<?php

$query = "

SELECT * FROM leave_requests

WHERE status='Pending'

ORDER BY leave_id DESC

";

$result = mysqli_query($conn,$query);

if(mysqli_num_rows($result)>0){

while($leave = mysqli_fetch_assoc($result)){
?>



<div class="request-box">

    <h3>

        Employee ID :
        <?php echo htmlspecialchars($leave['employee_id']); ?>

    </h3>

    <p>

        <strong>Employee Name :</strong>

        <?php echo htmlspecialchars($leave['employee_name']); ?>

    </p>

    <p>

        <strong>Leave Reason :</strong>

        <?php echo htmlspecialchars($leave['leave_reason']); ?>

    </p>
<p>

    <strong>Leave Mail :</strong>

</p>

<div class="leave-mail-box">

<?php echo nl2br(
htmlspecialchars(
$leave['leave_mail']
)
); ?>

</div>
    <div class="button-group">

        <button class="approve"

        onclick="window.location.href=
        '?approve=<?php echo $leave['leave_id']; ?>'">

            Approve

        </button>


        <button class="reject"

        onclick="window.location.href=
        '?reject=<?php echo $leave['leave_id']; ?>'">

            Reject

        </button>

    </div>

</div>

<?php
}
}
else{
?>

<div class="no-request">

    No Pending Leave Requests

</div>

<?php
}
?>

    </div>

</div>



<!-- ================= SESSION TIMER ================= -->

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

</script>
<script>

function toggleMenu(){

    document
    .getElementById("dropdownMenu")
    .classList.toggle("show");
}

window.onclick = function(e){

    if(!e.target.matches('.profile-pic')){

        const menu =
        document.getElementById("dropdownMenu");

        if(menu.classList.contains("show")){

            menu.classList.remove("show");
        }
    }
}

</script>
</body>

</html>