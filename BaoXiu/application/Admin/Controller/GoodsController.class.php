<?php
/**
 * 商品管理首页
 */
namespace Admin\Controller;
use Common\Controller\AdminbaseController;
class GoodsController extends AdminbaseController {
    public function index() {
    	$goods_obj=M("baoxiu_specific_devices");
    	$count=$goods_obj
        	->count();

		$page = $this->page($count, 20);

		$lists = $goods_obj
			->limit($page->firstRow . ',' . $page->listRows)
			->select();

		$this->assign("page", $page->show('Admin'));
		$this->assign("lists",$lists);
       	$this->display();
    }
    public function add(){
    	$this->display();
    }
    public function add_post(){
    	$goods_obj=M("baoxiu_specific_devices");
    	if(IS_POST){
    		$data['specific_device']=$_POST['specific_device'];
    		$data['code']=$_POST['code'];
    		$data['price']=$_POST['price'];
    		$data['net_price']=$_POST['net_price'];
    		$data['tax']=$_POST['tax'];
    		$data['tax_rate']=$_POST['tax_rate'];
    		$data['unit']=$_POST['unit'];

    		$goods_info=$goods_obj->where("specific_device='".$data['specific_device']."'")->find();
    		if($goods_info['id']>0){
    			$this->error('请勿重复添加相同的商品');
    		}else{
    			if($goods_obj->add($data)){
	    			$this->success("添加成功",U("Goods/index"));
	    		}else{
	    			$this->error('添加失败');
	    		}
    		}
    	}
    }
    public function edit(){
    	$id=$_GET['id'];
    	$goods_obj=M("baoxiu_specific_devices");
    	if($id){
    		$goods=$goods_obj->where("id=".$id)->find();
    		$this->assign("goods",$goods);
    	}
    	$this->display();
    }
    public function edit_post(){
    	if(IS_POST){
    		$id=$_POST['id'];
    		if($id){
    			$data['specific_device']=$_POST['specific_device'];
    			$data['code']=$_POST['code'];
    			$data['price']=$_POST['price'];
    			$data['net_price']=$_POST['net_price'];
    			$data['tax']=$_POST['tax'];
    			$data['tax_rate']=$_POST['tax_rate'];
    			$data['unit']=$_POST['unit'];
    			if(M("baoxiu_specific_devices")->where("id=".$id)->save($data)){
    				$this->success("保存成功",U("Goods/index"));
    			}else{
    				$this->error('保存失败');
    			}
    		}else{
    			$this->error("保存失败");
    		}
    	}
    }
    public function delete(){
    	$id = intval(I("get.id"));
        $goods_obj=M("baoxiu_specific_devices");
        if ($goods_obj->where("id=$id")->delete()!==false) {
            M("baoxiu_duty_department")->where(array("uid"=>$uid))->delete();
            $this->success("删除成功！");
        } else {
            $this->error("删除失败！");
        }
    }
}

