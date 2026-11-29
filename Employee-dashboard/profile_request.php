<?php

session_start();

include("db.php");

/* CHECK REQUEST */

if(isset($_POST['submit_add_request'])){

    $employee_id =
    $_POST['employee_id'];

    $employee_name =
    $_POST['employee_name'];

    $field_name =
    $_POST['field_name'];

    $new_value =
    $_POST['new_value'];

    $old_value =
    "Not Added";

    /* FILE UPLOAD */

    $file_name =
    $_FILES['proof_document']['name'];

    $tmp_name =
    $_FILES['proof_document']['tmp_name'];

    move_uploaded_file(
        $tmp_name,
        "uploads/".$file_name
    );

    /* INSERT REQUEST */

    $insert = "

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
        '$field_name',
        '$old_value',
        '$new_value',
        '$file_name',
        'Pending'
    )

    ";

    mysqli_query($conn,$insert);

    header("Location: dashboard.php");

}



/* EDIT REQUEST */

if(isset($_POST['submit_edit_request'])){

    $employee_id =
    $_POST['employee_id'];

    $employee_name =
    $_POST['employee_name'];

    /* PHONE */

    $new_phone =
    $_POST['new_phone'];

    /* CITY */

    $new_city =
    $_POST['new_city'];

    /* STATE */

    $new_state =
    $_POST['new_state'];

    /* FILE */

    $file_name =
    $_FILES['proof_document']['name'];

    $tmp_name =
    $_FILES['proof_document']['tmp_name'];

    move_uploaded_file(
        $tmp_name,
        "uploads/".$file_name
    );

    /* FETCH OLD VALUES */

    $employee_query = "

    SELECT * FROM employees
    WHERE employee_id='$employee_id'

    ";

    $employee_result =
    mysqli_query($conn,$employee_query);

    $employee =
    mysqli_fetch_assoc($employee_result);

    /* PHONE REQUEST */

    if($employee['phone'] != $new_phone){

        mysqli_query($conn, "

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
            '".$employee['phone']."',
            '$new_phone',
            '$file_name',
            'Pending'
        )

        ");

    }

    /* CITY REQUEST */

    if($employee['city'] != $new_city){

        mysqli_query($conn, "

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
            '".$employee['city']."',
            '$new_city',
            '$file_name',
            'Pending'
        )

        ");

    }

    /* STATE REQUEST */

    if($employee['state'] != $new_state){

        mysqli_query($conn, "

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
            '".$employee['state']."',
            '$new_state',
            '$file_name',
            'Pending'
        )

        ");

    }

    header("Location: dashboard.php");

}

?>