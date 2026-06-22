<?php
namespace Admin\Controller;
use Common\Controller\AdminbaseController;
class MainController extends AdminbaseController {
	
	function _initialize() {
	}
    public function index(){
    	
    	// $mysql= mysql_get_server_info();
    	// $mysql=empty($mysql)?"未知":$mysql;
    	// //服务器信息
    	// $info = array(
    	// 		'操作系统' => PHP_OS,
    	// 		'运行环境' => $_SERVER["SERVER_SOFTWARE"],
    	// 		'PHP运行方式' => php_sapi_name(),
    	// 		'MYSQL版本' =>$mysql,
    	// 		'程序版本' => SIMPLEWIND_CMF_VERSION . "&nbsp;&nbsp;&nbsp; [<a href='http://www.thinkcmf.com' target='_blank'>访问官网</a>]",
    	// 		'上传附件限制' => ini_get('upload_max_filesize'),
    	// 		'执行时间限制' => ini_get('max_execution_time') . "秒",
    	// 		'剩余空间' => round((@disk_free_space(".") / (1024 * 1024)), 2) . 'M',
    	// );
    	// $this->assign('server_info', $info);
    	$this->display();
    }
    //查询软件和硬件报修的数据
    public function repare_info(){
        $result=array(
            array("value"=>0,"name"=>'台式机'),
            array("value"=>0,"name"=>'笔记本'),
            array("value"=>0,"name"=>'显示器'),
            array("value"=>0,"name"=>'外设（投影仪/打印机/复印机）'),
            array("value"=>0,"name"=>'网络设备')
        );
        $report_obj=M("baoxiu_report");
        $replace_device_obj=M("baoxiu_replace_devices");

        $where_ands=array("repair_method=1 and engineer_over=1");
        $where=array();
        $fields=array(
                'start_time'=> array("field"=>"time","operator"=>">"),
                'end_time'  => array("field"=>"time","operator"=>"<"),
        );
        if(IS_POST){
            foreach ($fields as $param =>$val){
                if (isset($_POST[$param]) && !empty($_POST[$param])) {
                    $operator=$val['operator'];
                    $field   =$val['field'];
                    $get=$_POST[$param];
                    // $_GET[$param]=$get;
                    $get=strtotime($get);
                    if($operator=="like"){
                        $get="%$get%";
                    }
                    array_push($where_ands, "$field $operator '$get'");
                }
            }
        }
        $where= join(" and ", $where_ands);
        $json=array();

        $count_soft=$report_obj->where("repair_method=0 and engineer_over=1")->count();
        $report_list=$report_obj->where($where)->select();
        $count_hardware=count($report_list);
        foreach ($report_list as $key => $value) {
            # code...
            $result[$value['device_id']-1]['value']++;
            // if($value['device_id']!=null){
            //     $replace_device_info=$replace_device_obj->where("report_id=".$value['id'])->find();
            //     if($replace_device_info!=null){
            //         if($replace_device_info['specific_device_id']==1){  //硬盘
            //             $result[0]['value']++;
            //         }else if($replace_device_info['specific_device_id']==2){
            //             $result[1]['value']++;
            //         }else if($replace_device_info['specific_device_id']==3){
            //             $result[2]['value']++;
            //         }else if($replace_device_info['specific_device_id']==5 || $replace_device_info['specific_device_id']==4){
            //             $result[3]['value']++;
            //         }else if($replace_device_info['specific_device_id']==6){
            //             $result[4]['value']++;
            //         }else if($replace_device_info['specific_device_id']==7 || $replace_device_info['specific_device_id']==8){
            //             $result[5]['value']++;
            //         }else if($replace_device_info['specific_device_id']==9){
            //             $result[6]['value']++;
            //         }else if($replace_device_info['specific_device_id']==10){
            //             $result[7]['value']++;
            //         }else if($replace_device_info['specific_device_id']==11){
            //             $result[8]['value']++;
            //         }
            //     }
            // }
        }
        $json['data_1']["legend"]=array(
            "硬件",
            "软件"
        );
        $json['data_1']['series']=array(
            array('value' => $count_hardware, "name"=>"硬件"),
            array('value' => $count_soft, "name"=>"软件"),
        );
        $json['data_1']['title']="图一";
        $json['data_2']["legend"]=array(
            '台式机',
            '笔记本',
            '显示器',
            '外设（投影仪/打印机/复印机）',
            '网络设备'
        );
        $json['data_2']['title']="图二";
        $json['data_2']['series']=$result;
        exit(json_encode($json));
    }
}