<?php
/**
 * 报修首页
 */
namespace Admin\Controller;
use Common\Controller\AdminbaseController;
class ReportController extends AdminbaseController {
	
	
	function _initialize() {
		parent::_initialize();
		$this->initMenu();
	}
    //后台框架首页
    public function index() {
        $baoxiu_report_obj=M("baoxiu_report");
        $baoxiu_user_obj=M("baoxiu_user");
        $department_obj=M("baoxiu_department");
        $device_obj=M("baoxiu_device");
        $baoxiu_replace_devices_obj=M("baoxiu_replace_devices");
        $baoxiu_specific_devices_obj=M("baoxiu_specific_devices");

        $where_ands=array();
        $fields=array(
				'start_time'=> array("field"=>"time","operator"=>">"),
				'end_time'  => array("field"=>"time","operator"=>"<"),
				'username'  => array("field"=>"username","operator"=>"="),
				'device_id'  => array("field"=>"device_id","operator"=>"="),
				'telephone'  => array("field"=>"uid","operator"=>"="),
		);
        if(IS_POST){
			foreach ($fields as $param =>$val){
				if (isset($_POST[$param]) && !empty($_POST[$param]) && $_POST[$param]!=0) {
					$operator=$val['operator'];
					$field   =$val['field'];
					if($field=="time"){
						$get=strtotime($_POST[$param]);
						$_GET[$param]=date("Y-m-d",$get);
					}else{
						if($field=="uid"){
							$info=$_POST[$param];
							$userinfo=$baoxiu_user_obj->where("telephone='".$info."'")->find();
							if($userinfo['uid']>0){
								$get=$userinfo['uid'];
							}else{
								$get=0;
							}
							$_GET[$param]=$info;
						}else{
							$get=$_POST[$param];
							$_GET[$param]=$get;
						}
					}
					if($operator=="like"){
						$get="%$get%";
					}
					array_push($where_ands, "$field $operator '$get'");
				}
			}
		}else{
			foreach ($fields as $param =>$val){
				if (isset($_GET[$param]) && !empty($_GET[$param])) {
					$operator=$val['operator'];
					$field   =$val['field'];
					if($field=="time"){
						$get=strtotime($_GET[$param]);
					}else{
						$get=$_GET[$param];
					}

					if($field=="uid"){
						$info=$_GET[$param];
						$userinfo=$baoxiu_user_obj->where("telephone='".$info."'")->find();
						if($userinfo['uid']>0){
							$get=$userinfo['uid'];
						}else{
							$get=0;
						}
					}else{
						$get=$_GET[$param];
					}

					if($operator=="like"){
						$get="%$get%";
					}
					array_push($where_ands, "$field $operator '$get'");
				}
			}
		}

		$where= join(" and ", $where_ands);

        $count=$baoxiu_report_obj
        	->where($where)
        	->count();

		$page = $this->page($count, 15);

		$result = $baoxiu_report_obj
			->where($where)
			->order("time DESC")
			->limit($page->firstRow . ',' . $page->listRows)
			->select();

		$department_list=$department_obj->select();   //部门信息
		foreach ($department_list as $key => $value) {
			# code...
			$department_info[$value['id']]=$value['department'];
		}
		$device_list=$device_obj->field("id,device_name")->select();
		foreach ($device_list as $key => $value) {
			# code...
			$device_info[$value['id']]=$value['device_name'];
		}

		//硬件信息
		// $specific_devices_list=$baoxiu_specific_devices_obj->select();
		// foreach ($specific_devices_list as $key => $value) {
		// 	# code...
		// 	$specific_info[$value['id']]=$value['specific_device'];
		// }

		$lists=array();
		foreach ($result as $key => $value) {
			# code...
			$user_info=$baoxiu_user_obj->field("uid,telephone")->where("uid=".$value['uid'])->find();
			$list['id']=$value['id'];
			$list['username']=$value['username'];
			$list['department']=$department_info[$value['department_id']];  //部门
			$list['desc']=$value['desc'];   //描述
			$list['device']=$device_info[$value['device_id']];
			if($value['imgs']!="" || $value['video']!=""){
				$list['imgs']=1;
			}else{
				$list['imgs']=0;
			}
			$list['time']=date("Y-m-d H:i:s",$value['time']);
			$list['repair_status']=$value['repair_status'];
			$list['repair_method']=$value['repair_method'];
			if($list['repair_method']==1){
				if($value['id']>0){
					$info=$baoxiu_replace_devices_obj->where("report_id=".$value['id'])->find();
					if($info['specific_device_id']>0){
						$specific_devices_list=$baoxiu_specific_devices_obj->where("id=".$info['specific_device_id'])->find();
						$list['replace_device']=$specific_devices_list["specific_device"];
						$list['replace_price']=$specific_devices_list["price"];
					}else{
						$list['replace_device']="";
						$list['replace_price']=0;
					}
				}else{
					$list['replace_device']="";
					$list['replace_price']=0;
				}
			}else{
				$list['replace_device']="";
				$list['replace_price']=0;
			}
			$list['telephone']=$user_info['telephone'];
			$lists[]=$list;
		}

		$this->assign("formget",$_GET);
		$this->assign("page", $page->show('Admin'));
		$this->assign("lists",$lists);
		$this->assign("device_list",$device_list);
		$this->display();
    }
    //每个报修订单的附件详情
    public function detail(){
    	$d_id=$_GET['id'];
    	$baoxiu_report_obj=M("baoxiu_report");
    	$data=array();
    	$img_list=array();
    	if($d_id){
    		$report_info=$baoxiu_report_obj->where("id=".$d_id)->find();
    		if($report_info['imgs']!=""){
    			$data['img_num']=1;
    			$imgs=explode(",", $report_info['imgs']);
    			foreach ($imgs as $key => $value) {
    				# code...
    				if($value!="" && $value!=null){
    					$list['img']="http://".$_SERVER['HTTP_HOST']."/BaoXiu/".$value;
    					$img_list[]=$list;
    				}
    			}
    		}else{
    			$data['img_num']=0;
    		}
    		if($report_info['video']!=""){
    			$data['video_num']=1;
    			$data['video']="http://".$_SERVER['HTTP_HOST']."/BaoXiu/".$report_info['video'];
    		}else{
    			$data['video_num']=0;
    			$data['video']="";
    		}
    	}
    	// echo json_encode($data);
    	$this->assign("data",$data);
    	$this->assign("img_list",$img_list);
    	$this->display();
    }

