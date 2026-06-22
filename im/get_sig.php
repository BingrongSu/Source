<?php
$app_id = "aaf98f89523a751001523df8fdc6066d";
$app_token = "ddc1d60e20267313e406a766f132c1c4";
$user = "8008937200000004";
$time = date("YmdHis");


$result["code"] = 000000;
$result["sig"] = md5($app_id . $user . $time . $app_token);
?>