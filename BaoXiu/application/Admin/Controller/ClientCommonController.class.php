<?php
namespace Admin\Controller;
use Common\Controller\HomeBaseController;


class ClientCommonController extends HomeBaseController
{
	/*
	上传故障信息
	上传成功后返回记录id
	*/

	public function report()
	{
		$json["status"] = "0";
		$device_id = I("param.device_id");
		$desc = I("param.desc");
		$rid = intval(I("param.uid"));
		$report_username = I("param.username");
		$time = time();

		$baoxiu_report = M("baoxiu_report");
		$baoxiu_user = M("baoxiu_user");
		$department = $baoxiu_user->where("uid=" . $rid)->getField("department");
		$flag=false;
		if($device_id != null && $desc != null && $rid != null)
		{
			$info["desc"] = $desc;
			$info["device_id"] = $device_id;
			$info["uid"] = $rid;
			$info["username"] = $report_username;
			$info["time"] = $time;
			$info["department_id"] = $department;
			$result = $baoxiu_report->add($info);
			
			if($result){
				$json["report_id"] = $result;
				$json["status"] = "1";
				$flag=true;

				

			}else{
				$json["report_id"] = 0;
				$json["status"] = "0";
				$json["alias"] = "";
			}
		}else{
			$json["report_id"] = 0;
			$json["status"] = "0";
			$json["alias"] = "";
		}

		/*
		将信息推送到工程师
		*/

		if($flag){
			$alias = $this->get_engineer_telephone($department);
			if($this->get_alias_state($alias))
			{
				$push_data = array("category"=>"2","report_id"=>$result);
				$push_result = $this->push_msg($alias,"有客户提交新的维修请求",$push_data);
				$json["push_result"] = $push_result;
				$json["alias"] = $alias;
			}
			
		}
		exit(json_encode($json));
	}

	public function report_android()
	{
		$json["status"] = "0";
		$device_id = I("param.device_id");
		$desc = I("param.desc");
		$rid = intval(I("param.uid"));
		$report_username = I("param.username");
		$time = time();

		$baoxiu_report = M("baoxiu_report");
		$baoxiu_user = M("baoxiu_user");
		$department = $baoxiu_user->where("uid=" . $rid)->getField("department");
		$flag=false;
		if($device_id != null && $desc != null && $rid != null)
		{
			$info["desc"] = $desc;
			$info["device_id"] = $device_id;
			$info["uid"] = $rid;
			$info["username"] = $report_username;
			$info["time"] = $time;
			$info["department_id"] = $department;
			$result = $baoxiu_report->add($info);
			
			if($result){
				$json["report_id"] = $result;
				$json["status"] = "1";
				$flag=true;


				

			}else{
				$json["report_id"] = 0;
				$json["status"] = "0";
				$json["alias"] = "";
			}
		}else{
			$json["report_id"] = 0;
			$json["status"] = "0";
			$json["alias"] = "";
		}
		exit(json_encode($json));
	}

	public function push_android()
	{
		$json["status"] = "0";
		$department = I("post.department");
		$report_id = I("post.report_id");
		$alias = $this->get_engineer_telephone($department);
		if($this->get_alias_state($alias))
		{
			$push_data = array("category"=>"2","report_id"=>$report_id);
			$push_result = $this->push_msg($alias,"有客户提交新的维修请求",$push_data);
			$json["push_result"] = $push_result;
			$json["alias"] = $alias;
		}

		$json["status"] = "1";
		exit(json_encode($json));
			
	}
	//查询alias绑定设备状态
	public function get_alias_state($alias){
		vendor('JPush.JPush','simplewind/Core/Library/Vendor/jpush-api-php-client-3.3.3/src','.php');
		$app_key = '90def74ba7fef613f4b38875';
		$master_secret = 'ad3fe434d4aaafc01fce1613';

		$client = new \JPush($app_key, $master_secret);
		$device=$client->device();
		$result=$device->getAliasDevices($alias,"ios,android");
		$rids = $result->data->registration_ids;
		if(count($rids) == 0)
		{
			return false;
		}
		else
		{
			return true;
		}
	}

