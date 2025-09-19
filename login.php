<?php

$localhost='localhost';
$username='root';
$password="";
$dbname='payroll';


$conn_connect= new sqli($localhost='localhost', $username= 'root', $password="", $dbname='payroll');

$username=$_POST['username'];
$username=$_POST['password'];

$sqli="SELECT" * FROM 'paryroll' WHERE '[attendane]', '[department]', '[employee]', '[payroll]', '[salaries]' FROM $username=$_POST['username'] and $password=$_POST['password'];

$result=mysqli($conn,$sqli);
if(conn->connect_error){
    echo("Success!");


} else{
    echo('Connection failed: ' );
}

$conn_close();
?>