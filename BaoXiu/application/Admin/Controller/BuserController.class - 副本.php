<?php

/**
 * 报修平台用户管理首页
 */
namespace Admin\Controller;
use Common\Controller\AdminbaseController;
class BuserController extends AdminbaseController {
    public function index() {
    	$baoxiu_user_obj=M("baoxiu_user");
    	$department_obj=M("baoxiu_department");
        $department_duty_obj=M("baoxiu_duty_department");
    	$department_list=$department_obj->select();   //部门信息
        foreach ($department_list as $key => $value) {
            # code...
            $department_info[$value['id']]=$value['department'];
        }

    	$count=$baoxiu_user_obj
    		->where("role=2")
        	->count();

		$page = $this->page($count, 20);

		$lists = $baoxiu_user_obj
			->where("role=2")
			->limit($page->firstRow . ',' . $page->listRows)
			->select();
		foreach ($lists as $key => $value) {
            $lists[$key]['department']="";
			# code...
            $duty_info=$department_duty_obj->where("uid=".$value['uid'])->select();
            foreach ($duty_info as $key1 => $value1) {
                # code...
                $lists[$key]['department']=$lists[$key]['department']."&nbsp;".$department_info[$value1['department']];
            }
		}
		
		$this->assign("page", $page->show('Admin'));
		$this->assign("lists",$lists);
       	$this->display();
    }
    //添加工程师
    public function add(){
        $department=M("baoxiu_department")->select();
        $this->assign("department",$department);
    	$this->display();
    }
    //提交添加
    public function add_post(){
        $baoxiu_user_obj=M("baoxiu_user");
        $baoxiu_duty_department_obj=M("baoxiu_duty_department");
        if(IS_POST){
            if(!empty($_POST['department_ids']) && is_array($_POST['department_ids'])){
                $department_ids=$_POST['department_ids'];
                unset($_POST['department_ids']);
                $data['username']=$_POST['username'];
                $data['password']=md5($_POST['password']);
                $data['telephone']=$_POST['telephone'];
                $data['role']=2;
                //避免一个部门两个工程师共同管理
                $flag=true;
                foreach ($department_ids as $department_id){
                    $info_where['department']=$department_id;
                    $info=$baoxiu_duty_department_obj->where($info_where)->find();
                    if($info['id']>0){
                        $flag=false;
                        break;
                    }
                }

                $flag_user=true;
                //避免注册相同的用户
                $do_where['username']=$data['username'];
                $do_where['telephone']=$data['telephone'];
                $do_where['role']=$data['role'];
                $user_info=$baoxiu_user_obj->where($do_where)->find();
                if($user_info['uid']>0){
                    $flag_user=false;
                }

                if($flag){
                    if($flag_user){
                        $result=$baoxiu_user_obj->add($data);
                        if($result){
                            try{
                                //添加voip
                                $rl_result = $this->create_sub_account($data['username'] ."2");
                                $sub_account = $rl_result->SubAccount;
                                $voip = (array)$sub_account->voipAccount;
                                $voip_token = (array)$sub_account->voipPwd;

                                $where['uid']=$result;
                                $voip_data['voip']=$voip;
                                $voip_data['voip_token']=$voip_token;
                                $baoxiu_user_obj->where($where)->save($voip_data);
                            }catch(Exception $e){
                            }finally{
                                if ($result) {
                                    $time=time();
                                    foreach ($department_ids as $department_id){
                                        $baoxiu_duty_department_obj->add(array("department"=>$department_id,"uid"=>$result,"time"=>$time));
                                    }
                                    $this->success("添加成功！", U("Buser/index"));
                                } else {
                                    $this->error("添加失败！");
                                }
                            }
                        }else{
                            $this->error("添加失败");
                        }
                    }else{
                        $this->error("您所注册的用户已存在");
                    }
                }else{
                    $this->error("同一个部门不能由不同的用户管理");
                }
            }else{
                $this->error("请为此用户指定所属部门！");
            }
        }
    }
    //修改
    public function edit(){
        $id= intval(I("get.uid"));
        $baoxiu_user_obj=M("baoxiu_user");
        $department=M("baoxiu_department")->select();
        $this->assign("department",$department);

        $baoxiu_duty_department_obj=M("baoxiu_duty_department");
        $department_ids=$baoxiu_duty_department_obj->where(array("uid"=>$id))->getField("department",true);
        $this->assign("department_ids",$department_ids);
            
        $user=$baoxiu_user_obj->where(array("uid"=>$id))->find();
        $this->assign("user",$user);
        $this->display();
    }