	public function upload_img()
	{
		$json = array();
		$json["status"] = "0";
		$rid = intval(I("param.report_id"));
		$img = I("param.img");

		$img_name = uniqid() . ".jpg";//文件名
		$path = "data/upload/images/" . $img_name;
		$len = file_put_contents($path, base64_decode($img));

		if($len != 0 )
		{
			$baoxiu_report = M("baoxiu_report");
			$imgs = $baoxiu_report->where("id=" . $rid)->getField("imgs");
			$img_arr = explode(",", $imgs);
			$img_save = "";
			if(strlen($img_arr[0]) != 0)
			{
				foreach ($img_arr as $value) 
				{
					$img_save = $img_save . $value . ",";
				}
			}
			$img_save = $img_save . $path;
			$baoxiu_report->where("id=" . $rid)->setField("imgs",$img_save);
			$json["status"] = "1";
			$json["path"] = $path;

		}
		exit(json_encode($json));
	}

	/*
	上传视频
	*/
	public function upload_video()
	{
		$json = array();
		$json["status"] = "0";
		$rid = intval(I("param.report_id"));
		$video = I("param.video");

		$video_name = uniqid() . ".mp4";
		$path = $path = "data/upload/videos/" . $video_name;

		$len = file_put_contents($path, base64_decode($video));
		if($len != 0)
		{
			$baoxiu_report = M("baoxiu_report");
			$baoxiu_report->where("id=" . $rid)->setField("video",$path);
			$json["status"] = "1";
			$json["path"] = $path;
		}

		exit(json_encode($json));
	}


	/*
	筛选维修列表
	时间全部以长度为10的时间戳
	*/
	public function get_list_by_filter()
	{
		$json = array();
		$json["status"] = "0";
		$json["data"] = array();
		$role = I("param.role");//根据不同的角色进行筛选
		

		//公共条件
		$start = intval(I("param.start"));//数据库返回记录的开始index
		$limit = intval(I("param.limit"));//数据库中的limit
		$start_time = intval(I("param.start_time"));//开始时间
		$end_time = intval(I("param.end_time"));//结束时间
		$device_id = intval(I("param.device_id"));

		$baoxiu_report = M("baoxiu_report");
		$baoxiu_device = M("baoxiu_device");
		$baoxiu_user = M("baoxiu_user");
		$baoxiu_department = M("baoxiu_department");

		if($role == "1")
		{
			//普通用户发起检索,普通用户只能查看自己的记录
			$uid = I("param.uid");
			$sql = "uid=" . $uid;
			$department_id = $baoxiu_user->where("uid=" . $uid)->getField("department");
			$department_name = $baoxiu_department->where("id=" . $department_id)->getField("department");
			//普通用户筛选有2个条件
			if(!empty($device_id))
			{
				$sql = $sql . " and device_id=" . $device_id;
			}
			if(!empty($start_time) && !empty($end_time) && $end_time >= $start_time)
			{
				$sql = $sql . " and time>=" . $start_time . " and time <=" . $end_time;
			}
			$result = $baoxiu_report->where($sql)->order("time desc")->limit($start,$limit)->select();
			$len = count($result);
			for($i = 0 ; $i < $len ; $i++)
			{
				$did = $result[$i]["device_id"];
				$device_name = $baoxiu_device->where("id=" . $did)->getField("device_name");
				$result[$i]["device_name"] = $device_name;
				$result[$i]["department_id"] = $department_id;
				$result[$i]["department_name"] = $department_name;
				$result[$i]["replace_device"] = "";
				if($result[$i]["engineer_over"] == 1)
				{
					$result[$i]["replace_device"] = $this->get_replace_device($result[$i]["id"]);
				}
				$result[$i]["telephone"] = $this->get_user_telephone($result[$i]["uid"]);
				array_push($json["data"], $result[$i]);
			}
		}
		elseif ($role == "2")
		{
			//工程师筛选有4个条件，工程师可以查看任何普通用户提交的报修记录
			/*
			设备名称 时间 部门 客户姓名
			*/
			$department = intval(I("param.department_id"));
			$username = I("param.username");
			$sql = "";
			if(!empty($device_id))
			{
				$sql = $sql . " device_id=" . $device_id;
			}
			if(!empty($start_time) && !empty($end_time) && $end_time >= $start_time)
			{
				if($sql == "")
				{
					$sql = $sql . " time>=" . $start_time . " and time <=" . $end_time;
				}
				else
				{
					$sql = $sql . " and time>=" . $start_time . " and time <=" . $end_time;
				}
			}
			if(!empty($department))
			{
				if($sql == "")
				{
					$sql = $sql . " department_id=" . $department;
				}
				else
				{
					$sql = $sql . " and department_id=" . $department;
				}
			}
			if(!empty($username))
			{
				if($sql == "")
				{
					$sql = $sql . " username like '%" . urldecode($username) . "%'";
				}
				else
				{
					$sql = $sql . " and username like '%" . urldecode($username) . "%'";
				}
				
			}
			$result = $baoxiu_report->where($sql)->order("time desc")->limit($start,$limit)->select();
			$len = count($result);
			for($i = 0 ; $i < $len ; $i++)
			{
				$did = $result[$i]["device_id"];
				$device_name = $baoxiu_device->where("id=" . $did)->getField("device_name");
				$result[$i]["device_name"] = $device_name;

				$result[$i]["replace_device"] = "";
				if($result[$i]["engineer_over"] == 1)
				{
					$result[$i]["replace_device"] = $this->get_replace_device($result[$i]["id"]);
				}
				$result[$i]["telephone"] = $this->get_user_telephone($result[$i]["uid"]);
				array_push($json["data"], $result[$i]);
			}
			$json["sql"] = $sql;
		}	
		$json["status"] = "1";	
		exit(json_encode($json));
	}

