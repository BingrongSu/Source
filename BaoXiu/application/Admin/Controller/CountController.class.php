<?php
/**
 * 统计
 */
namespace Admin\Controller;
use Common\Controller\AdminbaseController;
class CountController extends AdminbaseController {
    public function index() {
    	$relplace_device_obj=M("baoxiu_replace_devices");
    	$device_obj=M("baoxiu_device");
    	$count_year=$relplace_device_obj
    		->field("sum(b.price),year(from_unixtime(a.time))")
    		->alias("a")
    		->join(C ( 'DB_PREFIX' )."baoxiu_specific_devices b ON a.specific_device_id = b.id")
    		->group("year(from_unixtime(a.time))")
            ->order("a.time desc")
    		->select();

    	//统计多少年
    	$data=array();
    	foreach ($count_year as $key => $value) {
    		# code...
    		$month_data=array(
    			'1'=>0,
    			'2'=>0,
    			'3'=>0,
    			'4'=>0,
    			'5'=>0,
    			'6'=>0,
    			'7'=>0,
    			'8'=>0,
    			'9'=>0,
    			'10'=>0,
    			'11'=>0,
    			'12'=>0
    		);
    		$quarter_data=array(
    			'1'=>0,
    			'2'=>0,
    			'3'=>0,
    			'4'=>0
    		);
    		$data[$value['year(from_unixtime(a.time))']]['sum_price']=$value['sum(b.price)'];
    		$data[$value['year(from_unixtime(a.time))']]['year']=$value['year(from_unixtime(a.time))'];
    		//查询这一年按照月份分组的数据
    		$count_month=$relplace_device_obj
    			->field("sum(b.price),month(from_unixtime(a.time))")
    			->alias("a")
    			->join(C ( 'DB_PREFIX' )."baoxiu_specific_devices b ON a.specific_device_id = b.id")
    			->where("year(from_unixtime(a.time))='".$value['year(from_unixtime(a.time))']."'")
    			->group("month(from_unixtime(a.time))")
    			->select();
    		foreach ($count_month as $key => $value1) {
    			# code...
    			$month_data[$value1['month(from_unixtime(a.time))']]=$value1['sum(b.price)'];
    			if($value1['month(from_unixtime(a.time))']/3<=1){
    				$quarter_data[1]=$quarter_data[1]+$value1['sum(b.price)'];
    			}else if($value1['month(from_unixtime(a.time))']/3<=2){
    				$quarter_data[2]=$quarter_data[2]+$value1['sum(b.price)'];
    			}else if($value1['month(from_unixtime(a.time))']/3<=3){
    				$quarter_data[3]=$quarter_data[3]+$value1['sum(b.price)'];
    			}else{
    				$quarter_data[4]=$quarter_data[4]+$value1['sum(b.price)'];
    			}
    		}
    		$data[$value['year(from_unixtime(a.time))']]['quarter']=$quarter_data;
    		$data[$value['year(from_unixtime(a.time))']]['month']=$month_data;
    	}
    	// echo json_encode($data);
    	$this->assign("data",$data);
       	$this->display();
    }
}