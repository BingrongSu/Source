<?php
namespace Admin\Controller;
use Common\Controller\HomeBaseController;


class ClientUserController extends HomeBaseController
{
	/*
	@return status
		0:注册失败
		2:用户已经注册
		1:注册成功
		3:口令验证失败
	*/
	public function registe()
	{
		$json = array();
		$baoxiu_user = M("baoxiu_user");

		$username = I("param.username");
		$password = I("param.password");
		$department = I("param.department");
		$telephone = I("param.telephone");
		$role = I("param.role");
		$code = I("param.code");

		$condition["username"] = $username;
		$condition["department"] = $department;
		$condition["telephone"] = $telephone;
		$has_registed = $baoxiu_user->where($condition)->select();
		$baoxiu_registe_code = M("baoxiu_registe_code");
		$code_setted = $baoxiu_registe_code->where("id=1")->getField("code");
		if($code != $code_setted)
		{
			$json["status"] = "3";
		}
		else
		{
			if($has_registed == null)
			{
				$result = $this->create_sub_account($username . $role);
				$sub_account = $result->SubAccount;
				$voip = (array)$sub_account->voipAccount;
				$voip_token = (array)$sub_account->voipPwd;
				if($voip != null && $voip_token != null)
				{
					$user_info['username'] = $username;
					$user_info["password"] = md5($password);
					$user_info["department"] = $department;
					$user_info["voip"] = $voip[0];
					$user_info["voip_token"] = $voip_token[0];
					$user_info["role"] = $role;
					$user_info["telephone"] = $telephone;
					
					$baoxiu_user->add($user_info);
					$json["status"] = "1";
				}
				else
				{
					$json["status"] = "0";
				}
			}
			else
			{
				$json['status'] = "2";
			}
		}
		exit(json_encode($json));

	}


	/*
	登录是可以使用用户名和密码 也可以使用手机号和密码
	@return  status
	     0:验证失败
	     1:验证通过
	验证通过后　返回用户的手机号，voip voip_token
	*/
	public function login()
	{
		$username = I("param.username");
		$password = I("param.password");

		$json = array();
		$baoxiu_user = M("baoxiu_user");
		
		$condition1["username"] = $username;
		$condition1["password"] = md5($password);

		$condition2["telephone"] = $username;
		$condition2["password"] = md5($password);

		$result1 = $baoxiu_user->where($condition1)->select();
		$result2 = $baoxiu_user->where($condition2)->select();
		$result3 = $baoxiu_user->where("role=4")->select();
		$admin_voip = $result3[0]["voip"];

		if( $result1 || $result2)
		{
			$json["status"] = "1";
			if($result1 != null)
			{
				$info = $result1[0];
				$json["department"] = $info["department"];
				$json["username"] = $info["username"];
				$json["uid"] = $info["uid"];
				$json["role"] = $info["role"];
				$json["telephone"] = $info["telephone"];
				$json["voip"] = $info["voip"];
				$json["voip_token"] = $info["voip_token"];
				$json["department"] = $info["department"];
				$json["admin_voip"] = $admin_voip;
			}
			else
			{
				$info = $result2[0];
				$json["department"] = $info["department"];
				$json["uid"] = $info["uid"];
				$json["username"] = $info["username"];
				$json["role"] = $info["role"];
				$json["telephone"] = $info["telephone"];
				$json["voip"] = $info["voip"];
				$json["voip_token"] = $info["voip_token"];
				$json["admin_voip"] = $admin_voip;
				
			}
		}
		else
		{
			$json["status"] = "0";
		}
		exit(json_encode($json));
	}

	/*
	@return 
		0:修改失败
		1:修改成功
		2:旧密码输入错误
	*/
	public function change_pwd()
	{
		$json["status"] = "0";
		$uid = I("param.uid");
		$old_pwd = I("param.old_pwd");
		$new_pwd = I("param.new_pwd");

		$baoxiu_user = M("baoxiu_user");

		$find = $baoxiu_user->where("uid=" . $uid)->getField("password");
		if(md5($old_pwd) == $find)
		{
			$baoxiu_user->where("uid=" . $uid)->setField("password",md5($new_pwd));
			$json["status"] = "1";
		}
		else
		{
			$json["status"] = "2";
		}

		exit(json_encode($json));
	}

	//创建容联云子帐号
	public function create_sub_account($friendly_name)
	{
		vendor('SDK.CCPRestSDK','simplewind/Core/Library/Vendor/CCP_REST','.php');
		//主帐号
		$accountSid= 'aaf98f8952305ced015230862a590083';

		//主帐号Token
		$accountToken= 'b71d4d4df3764d84b7c309c85b7498bb';

		//应用Id
		$appId='aaf98f89523a751001523df8fdc6066d';

		//请求地址，格式如下，不需要写https://
		$serverIP='sandboxapp.cloopen.com';

		//请求端口 
		$serverPort='8883';

		//REST版本号
		$softVersion='2013-12-26';

		$rest = new \REST($serverIP,$serverPort,$softVersion);
	    $rest->setAccount($accountSid,$accountToken);
	    $rest->setAppId($appId);

		// 调用云通讯平台的创建子帐号,绑定您的子帐号名称
	    $result = $rest->CreateSubAccount($friendly_name);
	    return $result;
	}

}