	/*
	获取评价详情
	*/
	public function get_evaluate_detail()
	{
		$json["status"] = "0";
		$report_id = intval(I("param.report_id"));
		$baoxiu_comment = M("baoxiu_comment");
		$result = $baoxiu_comment->where("report_id=" . $report_id)->select();
		
		$json["status"] = "1";
		$json["id"] = $result[0]["id"];
		$json["comment1"] = $result[0]["comment1"];
		$json["comment2"] = $result[0]["comment2"];
		$json["comment3"] = $result[0]["comment3"];
		$json["comment4"] = $result[0]["comment4"];
		$json["comment5"] = $result[0]["comment5"];
		$json["score"] = $result[0]["score"];
		$json["time"] = $result[0]["time"];
		exit(json_encode($json));
	}

	/*
	获得保修记录的列表
	*/
	public function get_report_list_by_user()
	{
		$json["status"] = "0";
		$json["data"] = array();
		$role = intval(I("param.role"));
		$uid = intval(I("param.uid"));
		$start = intval(I("param.start"));
		$limit = intval(I("param.limit"));
		$baoxiu_report = M("baoxiu_report");
		$result = null;
		if($role == 2)
		{

			$type = intval(I("param.type"));

			$json["type"] = $type;
			$baoxiu_duty_department = M("baoxiu_duty_department");
			$departments = $baoxiu_duty_department->where("uid=" . $uid)->select();
			$where_set = "";
			$count = count($departments);
			for($i = 0 ; $i < $count ; $i++)
			{
				$where_set = $where_set . "," . $departments[$i]["department"];
			}
			$where_set = substr($where_set, 1);
			// $sql = "engineer_uid=" . $uid . " or department_id in (" . $where_set . ") and repair_status=0" .;
			$sql = "(department_id in (" . $where_set . ") or engineer_uid=".$uid . ")";
		    if($type == 0)
		    {
		    	//全部
		    }
			else if($type ==1)
			{
				//未接单
				$sql = $sql . " and repair_status=0";
			}
			else if($type == 2)
			{
				//已接单
				$sql = $sql . " and repair_status != 0 and engineer_over !=1";
			}
			else if($type == 3)
			{
				//已完单
				$sql = $sql . " and engineer_over=1";
			}
			$json["sql"] = $sql;
			$result = $baoxiu_report->where($sql)->order("time desc")->limit($start,$limit)->select();
		}
		else
		{
			$result = $baoxiu_report->where("uid=" . $uid)->order("time desc")->limit($start,$limit)->select();
		}
	
		$len = count($result);
		$baoxiu_device = M("baoxiu_device");
		for($i = 0 ; $i < $len ; $i++)
		{

			$device_name = $baoxiu_device->where("id=" . $result[$i]["device_id"])->getField("device_name");
			$result[$i]["device_name"] = $device_name;
			$result[$i]["replace_device"] = "";
			if($result[$i]["engineer_over"] == 1)
			{
				$result[$i]["replace_device"] = $this->get_replace_device($result[$i]["id"]);
			}
			$result[$i]["telephone"] = $this->get_user_telephone($result[$i]["uid"]);
			array_push($json["data"], $result[$i]);
		}
		$json["status"] = "1";
		exit(json_encode($json));
	}