    //未接单的报修
    public function not_orders(){
    	$baoxiu_report_obj=M("baoxiu_report");
        $baoxiu_user_obj=M("baoxiu_user");
        $department_obj=M("baoxiu_department");
        $device_obj=M("baoxiu_device");

        $where_ands=array("repair_status=0");
        $fields=array(
				'start_time'=> array("field"=>"time","operator"=>">"),
				'end_time'  => array("field"=>"time","operator"=>"<"),
				'username'  => array("field"=>"username","operator"=>"="),
				'device_id'  => array("field"=>"device_id","operator"=>"="),
				'telephone'  => array("field"=>"uid","operator"=>"="),
		);
        if(IS_POST){
			foreach ($fields as $param =>$val){
				if (isset($_POST[$param]) && !empty($_POST[$param]) && $_POST[$param]!=0) {
					$operator=$val['operator'];
					$field   =$val['field'];
					if($field=="time"){
						$get=strtotime($_POST[$param]);
						$_GET[$param]=date("Y-m-d",$get);
					}else{
						if($field=="uid"){
							$info=$_POST[$param];
							$userinfo=$baoxiu_user_obj->where("telephone='".$info."'")->find();
							if($userinfo['uid']>0){
								$get=$userinfo['uid'];
							}else{
								$get=0;
							}
							$_GET[$param]=$info;
						}else{
							$get=$_POST[$param];
							$_GET[$param]=$get;
						}
					}

					
					
					if($operator=="like"){
						$get="%$get%";
					}
					array_push($where_ands, "$field $operator '$get'");
				}
			}
		}else{
			foreach ($fields as $param =>$val){
				if (isset($_GET[$param]) && !empty($_GET[$param])) {
					$operator=$val['operator'];
					$field   =$val['field'];
					if($field=="time"){
						$get=strtotime($_GET[$param]);
					}else{
						$get=$_GET[$param];
					}

					if($field=="uid"){
						$info=$_GET[$param];
						$userinfo=$baoxiu_user_obj->where("telephone='".$info."'")->find();
						if($userinfo['uid']>0){
							$get=$userinfo['uid'];
						}else{
							$get=0;
						}
					}else{
						$get=$_GET[$param];
					}

					if($operator=="like"){
						$get="%$get%";
					}
					array_push($where_ands, "$field $operator '$get'");
				}
			}
		}
		
		$where= join(" and ", $where_ands);

        $count=$baoxiu_report_obj
        	->where($where)
        	->count();

		$page = $this->page($count, 15);

		$result = $baoxiu_report_obj
			->where($where)
			->order("time DESC")
			->limit($page->firstRow . ',' . $page->listRows)
			->select();

		$department_list=$department_obj->select();   //部门信息
		foreach ($department_list as $key => $value) {
			# code...
			$department_info[$value['id']]=$value['department'];
		}
		$device_list=$device_obj->field("id,device_name")->select();
		foreach ($device_list as $key => $value) {
			# code...
			$device_info[$value['id']]=$value['device_name'];
		}

		$lists=array();
		foreach ($result as $key => $value) {
			# code...
			$user_info=$baoxiu_user_obj->field("uid,telephone")->where("uid=".$value['uid'])->find();
			$list['id']=$value['id'];
			$list['username']=$value['username'];
			$list['department']=$department_info[$value['department_id']];  //部门
			$list['desc']=$value['desc'];   //描述
			$list['device']=$device_info[$value['device_id']];
			if($value['imgs']!="" || $value['video']!=""){
				$list['imgs']=1;
			}else{
				$list['imgs']=0;
			}
			$list['time']=date("Y-m-d H:i:s",$value['time']);
			$list['repair_status']=$value['repair_status'];
			$list['repair_method']=$value['repair_method'];
			$list['telephone']=$user_info['telephone'];
			$lists[]=$list;
		}

		$this->assign("formget",$_GET);
		$this->assign("page", $page->show('Admin'));
		$this->assign("lists",$lists);
		$this->assign("device_list",$device_list);
		$this->display();
    }
    //已接单的报修
    public function have_orders(){
    	$baoxiu_report_obj=M("baoxiu_report");
        $baoxiu_user_obj=M("baoxiu_user");
        $department_obj=M("baoxiu_department");
        $device_obj=M("baoxiu_device");

        $where_ands=array("repair_status=1");
        $fields=array(
				'start_time'=> array("field"=>"time","operator"=>">"),
				'end_time'  => array("field"=>"time","operator"=>"<"),
				'username'  => array("field"=>"username","operator"=>"="),
				'device_id'  => array("field"=>"device_id","operator"=>"="),
				'telephone'  => array("field"=>"uid","operator"=>"="),
		);
        if(IS_POST){
			foreach ($fields as $param =>$val){
				if (isset($_POST[$param]) && !empty($_POST[$param]) && $_POST[$param]!=0) {
					$operator=$val['operator'];
					$field   =$val['field'];
					if($field=="time"){
						$get=strtotime($_POST[$param]);
						$_GET[$param]=date("Y-m-d",$get);
					}else{
						if($field=="uid"){
							$info=$_POST[$param];
							$userinfo=$baoxiu_user_obj->where("telephone='".$info."'")->find();
							if($userinfo['uid']>0){
								$get=$userinfo['uid'];
							}else{
								$get=0;
							}
							$_GET[$param]=$info;
						}else{
							$get=$_POST[$param];
							$_GET[$param]=$get;
						}
					}

					
					
					if($operator=="like"){
						$get="%$get%";
					}
					array_push($where_ands, "$field $operator '$get'");
				}
			}
		}else{
			foreach ($fields as $param =>$val){
				if (isset($_GET[$param]) && !empty($_GET[$param])) {
					$operator=$val['operator'];
					$field   =$val['field'];
					if($field=="time"){
						$get=strtotime($_GET[$param]);
					}else{
						$get=$_GET[$param];
					}

					if($field=="uid"){
						$info=$_GET[$param];
						$userinfo=$baoxiu_user_obj->where("telephone='".$info."'")->find();
						if($userinfo['uid']>0){
							$get=$userinfo['uid'];
						}else{
							$get=0;
						}
					}else{
						$get=$_GET[$param];
					}

					if($operator=="like"){
						$get="%$get%";
					}
					array_push($where_ands, "$field $operator '$get'");
				}
			}
		}
		
		$where= join(" and ", $where_ands);

        $count=$baoxiu_report_obj
        	->where($where)
        	->count();

		$page = $this->page($count, 15);

		$result = $baoxiu_report_obj
			->where($where)
			->order("time DESC")
			->limit($page->firstRow . ',' . $page->listRows)
			->select();

		$department_list=$department_obj->select();   //部门信息
		foreach ($department_list as $key => $value) {
			# code...
			$department_info[$value['id']]=$value['department'];
		}
		$device_list=$device_obj->field("id,device_name")->select();
		foreach ($device_list as $key => $value) {
			# code...
			$device_info[$value['id']]=$value['device_name'];
		}

		$lists=array();
		foreach ($result as $key => $value) {
			# code...
			$user_info=$baoxiu_user_obj->field("uid,telephone")->where("uid=".$value['uid'])->find();
			$list['id']=$value['id'];
			$list['username']=$value['username'];
			$list['department']=$department_info[$value['department_id']];  //部门
			$list['desc']=$value['desc'];   //描述
			$list['device']=$device_info[$value['device_id']];
			if($value['imgs']!="" || $value['video']!=""){
				$list['imgs']=1;
			}else{
				$list['imgs']=0;
			}
			$list['time']=date("Y-m-d H:i:s",$value['time']);
			$list['repair_status']=$value['repair_status'];
			$list['repair_method']=$value['repair_method'];
			$list['telephone']=$user_info['telephone'];
			$lists[]=$list;
		}

		$this->assign("formget",$_GET);
		$this->assign("page", $page->show('Admin'));
		$this->assign("lists",$lists);
		$this->assign("device_list",$device_list);
		$this->display();
    }
    //已完成的订单
    public function finished_orders(){
    	$baoxiu_report_obj=M("baoxiu_report");
        $baoxiu_user_obj=M("baoxiu_user");
        $department_obj=M("baoxiu_department");
        $device_obj=M("baoxiu_device");
        $baoxiu_replace_devices_obj=M("baoxiu_replace_devices");
        $baoxiu_specific_devices_obj=M("baoxiu_specific_devices");

        $where_ands=array("repair_status=2");
        $fields=array(
				'start_time'=> array("field"=>"time","operator"=>">"),
				'end_time'  => array("field"=>"time","operator"=>"<"),
				'username'  => array("field"=>"username","operator"=>"="),
				'device_id'  => array("field"=>"device_id","operator"=>"="),
				'telephone'  => array("field"=>"uid","operator"=>"="),
		);
        if(IS_POST){
			foreach ($fields as $param =>$val){
				if (isset($_POST[$param]) && !empty($_POST[$param]) && $_POST[$param]!=0) {
					$operator=$val['operator'];
					$field   =$val['field'];
					if($field=="time"){
						$get=strtotime($_POST[$param]);
						$_GET[$param]=date("Y-m-d",$get);
					}else{
						if($field=="uid"){
							$info=$_POST[$param];
							$userinfo=$baoxiu_user_obj->where("telephone='".$info."'")->find();
							if($userinfo['uid']>0){
								$get=$userinfo['uid'];
							}else{
								$get=0;
							}
							$_GET[$param]=$info;
						}else{
							$get=$_POST[$param];
							$_GET[$param]=$get;
						}
					}

					
					
					if($operator=="like"){
						$get="%$get%";
					}
					array_push($where_ands, "$field $operator '$get'");
				}
			}
		}else{
			foreach ($fields as $param =>$val){
				if (isset($_GET[$param]) && !empty($_GET[$param])) {
					$operator=$val['operator'];
					$field   =$val['field'];
					if($field=="time"){
						$get=strtotime($_GET[$param]);
					}else{
						$get=$_GET[$param];
					}

					if($field=="uid"){
						$info=$_GET[$param];
						$userinfo=$baoxiu_user_obj->where("telephone='".$info."'")->find();
						if($userinfo['uid']>0){
							$get=$userinfo['uid'];
						}else{
							$get=0;
						}
					}else{
						$get=$_GET[$param];
					}

					if($operator=="like"){
						$get="%$get%";
					}
					array_push($where_ands, "$field $operator '$get'");
				}
			}
		}
		
		$where= join(" and ", $where_ands);

        $count=$baoxiu_report_obj
        	->where($where)
        	->count();

		$page = $this->page($count, 15);

		$result = $baoxiu_report_obj
			->where($where)
			->order("time DESC")
			->limit($page->firstRow . ',' . $page->listRows)
			->select();

		$department_list=$department_obj->select();   //部门信息
		foreach ($department_list as $key => $value) {
			# code...
			$department_info[$value['id']]=$value['department'];
		}
		$device_list=$device_obj->field("id,device_name")->select();
		foreach ($device_list as $key => $value) {
			# code...
			$device_info[$value['id']]=$value['device_name'];
		}

		//硬件信息
		// $specific_devices_list=$baoxiu_specific_devices_obj->select();
		// foreach ($specific_devices_list as $key => $value) {
		// 	# code...
		// 	$specific_info[$value['id']]=$value['specific_device'];
		// }

		$lists=array();
		foreach ($result as $key => $value) {
			# code...
			$user_info=$baoxiu_user_obj->field("uid,telephone")->where("uid=".$value['uid'])->find();
			$list['id']=$value['id'];
			$list['username']=$value['username'];
			$list['department']=$department_info[$value['department_id']];  //部门
			$list['desc']=$value['desc'];   //描述
			$list['device']=$device_info[$value['device_id']];
			if($value['imgs']!="" || $value['video']!=""){
				$list['imgs']=1;
			}else{
				$list['imgs']=0;
			}
			$list['time']=date("Y-m-d H:i:s",$value['time']);
			$list['repair_status']=$value['repair_status'];
			$list['repair_method']=$value['repair_method'];
			if($list['repair_method']==1){
				if($value['id']>0){
					$info=$baoxiu_replace_devices_obj->where("report_id=".$value['id'])->find();
					if($info['specific_device_id']>0){
						$specific_devices_list=$baoxiu_specific_devices_obj->where("id=".$info['specific_device_id'])->find();
						$list['replace_device']=$specific_devices_list["specific_device"];
						$list['replace_price']=$specific_devices_list["price"];
					}else{
						$list['replace_device']="";
						$list['replace_price']=0;
					}
				}else{
					$list['replace_device']="";
					$list['replace_price']=0;
				}
			}else{
				$list['replace_device']="";
				$list['replace_price']=0;
			}
			$list['telephone']=$user_info['telephone'];
			$lists[]=$list;
		}

		$this->assign("formget",$_GET);
		$this->assign("page", $page->show('Admin'));
		$this->assign("lists",$lists);
		$this->assign("device_list",$device_list);
		$this->display();
    }

