<?php
/**
 * 报修首页
 */
namespace Admin\Controller;
use Common\Controller\AdminbaseController;
class DepartmentController extends AdminbaseController {
	
	
	function _initialize() {
		parent::_initialize();
		$this->initMenu();
	}
    //后台框架首页
    public function index() {
    	$department_obj=M("baoxiu_department");
		$count=$department_obj
        	->count();

		$page = $this->page($count, 15);

		$lists = $department_obj
			->limit($page->firstRow . ',' . $page->listRows)
			->select();
		
		$this->assign("page", $page->show('Admin'));
		$this->assign("lists",$lists);
		$this->display();
	}
    //添加部门
    public function add(){
    	$this->display();
    }
    //提交
    public function add_post(){
        $department_obj=M("baoxiu_department");
    	if(IS_POST){
    		$data['department']=$_POST['department'];
    		
    		$department_info=$department_obj->where($data)->find();
    		if($department_info['id']>0){
    			$this->error("您添加的部门已存在");
    		}else{
    			if($department_obj->add($data)){
    				$this->success("添加部门成功");
    			}else{
    				$this->error("添加部门失败");
    			}
    		}
    	}
    }
    public function delete(){
        $id=$_GET['id'];
        $baoxiu_department_obj=M("baoxiu_department");
        if($id){
            if($baoxiu_department_obj->where("id=".$id)->delete()){
                $this->success("删除成功");
            }else{
                $this->error("删除失败");
            }
        }else{
            $this->error("删除失败");
        }
    }
    public function edit(){
        $id=$_GET['id'];
        $baoxiu_department_obj=M("baoxiu_department");
        $department=$baoxiu_department_obj->where("id=".$id)->find();
        $this->assign("department",$department);
        $this->display();
    }
    public function edit_post(){
        if(IS_POST){
            $baoxiu_department_obj=M("baoxiu_department");
            $id=$_POST['id'];
            $data['department']=$_POST['department'];
            if($id){
                if($baoxiu_department_obj->where("id=".$id)->save($data)){
                    $this->success("修改成功");
                }else{
                    $this->error("修改失败");
                }
            }else{
                $this->error("修改失败");
            }
        }
    }
}