	/*
	评价
	对某个单子进行评价
	*/
	public function evaluate()
	{
		$json["status"] = "0";
		$rid = I("param.report_id");

		$score_total = 0;
		$c1 = intval(I("param.comment1"));
		$c2 = intval(I("param.comment2"));
		$c3 = intval(I("param.comment3"));
		$c4 = intval(I("param.comment4"));
		$c5 = intval(I("param.comment5"));
		$time = time();

		if($c1 == 1)
		{
			$score_total += 20;
		}
		if($c2 == 1)
		{
			$score_total += 20;
		}
		if($c3 == 1)
		{
			$score_total += 20;
		}
		if($c4 == 1)
		{
			$score_total += 20;
		}
		if($c5 == 1)
		{
			$score_total += 20;
		}

		$info["report_id"] = $rid;
		$info["comment1"] = $c1;
		$info["comment2"] = $c2;
		$info["comment3"] = $c3;
		$info["comment4"] = $c4;
		$info["comment5"] = $c5;
		$info["time"] = $time;
		$info["score"] = $score_total;

		$baoxiu_comment = M("baoxiu_comment");
		$baoxiu_report = M("baoxiu_report");
		$baoxiu_report->where("id=" . $rid)->setField("comment_status",1);
		$baoxiu_report->where("id=" . $rid)->setField("score",$score_total);
		$baoxiu_report->where("id=" . $rid)->setField("repair_status",2);
		$baoxiu_comment->add($info);

		$json["status"] = "1";
		exit(json_encode($json));

	}

	public function get_report()
	{
		$json["status"] = "0";
		$json["data"] = array();
		$report_id = intval(I("param.report_id"));
		$baoxiu_report = M("baoxiu_report");
		$result = $baoxiu_report->where("id=" . $report_id)->select();

		$baoxiu_device = M("baoxiu_device");
		$device_name = $baoxiu_device->where("id=" . $result[0]["device_id"])->getField("device_name");
		$result[0]["device_name"] = $device_name;
		$result[0]["replace_device"] = "";
		if($result[0]["engineer_over"] == 1)
		{
			$result[0]["replace_device"] = $this->get_replace_device($result[0]["id"]);
		}
		$result[0]["telephone"] = $this->get_user_telephone($result[0]["uid"]);

		array_push($json["data"], $result[0]);
		$json["status"] = "1";
		exit(json_encode($json));
	}
	public function complete_repair()
	{

		$json["status"] = "0";
		$report_id = intval(I("param.report_id"));
		

		$baoxiu_report = M("baoxiu_report");
		
		$baoxiu_report->where("id=" . $report_id)->setField("repair_status",2);

		$json["status"] = "1";
		exit(json_encode($json));

	}