    //管理员推送
    public function push(){
    	$rid=$_GET['rid'];   //订单id
    	//获取订单消息
    	$baoxiu_report_obj=M("baoxiu_report");
        $baoxiu_user_obj=M("baoxiu_user");
        $department_obj=M("baoxiu_department");
        $device_obj=M("baoxiu_device");
        $department_duty_obj=M("baoxiu_duty_department");

        $where['id']=$rid;
        $order = $baoxiu_report_obj
			->where($where)
			->order("time DESC")
			->find();

		$department_list=$department_obj->select();   //部门信息
		foreach ($department_list as $key => $value) {
			# code...
			$department_info[$value['id']]=$value['department'];
		}

		$device_list=$device_obj->field("id,device_name")->select();
		foreach ($device_list as $key => $value) {
			# code...
			$device_info[$value['id']]=$value['device_name'];
		}

		$user_info=$baoxiu_user_obj->field("uid,telephone")->where("uid=".$order['uid'])->find();
		$order['department']=$department_info[$order['department_id']];  //部门
		$order['device']=$device_info[$order['device_id']];
		// if($order['imgs']!="" || $order['video']!=""){
		// 	$order['imgs']=1;
		// }else{
		// 	$order['imgs']=0;
		// }
		$order['time']=date("Y-m-d H:i:s",$order['time']);
		$order['telephone']=$user_info['telephone'];

		$this->assign("order",$order);

		//用户
		$users=$baoxiu_user_obj->field("uid,username,telephone")->where("role=2")->select();
		foreach ($users as $key => $value) {
			# code...
			$users[$key]['department']="";
			$duty_info=$department_duty_obj->where("uid=".$value['uid'])->select();
            foreach ($duty_info as $key1 => $value1) {
                # code...
                $users[$key]['department']=$users[$key]['department']."&nbsp;".$department_info[$value1['department']];
            }
		}
		$this->assign("users",$users);
    	$this->assign("rid",$rid);
    	$this->display();
    }

