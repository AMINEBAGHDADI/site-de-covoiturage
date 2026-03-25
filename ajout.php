<?php
$con=mysqli_connect("localhost","root","","reg_tunis");
$dep=$_POST['dep'];
$des=$_POST['des'];
$date=$_POST['date'];
$time=$_POST['time'];
$idcon=$_POST['idcon'];
$nbp=$_POST['nbp'];
$prix=$_POST['prix'];
$req="INSERT INTO trajet ('$idcon','$dep','$des','$date','$time','$prix','$idcon','$nbp');";
$res=mysqli_query($con,$req);
$nb=mysqli_affected_rows($con);
if ($nb > 0) {
    echo"Trajet ajouté avec succés";
}
?>