	public function update_repair_status()
	{
		$json["status"] = "0";
		$report_id = intval(I("param.report_id"));
		$report_method = intval(I("param.repair_status"));

		$baoxiu_report = M("baoxiu_report");
		$baoxiu_report->where("report_id=" . $report_id)->setField("repair_status",$report_method);
		$json["status"] = "1";
		exit(json_encode($json));
	}

	/*
	获得设备列表
	*/
	public function get_device_list()
	{
		$json["status"] = "1";
		$json["data"] = array();
		$baoxiu_device = M("baoxiu_device");
		$data = $baoxiu_device->select();

		foreach($data as $value)
		{

			$tmp["id"] = $value["id"];
			$tmp["device_name"] = $value["device_name"];
			array_push($json["data"],$tmp);
		}

		exit(json_encode($json));
	}

	/*
	获取部门列表
	*/
	public function get_department_list()
	{
		$json["status"] = "1";
		$json["data"] = array();
		$baoxiu_department = M("baoxiu_department");
		$data = $baoxiu_department->select();

		foreach($data as $value)
		{

			$tmp["id"] = $value["id"];
			$tmp["department"] = $value["department"];
			array_push($json["data"],$tmp);
		}

		exit(json_encode($json));
	}


	/*
	工程师确认订单
	*/
	public function receive_report()
	{
		$json["status"] = "0";
		$arrive_time = intval(I("param.arrive_time"));
		$report_id = intval(I("param.report_id"));
		$engineer_uid = intval(I("param.uid"));
		$baoxiu_report = M("baoxiu_report");
		$time = time();
		$baoxiu_report->where("id=" . $report_id)->setField("arrive_time",$arrive_time);
		$baoxiu_report->where("id=" . $report_id)->setField("repair_status",1);
		$baoxiu_report->where("id=" . $report_id)->setField("receive_time",$time);
		$baoxiu_report->where("id=" . $report_id)->setField("engineer_uid",$engineer_uid );
		$json["status"] = "1";
		exit(json_encode($json));

	}

	/*
	普通用户催单
	*/
	public function remind()
	{
		$json["status"] = "0";
		$report_id = intval(I("param.report_id"));
		$baoxiu_report = M("baoxiu_report");
		$department_id = $baoxiu_report->where("id=" . $report_id)->getField("department_id");


		
		$alias = $this->get_engineer_telephone($department_id);

		$push_data = array("category"=>"1","report_id"=>$report_id);
		$push_result = $this->push_msg($alias,"有客户催单，点击查看",$push_data);
		$json["status"] = "1";
		$json["alias"] = $alias;
		$json["push_result"] = $push_result;
		exit(json_encode($json));
	}

	/*
	给某个工程师指定
	*/
	public function assign_report()
	{
		$json["status"] = "0";
		$report_id = I("param.report_id");
		$uid = I("param.uid");
		$baoxiu_user = M("baoxiu_user");
		$telephone = $baoxiu_user->where("uid=" . $uid)->getField("telephone");
		$push_data = array("category"=>"3","report_id"=>$report_id);
		$this->push_msg($telephone,"管理元给您分配了新的任务",$push_data);
		$json["status"] = "1";
		exit(json_encode($json));
	}

	/*
	工程师完单确认
	*/
	public function engineer_over()
	{
		$json["status"] = "0";
		$report_id = intval(I("param.report_id"));
		$method = intval(I("param.method"));

		$baoxiu_report = M("baoxiu_report");
		$baoxiu_report->where("id=" . $report_id)->setField("repair_method",$method);
		$baoxiu_report->where("id=" . $report_id)->setField("repair_status",2);
		$baoxiu_report->where("id=" . $report_id)->setField("engineer_over",1);
		if($method == 1)
		{
			$baoxiu_replace = M("baoxiu_replace_devices");
			$specific_device_id = I("param.specific_device_id");
			$time = time();

			$info["report_id"] = $report_id;
			$info["specific_device_id"] = $specific_device_id;
			$info["time"] = $time;
			$baoxiu_replace->add($info);
		}
		$json["status"] = "1";
		exit(json_encode($json));
	}

	
	/*
	获取工程师完单时选择的设备
	*/