   	//提交推送
   	public function do_push(){
   		$baoxiu_report_obj=M("baoxiu_report");
   		$rid=$_POST['rid'];
   		$uid=$_POST['uid'];   //工程师id
   		$data['engineer_uid']=$uid;
    	$push_data = array("category"=>"3","report_id"=>$rid);
    	if($uid){
    		$baoxiu_report_obj->where("id=".$rid)->save($data);
    		try{
				$user_info=M("baoxiu_user")->where("uid=".$uid)->find();
				$result=$this->push_msg($user_info['telephone'],"管理员给您分配了新的任务",$push_data);
				// $this->error($result);
				// $result=json_decode($result,true);
				// if(){
					$this->success("推送成功");
				// }else{
				// 	$this->error("推送失败")
				// }
			}catch(Exception $e){
				$this->error("推送出错");
			}
    	}else{
    		$this->error("请选择要推送的工程师");
    	}
		
   	}

    //消息推送
    public function push_msg($alias,$notification,$data)
	{
		vendor('JPush.JPush','simplewind/Core/Library/Vendor/jpush-api-php-client-3.3.3/src','.php');
		$app_key = '90def74ba7fef613f4b38875';
		$master_secret = 'ad3fe434d4aaafc01fce1613';

		$client = new \JPush($app_key, $master_secret);

		$result = $client->push()
					     ->setPlatform(array('ios', 'android'))
					     ->addAlias($alias)
					     ->setNotificationAlert('Hi, JPush')
					     ->addAndroidNotification($notification, "报障平台", 1, $data)
					     ->addIosNotification("报障平台", '', \JPush::DISABLE_BADGE, true, 'iOS category', $data)
					     ->send();
	    return json_encode($result);
	}

