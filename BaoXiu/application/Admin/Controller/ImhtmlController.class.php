<?php
namespace Admin\Controller;
use Common\Controller\HomeBaseController;

class ImhtmlController extends HomeBaseController
{
	public function do_post(){
    	$baoxiu_user_obj=M("baoxiu_user");
    	$baoxiu_im_record_obj=M("baoxiu_im_record");
    	//$data['uid']=21;
        $data['type']=I('param.type');
        $data['content']=I('param.content');
        $data['to_voip']=I('param.to_voip');
        $data['datetime']=time();

        $baoxiu_user_info=$baoxiu_user_obj->where("role=4")->find();
        $data['from_voip']=$baoxiu_user_info['voip'];

        $user_info=$baoxiu_user_obj->where("voip=".$data['to_voip'])->find();
        $data['uid']=$user_info['uid'];

    	$baoxiu_im_record_obj->add($data);
    	$json['state']=1;
    	exit(json_encode($json));
    }
    public function get_contact_list(){
      $baoxiu_user_obj=M("baoxiu_user");
      $baoxiu_im_record_obj=M("baoxiu_im_record");

      $admin_info=$baoxiu_user_obj->where("role=4")->find();

      $record=$baoxiu_im_record_obj->distinct(true)->field('from_voip')->where("to_voip='".$admin_info['voip']."'")->order("datetime desc")->select();
      // echo json_encode($record);
      exit(json_encode($record));
    }
    //获取消息记录列表
    public function get_msg_list(){
      $baoxiu_user_obj=M("baoxiu_user");
      $baoxiu_im_record_obj=M("baoxiu_im_record");

      $content_you=$_POST['content_you'];
      // $content_you="8008937200000003";

      $admin_info=$baoxiu_user_obj->where("role=4")->find();

      $im_reord=$baoxiu_im_record_obj->where("to_voip='".$admin_info['voip']."' and from_voip='".$content_you."' or to_voip='".$content_you."' and from_voip='".$admin_info['voip']."'")->order("datetime desc")->select();
      $lists=array();
      foreach ($im_reord as $key => $value) {
        # code...
        $list['version']=0;
        $list['msgType']=$value['type'];
        $list['msgSender']=$value['from_voip'];
        $list['msgReceiver']=$value['to_voip'];
        if($list['msgType']==0){
          $list['msgContent']=$value['content'];
        }
        if($list['msgType']==1){
          $list['msgFileUrl']="http://".$_SERVER['HTTP_HOST']."/BaoXiu/".$value['content'];
        }
        $lists[]=$list;
      }
      exit(json_encode($lists));
    }
    public function im_login(){
       $username=$_POST['username'];
       $password=$_POST['password'];
       // $username="service";
       // $password="123456";
       $user_obj=M("baoxiu_user");
       $user_info=$user_obj->where("username='".$username."' and role=4")->find();
       if($user_info['uid']>0){
         if($user_info['password']=md5($password)){
           $json['state']=1;
           $json['hash']=md5($user_info['username'].$user_info['password']);
           $json['msg']="登录成功";
         }else{
           $json['state']=0;
           $json['msg']="密码不对";
         }
       }else{
         $json['state']=0;
         $json['msg']="用户不存在";
       }
       exit(json_encode($json));
    }
    //验证
    public function check(){
      $user_obj=M("baoxiu_user");
      $user_info=$user_obj->where("role=4")->find();
      $hash=$_POST['hash'];
      if(md5($user_info['username'].$user_info['password'])==$hash){
        $json['state']=1;
      }else{
        $json['state']=0;
      }
      exit(json_encode($json));
    }
    //抓取图片
    public function getImage(){
        $im_record_obj=M("baoxiu_im_record");
        $url=$_POST['url'];
        $data['type']=$_POST['type'];
        $data['uid']=$_POST['uid'];
        $data['from_voip']=$_POST['from_voip'];
        $data['to_voip']=$_POST['to_voip'];
        $data['datetime']=time();
        $filename='';
        if($url==''){
          $json['state']=0;
        }else{
          if($data['type']){
              if($filename==''){
                  $ext=strrchr($url,'.');
                  // if($ext!='.gif' && $ext!='.jpg'){
                  // }
                  $filename=$data['uid'].time().$ext;
              }
              //文件保存路径 
              ob_start(); 
              readfile($url);
              $img=ob_get_contents(); 
              ob_end_clean();

              $size=strlen($img);
              //文件大小 
              $fp2=@fopen("data/upload/images/".$filename,'a');
              fwrite($fp2,$img);
              fclose($fp2);
              $json['state']=1;
              $data['content']="data/upload/images/".$filename;
              $im_record_obj->add($data);
          }else{
              $json['state']=-1;
          }
        }
        exit(json_encode($json));
    }
    //ios抓取图片
    public function getImage_ios(){
        $im_record_obj=M("baoxiu_im_record");
        $url=$_POST['url'];
        $data['type']=$_POST['type'];
        $data['uid']=$_POST['uid'];
        $data['from_voip']=$_POST['from_voip'];
        $data['to_voip']=$_POST['to_voip'];
        $data['datetime']=time();
        $filename='';
        if($url==''){
          $json['state']=0;
        }else{
          $url=substr($url,0,strlen($url)-5);
          if($data['type']){
              if($filename==''){
                  $ext=strrchr($url,'.');
                  // if($ext!='.gif' && $ext!='.jpg'){
                  // }
                  $filename=$data['uid'].time().$ext;
              }
              //文件保存路径 
              ob_start(); 
              readfile($url);
              $img=ob_get_contents(); 
              ob_end_clean();

              $size=strlen($img);
              //文件大小 
              $fp2=@fopen("data/upload/images/".$filename,'a');
              fwrite($fp2,$img);
              fclose($fp2);
              $json['state']=1;
              $data['content']="data/upload/images/".$filename;
              $im_record_obj->add($data);
          }else{
              $json['state']=-1;
          }
        }
        exit(json_encode($json));
    }
}