	public function get_specific_devices()
	{
		$json["status"] = "0";
		$json["data"] = array();
		$baoxiu_specfic_devices = M("baoxiu_specific_devices");

		$data = $baoxiu_specfic_devices->select();
		$count = count($data);
		for($i = 0 ; $i < $count ; $i++)
		{
			$tmp["id"] = $data[$i]["id"];
			$tmp["device_name"] = $data[$i]["specific_device"];
			array_push($json["data"], $tmp);
		}

		$json["status"] = "1";
		exit(json_encode($json));
	}

	/*
	上传聊天记录至服务器
	*/
	 public function upload_im_record()
	 {
	 	$json["status"] = "0";

	 	$baoxiu_im_record = M("baoxiu_im_record");

	 	$type = intval(I("param.type"));

	 	$data["uid"] = intval(I("param.uid"));
	 	$data["type"] = $type;
	 	$data["from_voip"] = I("param.from_voip");
	 	$data["to_voip"] = I("param.to_voip");
	 	$data["datetime"] = time();

	 	if($type == 0)
	 	{
	 		//消息类型为文本
	 		$data["content"] = I("param.content");
	 		$json["status"] = "1";
	 		$baoxiu_im_record->add($data);
	 	}
	    else if($type == 1)
	    {
	    	//消息类型为图片
	    	$img = I("param.content");
	    	$img_name = uniqid() . ".jpg";//文件名
			$path = "data/upload/images/" . $img_name;
			$len = file_put_contents($path, base64_decode($img));
			if($len != 0)
			{
				$json["status"] = "1";
				$data["content"] = $path;
				$baoxiu_im_record->add($data);
			}
	    }
	 	else if($type == 2)
	 	{
	 		//消息类型为文件
	 	}
		else if($type == 3)
		{
			//消息类型为语音
		}
		exit(json_encode($json));
	 }

	 /*
	 获取自己的聊天记录信息
	 */
	 public function get_im_record()
	 {
	 	$json["status"] = "0";
	 	$json["data"] = array();

	 	$uid = intval(I("param.uid"));
	 	$start = intval(I("param.start"));
	 	$limit = intval(I("param.limit"));

	 	$baoxiu_im_record = M("baoxiu_im_record");
	 	$result = $baoxiu_im_record->where("uid=" . $uid)->order("datetime desc")->limit($start,$limit)->select();

	 	$count = count($result);
	 	for($i = 0 ; $i < $count ; $i++)
	 	{
	 		array_push($json["data"], $result[$i]);
	 	}
	 	$json["status"] = "1";
	 	exit(json_encode($json));
	 }
	/*
	推送消息到工程师客户端
	@param
	*/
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


	public function get_replace_device($report_id)
	{
		$baoxiu_replace_devices = M("baoxiu_replace_devices");

		$baoxiu_specfic_devices = M("baoxiu_specific_devices");
		$device_info = $baoxiu_replace_devices->where("report_id=" . $report_id)->select();
		if($device_info == null)
		{
			return null;
		}
		$specific_device_id = $device_info[0]["specific_device_id"];
		$specific_device = $baoxiu_specfic_devices->where("id=" . $specific_device_id)->getField("specific_device");

		return $specific_device;
	
		
		

	}

	public function get_engineer_telephone($department)
	{

		$baoxiu_duty_department = M("baoxiu_duty_department");
		$user_info = $baoxiu_duty_department->where("department=" . $department)->select();
		$engineer_uid = $user_info[0]["uid"];
		$baoxiu_user = M("baoxiu_user");
		$alias = $baoxiu_user->where("uid=" . $engineer_uid)->getField("telephone");
		return $alias;
	}

	public function get_user_telephone($uid)
	{
		$baoxiu_user = M("baoxiu_user");
		$telephone = $baoxiu_user->where("uid=" . $uid)->getField("telephone");
		return $telephone;
	}

	public function push_example()
	{
		$push_data = array("category"=>"1","report_id"=>$report_id);
		json_encode($this->push_msg('13212785197','有人22催单',$data));
	}
}