    //下载
    public function download(){
		vendor('Classes.PHPExcel','simplewind/Core/Library/Vendor','.php');//导入类库
		vendor('Classes.PHPExcel.IOFactory','simplewind/Core/Library/Vendor','.php');
		vendor('Classes.PHPExcel.Reader.Excel2007','simplewind/Core/Library/Vendor','.php');
		vendor('Classes.PHPExcel.Reader.Excel5','simplewind/Core/Library/Vendor','.php');


		$objPHPExcel = new \PHPExcel();  
		    // Set properties    
		    $objPHPExcel->getProperties()->setCreator("ctos")  
		            ->setLastModifiedBy("ctos")  
		            ->setTitle("Office 2007 XLSX Test Document")  
		            ->setSubject("Office 2007 XLSX Test Document")  
		            ->setDescription("Test document for Office 2007 XLSX, generated using PHP classes.")  
		            ->setKeywords("office 2007 openxml php")  
		            ->setCategory("Test result file");  
  
	    // set width    
	    $objPHPExcel->getActiveSheet()->getColumnDimension('A')->setWidth(20);  
	    $objPHPExcel->getActiveSheet()->getColumnDimension('B')->setWidth(20);
	    $objPHPExcel->getActiveSheet()->getColumnDimension('C')->setWidth(20);  
	    $objPHPExcel->getActiveSheet()->getColumnDimension('D')->setWidth(20);
	    $objPHPExcel->getActiveSheet()->getColumnDimension('E')->setWidth(20);
	    $objPHPExcel->getActiveSheet()->getColumnDimension('F')->setWidth(20);  
	    $objPHPExcel->getActiveSheet()->getColumnDimension('G')->setWidth(20);
	    $objPHPExcel->getActiveSheet()->getColumnDimension('H')->setWidth(20);
	    $objPHPExcel->getActiveSheet()->getColumnDimension('I')->setWidth(20);
	    $objPHPExcel->getActiveSheet()->getColumnDimension('J')->setWidth(20);
	  
	    // 设置行高度    
	    $objPHPExcel->getActiveSheet()->getRowDimension('1')->setRowHeight(22);  
	  
	    $objPHPExcel->getActiveSheet()->getRowDimension('2')->setRowHeight(20);  
	  
	    // 字体和样式  
	    $objPHPExcel->getActiveSheet()->getDefaultStyle()->getFont()->setSize(10);  
	    $objPHPExcel->getActiveSheet()->getStyle('A2:J2')->getFont()->setBold(true);  
	    $objPHPExcel->getActiveSheet()->getStyle('A1')->getFont()->setBold(true);  
	  
	    $objPHPExcel->getActiveSheet()->getStyle('A2:J2')->getAlignment()->setHorizontal(\PHPExcel_Style_Alignment::HORIZONTAL_CENTER);  
	    $objPHPExcel->getActiveSheet()->getStyle('A2:J2')->getBorders()->getAllBorders()->setBorderStyle(\PHPExcel_Style_Border::BORDER_THIN);  
	  
	    // 设置水平居中    
	    // $objPHPExcel->getActiveSheet()->getStyle('A1')->getAlignment()->setHorizontal(\PHPExcel_Style_Alignment::HORIZONTAL_CENTER);  
	    $objPHPExcel->getActiveSheet()->getStyle('A')->getAlignment()->setHorizontal(\PHPExcel_Style_Alignment::HORIZONTAL_CENTER);  
	    $objPHPExcel->getActiveSheet()->getStyle('B')->getAlignment()->setHorizontal(\PHPExcel_Style_Alignment::HORIZONTAL_CENTER);  
	    $objPHPExcel->getActiveSheet()->getStyle('C')->getAlignment()->setHorizontal(\PHPExcel_Style_Alignment::HORIZONTAL_CENTER);  
	    $objPHPExcel->getActiveSheet()->getStyle('D')->getAlignment()->setHorizontal(\PHPExcel_Style_Alignment::HORIZONTAL_CENTER);
	    $objPHPExcel->getActiveSheet()->getStyle('E')->getAlignment()->setHorizontal(\PHPExcel_Style_Alignment::HORIZONTAL_CENTER); 
	    $objPHPExcel->getActiveSheet()->getStyle('F')->getAlignment()->setHorizontal(\PHPExcel_Style_Alignment::HORIZONTAL_CENTER);   
	    $objPHPExcel->getActiveSheet()->getStyle('G')->getAlignment()->setHorizontal(\PHPExcel_Style_Alignment::HORIZONTAL_CENTER); 
	    $objPHPExcel->getActiveSheet()->getStyle('H')->getAlignment()->setHorizontal(\PHPExcel_Style_Alignment::HORIZONTAL_CENTER);
	    $objPHPExcel->getActiveSheet()->getStyle('I')->getAlignment()->setHorizontal(\PHPExcel_Style_Alignment::HORIZONTAL_CENTER); 
	    $objPHPExcel->getActiveSheet()->getStyle('J')->getAlignment()->setHorizontal(\PHPExcel_Style_Alignment::HORIZONTAL_CENTER);
	   
	  
	    //  合并  
	    $objPHPExcel->getActiveSheet()->mergeCells('A1:H1');  
	  
	    // 表头  
	    $objPHPExcel->setActiveSheetIndex(0)  
	            ->setCellValue('A1', "报修平台订单信息报表")  
	            ->setCellValue('A2', '用户名')  
	            ->setCellValue('B2', '所在部门')  
	            ->setCellValue('C2', '问题描述')  
	            ->setCellValue('D2', '故障设备')
	            ->setCellValue('E2', '报修时间')  
	            ->setCellValue('F2', '维修状态')  
	            ->setCellValue('G2', '维修方式')
	            ->setCellValue('H2', '维修状态')  
	            ->setCellValue('I2', '维修方式')
	            ->setCellValue('J2', '联系电话');
           
	    $baoxiu_report_obj=M("baoxiu_report");
		$baoxiu_user_obj=M("baoxiu_user");
        $department_obj=M("baoxiu_department");
        $device_obj=M("baoxiu_device");
        $baoxiu_replace_devices_obj=M("baoxiu_replace_devices");
        $baoxiu_specific_devices_obj=M("baoxiu_specific_devices");

	    $type=$_GET['type'];
	    if(empty($type)){
	    	$where_ands=array();
	    }else if($type==0){
	    	$where_ands=array("repair_status=0");
	    }else if($type==1){
	    	$where_ands=array("repair_status=1");
	    }else{
	    	$where_ands=array("repair_status=2");
	    }
        $fields=array(
				'start_time'=> array("field"=>"time","operator"=>">"),
				'end_time'  => array("field"=>"time","operator"=>"<"),
				'username'  => array("field"=>"username","operator"=>"="),
				'device_id'  => array("field"=>"device_id","operator"=>"="),
				'telephone'  => array("field"=>"uid","operator"=>"="),
		);
        foreach ($fields as $param =>$val){
			if (isset($_GET[$param]) && !empty($_GET[$param]) && $_GET[$param]!=0) {
				$operator=$val['operator'];
				$field   =$val['field'];
				// $get=$_GET[$param];
				if($field=="time"){
					$get=strtotime($_GET[$param]);
				}else{
					if($field=="telephone"){
						$info=$_GET[$param];
						$userinfo=$baoxiu_user_obj->where("telephone='".$info."'")->find();
						if($userinfo['uid']>0){
							$get=$userinfo['uid'];
						}else{
							$get=0;
						}
					}else{
						$get=$_GET[$param];
					}
				}
				if($operator=="like"){
					$get="%$get%";
				}
				array_push($where_ands, "$field $operator '$get'");
			}
		}

		$where= join(" and ", $where_ands);

		$result = $baoxiu_report_obj
			->where($where)
			->order("time DESC")
			->select();

		$department_list=$department_obj->select();   //部门信息
		foreach ($department_list as $key => $value) {
			# code...
			$department_info[$value['id']]=$value['department'];
		}

		$device_list=$device_obj->field("id,device_name")->select();
		foreach ($device_list as $key => $value) {
			# code...
			$device_info[$value['id']]=$value['device_name'];
		}

		$repair_state_info=array('0'=>'未接单','1'=>'已接单','2'=>'已完成');
		$repair_method_info=array('0'=>'调试','1'=>'换件');
	    // 内容 
	    $num_count=0;
	    $i = 0; 
	    foreach ($result  as $key => $value)
        {
        	if($value['repair_method']==1){
				if($value['id']>0){
					$info=$baoxiu_replace_devices_obj->where("report_id=".$value['id'])->find();
					if($info['specific_device_id']>0){
						$specific_devices_list=$baoxiu_specific_devices_obj->where("id=".$info['specific_device_id'])->find();
						$list['replace_device']=$specific_devices_list["specific_device"];
						$list['replace_price']=$specific_devices_list["price"];
					}else{
						$list['replace_device']="";
						$list['replace_price']=0;
					}
				}else{
					$list['replace_device']="";
					$list['replace_price']=0;
				}
			}else{
				$list['replace_device']="";
				$list['replace_price']=0;
			}
			$num_count+=$list['replace_price'];

        	$user_info=$baoxiu_user_obj->field("uid,telephone")->where("uid=".$value['uid'])->find();

            $objPHPExcel->getActiveSheet(0)->setCellValue('A' . ($i + 3), mb_convert_encoding($value['username'], "utf-8" , "auto"));  

            $objPHPExcel->getActiveSheet(0)->setCellValue('B' . ($i + 3), mb_convert_encoding($department_info[$value['department_id']], "utf-8" , "auto"));  
            $objPHPExcel->getActiveSheet(0)->setCellValue('C' . ($i + 3), mb_convert_encoding($value['desc'], "utf-8" , "auto"));  
            $objPHPExcel->getActiveSheet(0)->setCellValue('D' . ($i + 3), mb_convert_encoding($device_info[$value['device_id']], "utf-8" , "auto"));

            $objPHPExcel->getActiveSheet(0)->setCellValue('E' . ($i + 3), date("Y-m-d H:i:s",$value['time']));  
            $objPHPExcel->getActiveSheet(0)->setCellValue('F' . ($i + 3), mb_convert_encoding($repair_state_info[$value['repair_status']], "utf-8" , "auto"));  
            $objPHPExcel->getActiveSheet(0)->setCellValue('G' . ($i + 3), mb_convert_encoding($repair_method_info[$value['repair_method']], "utf-8" , "auto"));
            $objPHPExcel->getActiveSheet(0)->setCellValue('H' . ($i + 3), mb_convert_encoding($list['replace_device'], "utf-8" , "auto"));
            $objPHPExcel->getActiveSheet(0)->setCellValue('I' . ($i + 3), $list['replace_price']);
            $objPHPExcel->getActiveSheet(0)->setCellValue('J' . ($i + 3), mb_convert_encoding($user_info['telephone'], "utf-8" , "auto"));
            
        
            $objPHPExcel->getActiveSheet()->getStyle('A' . ($i + 3) . ':J' . ($i + 3))->getAlignment()->setVertical(\PHPExcel_Style_Alignment::VERTICAL_CENTER);  
            $objPHPExcel->getActiveSheet()->getStyle('A' . ($i + 3) . ':J' . ($i + 3))->getBorders()->getAllBorders()->setBorderStyle(\PHPExcel_Style_Border::BORDER_THIN);  
            $objPHPExcel->getActiveSheet()->getRowDimension($i + 3)->setRowHeight(16);  
            $i++;
        }
        /*--------最后添加总的修改价格----------*/
        $objPHPExcel->getActiveSheet(0)->setCellValue('A' . ($i + 3), "");  

        $objPHPExcel->getActiveSheet(0)->setCellValue('B' . ($i + 3), "");  
        $objPHPExcel->getActiveSheet(0)->setCellValue('C' . ($i + 3), "");  
        $objPHPExcel->getActiveSheet(0)->setCellValue('D' . ($i + 3), "");
        $objPHPExcel->getActiveSheet(0)->setCellValue('E' . ($i + 3), "");  
        $objPHPExcel->getActiveSheet(0)->setCellValue('F' . ($i + 3), "");  
        $objPHPExcel->getActiveSheet(0)->setCellValue('G' . ($i + 3), "");
        $objPHPExcel->getActiveSheet(0)->setCellValue('H' . ($i + 3), "");
        $objPHPExcel->getActiveSheet(0)->setCellValue('I' . ($i + 3), mb_convert_encoding("总价:".$num_count, "utf-8" , "auto"));
        $objPHPExcel->getActiveSheet(0)->setCellValue('J' . ($i + 3),"");
        
        $objPHPExcel->getActiveSheet()->getStyle('A' . ($i + 3) . ':J' . ($i + 3))->getAlignment()->setVertical(\PHPExcel_Style_Alignment::VERTICAL_CENTER);  
        $objPHPExcel->getActiveSheet()->getStyle('A' . ($i + 3) . ':J' . ($i + 3))->getBorders()->getAllBorders()->setBorderStyle(\PHPExcel_Style_Border::BORDER_THIN);  
        $objPHPExcel->getActiveSheet()->getRowDimension($i + 3)->setRowHeight(16);  
   
	    // Rename sheet    
	    $objPHPExcel->getActiveSheet()->setTitle("报修平台");  
	  
	    // Set active sheet index to the first sheet, so Excel opens this as the first sheet    
	    $objPHPExcel->setActiveSheetIndex(0);  
	  
	    // 输出  
	    ob_end_clean();
	    header('Content-Type: application/vnd.ms-excel');  
	    header('Content-Disposition: attachment;filename="' . "orders_forms" . '.xls"');  
	    header('Cache-Control: max-age=0');  
	  
	    $objWriter = \PHPExcel_IOFactory::createWriter($objPHPExcel, 'Excel5');  
	    $objWriter->save('php://output'); 
	    exit; 
    }
}