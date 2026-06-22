<?php

/**
 * 聊天首页
 */
namespace Admin\Controller;
use Common\Controller\AdminbaseController;
class ImController extends AdminbaseController {
    //后台框架首页
    public function index() {
       	$this->display();
    }
    public function do_post(){
    	$baoxiu_user_obj=M("baoxiu_user");
    	$baoxiu_im_record_obj=M("baoxiu_im_record");
    	$data['uid']=$_SESSION['ADMIN_ID'];
        $data['type']=I('param.type');
        $data['content']=I('param.content');
        $data['to_voip']=I('param.to_voip');
        $data['time']=time();

        $baoxiu_user_info=$baoxiu_user_obj->where("role=3")->find();
        $data['from_voip']=$baoxiu_user_info['voip'];

    	$baoxiu_im_record_obj->add($data);
    	$json['state']=1;
    	exit(json_encode($json));
    }
    public function post_img(){

    	$baoxiu_user_obj=M("baoxiu_user");
    	$baoxiu_im_record_obj=M("baoxiu_im_record");

    	$data['uid']=$_SESSION['ADMIN_ID'];
    	$data['to_voip']=I('param.to_voip');
		  $data['type']=I('param.type');  //类型
		// $file=$_FILES["file"];  

		  $baoxiu_user_info=$baoxiu_user_obj->where("role=3")->find();
        $data['from_voip']=$baoxiu_user_info['voip']; 

		// //上传处理类
  //       $config=array(
  //           'rootPath' => './'.C("UPLOADPATH"),
  //           'savePath' => "images/",
  //           'maxSize' => 11048576,
  //           'saveName'   =>    array('uniqid',''),
  //           'exts'       =>    array('jpg', 'gif', 'png', 'jpeg'),
  //           'autoSub'    =>    false,
  //       );
		// $upload = new \Think\Upload($config);// 
		// $info=$upload->upload();
  //          //开始上传
  //       if ($info) {
  //       	$first=array_shift($info);
  //       	if(!empty($first['savename'])){
  //               $url=$first['savename'];
  //           }else{
  //               $url=C("TMPL_PARSE_STRING.__UPLOAD__").$first['savename'];
  //           }
  //           $data['content']=$url;  //
  //           $baoxiu_im_record_obj->add($data);

  //           $json['state']=1;
  //       	exit(json_encode($json));
  //       }else{
  //       	$json['state']=0;
  //       	exit(json_encode($json));
  //       }
        // $data['content']=I('param.file'); 
        $baoxiu_im_record_obj->add($data);
        $json['state']=1;
        exit(json_encode($json));
    }
    public function get_contact_list(){
      $baoxiu_user_obj=M("baoxiu_user");
      $baoxiu_im_record_obj=M("baoxiu_im_record");

      $admin_info=$baoxiu_user_obj->where("role=3")->find();

      $record=$baoxiu_im_record_obj->distinct(true)->field('from_voip')->where("to_voip='".$admin_info['voip']."'")->order("datetime desc")->select();
      // echo json_encode($record);
      exit(json_encode($record));
    }
    //获取消息记录列表
    public function get_msg_list(){
      $baoxiu_user_obj=M("baoxiu_user");
      $baoxiu_im_record_obj=M("baoxiu_im_record");

      $content_you=$_POST['content_you'];

      $admin_info=$baoxiu_user_obj->where("role=3")->find();

      $im_reord=$baoxiu_im_record_obj->where("to_voip='".$admin_info['voip']."' and from_voip='".$content_you."' or to_voip='".$content_you."' and from_voip='".$admin_info['voip']."'")->order("datetime desc")->select();
      $lists=array();
      foreach ($im_reord as $key => $value) {
        # code...
        $list['version']=0;
        $list['type']=$value['type'];
        $list['msgSender']=$value['from_voip'];
        $list['msgReceiver']=$value['to_voip'];
        if($list['type']==1){
          $list['msgContent']=$value['content'];
        }
        if($list[]==4){
          $list['msgFileUrl']=$value['msgFileUrl'];
        }
        $lists[]=$list;
      }
      exit(json_encode($lists));
    }
}