    public function edit_post(){
        if (IS_POST) {
            $baoxiu_user_obj=M("baoxiu_user");
            $baoxiu_duty_department_obj=M("baoxiu_duty_department");
            if(!empty($_POST['department_ids']) && is_array($_POST['department_ids'])){
                $uid=$_POST['uid'];
                if($uid){
                    $data['username']=$_POST['username'];
                    if($_POST['password']!=null){
                        $data['password']=md5($_POST['password']);
                    }
                    $data['telephone']=$_POST['telephone'];
                    $data['role']=2;

                    $department_ids=$_POST['department_ids'];
                    //避免一个部门两个工程师共同管理
                    $flag=true;
                    foreach ($department_ids as $department_id){
                        $info=$baoxiu_duty_department_obj->where("department='".$department_id."' and uid!=".$uid)->find();
                        if($info['id']>0){
                            $flag=false;
                            break;
                        }
                    }

                    $flag_user=true;
                    //避免注册相同的用户
                    $user_info=$baoxiu_user_obj->where("username='".$data['username']."' and telephone='".$data['telephone']."' and role=2 and uid!=".$uid)->find();
                    if($user_info['uid']>0){
                        $flag_user=false;
                    }
                    
                    if($flag){
                        if($flag_user){
                            $baoxiu_user_obj->where("uid=".$uid)->save($data);
                            try{
                                //添加voip
                                $rl_result = $this->create_sub_account($data['username'] ."2");
                                $sub_account = $rl_result->SubAccount;
                                $voip = (array)$sub_account->voipAccount;
                                $voip_token = (array)$sub_account->voipPwd;

                                $where['uid']=$uid;
                                $voip_data['voip']=$voip;
                                $voip_data['voip_token']=$voip_token;
                                $baoxiu_user_obj->where($where)->save($voip_data);
                            }catch(Exception $e){
                            }finally{
                                $baoxiu_duty_department_obj->where(array("uid"=>$uid))->delete();
                                $time=time();
                                foreach ($department_ids as $department_id){
                                    $baoxiu_duty_department_obj->add(array("department"=>$department_id,"uid"=>$uid,"time"=>$time));
                                }
                                $this->success("修改成功！", U("Buser/index"));
                            }
                        }else{
                            $this->error("该用户已存在");
                        }
                    }else{
                        $this->error("同一个部门不能由不同的工程师管理");
                    }
                }else{
                    $this->error("提交修改失败！");
                }
            }else{
                $this->error("请为此用户指定角色！");
            }
            
        }
    }

    //删除工程师账户
    public function delete(){
        $uid = intval(I("get.uid"));
        $baoxiu_user_obj=M("baoxiu_user");
        if ($baoxiu_user_obj->where("uid=$uid")->delete()!==false) {
            M("baoxiu_duty_department")->where(array("uid"=>$uid))->delete();
            $this->success("删除成功！");
        } else {
            $this->error("删除失败！");
        }
    }

    //创建容联云子帐号
    public function create_sub_account($friendly_name)
    {
        vendor('SDK.CCPRestSDK','simplewind/Core/Library/Vendor/CCP_REST','.php');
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

        $rest = new \REST($serverIP,$serverPort,$softVersion);
        $rest->setAccount($accountSid,$accountToken);
        $rest->setAppId($appId);

        // 调用云通讯平台的创建子帐号,绑定您的子帐号名称
        $result = $rest->CreateSubAccount($friendly_name);
        return $result;
    }
}

