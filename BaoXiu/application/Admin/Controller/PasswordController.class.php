<?php

/**
 * 口令管理首页
 */
namespace Admin\Controller;
use Common\Controller\AdminbaseController;
class PasswordController extends AdminbaseController {

    public function index() {
    	$baoxiu_registe_code_obj=M("baoxiu_registe_code");
    	$password=$baoxiu_registe_code_obj->where("id=1")->find();
    	$this->assign("password",$password);
       	$this->display();
    }
    public function do_post(){
    	if(IS_POST){
    		$baoxiu_registe_code_obj=M("baoxiu_registe_code");
    		$id=$_POST['id'];
    		if($id){
    			$data['code']=$_POST['code'];
    			if($baoxiu_registe_code_obj->where("id=".$id)->save($data)){
    				$this->success("更新成功");
    			}else{
    				$this->error("更新失败");
    			}
    		}else{
    			$this->error("更新失败");
    		}
    	}
    }
}

