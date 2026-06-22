<?php
// +----------------------------------------------------------------------
// | ThinkCMF [ WE CAN DO IT MORE SIMPLE ]
// +----------------------------------------------------------------------
// | Copyright (c) 2013-2014 http://www.thinkcmf.com All rights reserved.
// +----------------------------------------------------------------------
// | Author: Tuolaji <479923197@qq.com>
// +----------------------------------------------------------------------
/**
 */
namespace Admin\Controller;
use Common\Controller\AdminbaseController;
class PublicController extends AdminbaseController {

    function _initialize() {}
    
    //后台登陆界面
    public function login() {
    	if(isset($_SESSION['ADMIN_ID'])){//已经登录
    		$this->success(L('LOGIN_SUCCESS'),U("Index/index"));
    	}else{
    		if(empty($_SESSION['adminlogin'])){
    			redirect(__ROOT__."/");
    		}else{
    			$this->display(":login");
    		}
    		
    	}
    }
    
    public function logout(){
    	session('ADMIN_ID',null); 
    	$this->redirect("public/login");
    }

    public function get_ip(){
        $user_IP = ($_SERVER["HTTP_VIA"]) ? $_SERVER["HTTP_X_FORWARDED_FOR"] : $_SERVER["REMOTE_ADDR"];
        $user_IP = ($user_IP) ? $user_IP : $_SERVER["REMOTE_ADDR"];
        return $user_IP;
    }
    //根据ip获取当前用户操作日志
    public function user_state(){
        $user_log_obj=M("baoxiu_user_log");
        $ip=$this->get_ip();
        $time=time();
        $list=$user_log_obj->where("ip='".$ip."'")->select();
        $count=0;
        foreach ($list as $key => $value) {
            # code...
            if(($time-$value['time'])<=5*60){
                $count++;
            }
            if($count>=2){
                break;
            }
        }
        if($count>=2){
            return false;
        }else{
            return true;
        }
    }
    
    public function dologin(){
        $user_log_obj=M("baoxiu_user_log");
    	$name = I("post.username");
    	if(empty($name)){
    		$this->error(L('USERNAME_OR_EMAIL_EMPTY'));
    	}
    	$pass = I("post.password");
    	if(empty($pass)){
    		$this->error(L('PASSWORD_REQUIRED'));
    	}
    	// $verrify = I("post.verify");
    	// if(empty($verrify)){
    	// 	$this->error(L('CAPTCHA_REQUIRED'));
    	// }
    	//验证码
    	// if(!sp_check_verify_code()){
        if(!$this->user_state()){
    		// $this->error(L('CAPTCHA_NOT_RIGHT'));
            $this->error("你已经连续两次输入密码有误，请五分钟之后再次尝试");
    	}else{
    		$user = D("Common/Users");
    		if(strpos($name,"@")>0){//邮箱登陆
    			$where['user_email']=$name;
    		}else{
    			$where['user_login']=$name;
    		}
    		
    		$result = $user->where($where)->find();
    		if(!empty($result) && $result['user_type']==1){
    			if($result['user_pass'] == sp_password($pass)){
    				
    				$role_user_model=M("RoleUser");
    				
    				$role_user_join = C('DB_PREFIX').'role as b on a.role_id =b.id';
    				
    				$groups=$role_user_model->alias("a")->join($role_user_join)->where(array("user_id"=>$result["id"],"status"=>1))->getField("role_id",true);
    				
    				if( $result["id"]!=1 && ( empty($groups) || empty($result['user_status']) ) ){
    					$this->error(L('USE_DISABLED'));
    				}
    				//登入成功页面跳转
    				$_SESSION["ADMIN_ID"]=$result["id"];
    				$_SESSION['name']=$result["user_login"];
    				$result['last_login_ip']=get_client_ip();
    				$result['last_login_time']=date("Y-m-d H:i:s");
    				$user->save($result);
    				setcookie("admin_username",$name,time()+30*24*3600,"/");
    				$this->success(L('LOGIN_SUCCESS'),U("Index/index"));
    			}else{
                    //登录密码有问题，提交日志到后台
                    $data['ip']=$this->get_ip();
                    $data['time']=time();
                    $user_log_obj->add($data);
    				$this->error(L('PASSWORD_NOT_RIGHT'));
    			}
    		}else{
    			$this->error(L('USERNAME_NOT_EXIST'));
    		}
    	}
    }

}