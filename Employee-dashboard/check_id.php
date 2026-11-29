<?php

include("db.php");

if(isset($_GET['id'])){

$id =
mysqli_real_escape_string(
$conn,
$_GET['id']
);

$check =
mysqli_query(

$conn,

"SELECT employee_id

FROM login_credentials

WHERE employee_id='$id'"

);

if(mysqli_num_rows($check) > 0){

echo "<span style='color:red;font-weight:600;'>
❌ ID Already Exists
</span>";

}else{

echo "<span style='color:green;font-weight:600;'>
✅ ID Available
</span>";

}

}

?>