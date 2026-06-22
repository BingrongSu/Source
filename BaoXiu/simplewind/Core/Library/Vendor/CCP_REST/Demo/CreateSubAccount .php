<?php
/*
 *  Copyright (c) 2014 The CCP project authors. All Rights Reserved.
 *
 *  Use of this source code is governed by a Beijing Speedtong Information Technology Co.,Ltd license
 *  that can be found in the LICENSE file in the root of the web site.
 *
 *   http://www.yuntongxun.com
 *
 *  An additional intellectual property rights grant can be found
 *  in the file PATENTS.  All contributing project authors may
 *  be found in the AUTHORS file in the root of the source tree.
 */

include_once("../SDK/CCPRestSDK.php");

//主帐号
$accountSid= '8a48b5514b35422d014b3a9eb305030d';

//主帐号Token
$accountToken= 'bb397b28cf2a4930b95ec9a05341e7b6';

//应用Id
$appId='aaf98f894d2d8455014d2e294af800cf';

//请求地址，格式如下，不需要写https://
$serverIP='sandboxapp.cloopen.com';

//请求端口 
$serverPort='8883';

//REST版本号
$softVersion='2013-12-26';


/**
 * 创建子帐号
 * @param friendlyName 子帐号名称
 */
function createSubAccount($friendlyName) {
    // 初始化REST SDK
    global $accountSid,$accountToken,$appId,$serverIP,$serverPort,$softVersion;
    $rest = new REST($serverIP,$serverPort,$softVersion);
    $rest->setAccount($accountSid,$accountToken);
    $rest->setAppId($appId);
    
	// 调用云通讯平台的创建子帐号,绑定您的子帐号名称
	echo "Try to create a subaccount, binding to user $friendlyName <br/>";
    $result = $rest->CreateSubAccount($friendlyName);
    return $result;
}

//Demo调用,参数填入正确后，放开注释可以调用   
//createSubAccount("子帐号名称");
?>
