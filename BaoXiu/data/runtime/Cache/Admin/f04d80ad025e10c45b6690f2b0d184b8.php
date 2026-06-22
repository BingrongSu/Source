<?php if (!defined('THINK_PATH')) exit();?><!doctype html>
<html>
<head>
	<meta charset="utf-8">
	<!-- Set render engine for 360 browser -->
	<meta name="renderer" content="webkit">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- HTML5 shim for IE8 support of HTML5 elements -->
    <!--[if lt IE 9]>
      <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
    <![endif]-->

	<link href="/BaoXiu/statics/simpleboot/themes/<?php echo C('SP_ADMIN_STYLE');?>/theme.min.css" rel="stylesheet">
    <link href="/BaoXiu/statics/simpleboot/css/simplebootadmin.css" rel="stylesheet">
    <link href="/BaoXiu/statics/js/artDialog/skins/default.css" rel="stylesheet" />
    <link href="/BaoXiu/statics/simpleboot/font-awesome/4.2.0/css/font-awesome.min.css"  rel="stylesheet" type="text/css">
    <style>
		.length_3{width: 180px;}
		form .input-order{margin-bottom: 0px;padding:3px;width:40px;}
		.table-actions{margin-top: 5px; margin-bottom: 5px;padding:0px;}
		.table-list{margin-bottom: 0px;}
	</style>
	<!--[if IE 7]>
	<link rel="stylesheet" href="/BaoXiu/statics/simpleboot/font-awesome/4.2.0/css/font-awesome-ie7.min.css">
	<![endif]-->
<script type="text/javascript">
//全局变量
var GV = {
    DIMAUB: "/BaoXiu/",
    JS_ROOT: "statics/js/",
    TOKEN: ""
};
</script>
<!-- Le javascript
    ================================================== -->
    <!-- Placed at the end of the document so the pages load faster -->
    <script src="/BaoXiu/statics/js/jquery.js"></script>
    <script src="/BaoXiu/statics/js/wind.js"></script>
    <script src="/BaoXiu/statics/simpleboot/bootstrap/js/bootstrap.min.js"></script>
<?php if(APP_DEBUG): ?><style>
		#think_page_trace_open{
			z-index:9999;
		}
	</style><?php endif; ?>
</head>
<body class="J_scroll_fixed">
	<div class="wrap J_check_wrap">
		<ul class="nav nav-tabs">
			<li class="active"><a href="<?php echo U('Report/index');?>">报修数据</a></li>
			<li class=""><a href="<?php echo U('Report/not_orders');?>">未接单</a></li>
			<li class=""><a href="<?php echo U('Report/have_orders');?>">已接单</a></li>
			<li class=""><a href="<?php echo U('Report/finished_orders');?>">已完成</a></li>
		</ul>
		<form class="well form-search" method="post" action="<?php echo U('Report/index');?>">
			<div class="search_type cc mb10">
				<div class="mb10">
					<span class="mr20">
						时间：
						<input type="text" name="start_time" class="J_date" value="<?php echo ((isset($formget["start_time"]) && ($formget["start_time"] !== ""))?($formget["start_time"]):''); ?>" style="width: 100px;" autocomplete="off">-
						<input type="text" class="J_date" name="end_time" value="<?php echo ($formget["end_time"]); ?>" style="width: 100px;" autocomplete="off"> &nbsp; &nbsp;
						用户名： 
						<input type="text" name="username" style="width: 120px;" value="<?php echo ($formget["username"]); ?>" placeholder="请输入用户名...">
						设备名称： 
						<select name="device_id">
							<?php $select_first=(0==$formget['device_id'])?"selected = 'selected'":""; ?>
							<option value="0" <?php echo ($select_first); ?>>请选择设备</option>
							<?php if(is_array($device_list)): foreach($device_list as $key=>$vo): $select=($vo['id']==$formget['device_id'])?"selected = 'selected'":""; ?>
								<option value="<?php echo ($vo["id"]); ?>" <?php echo ($select); ?>><?php echo ($vo["device_name"]); ?></option><?php endforeach; endif; ?>
						</select>
						<!-- <input type="text" name="device_name" style="width: 120px;" value="<?php echo ($formget["device_name"]); ?>" placeholder="请输入用户名..."> -->
						联系电话：
						<input type="text" name="telephone" style="width: 120px;" value="<?php echo ($formget["telephone"]); ?>" placeholder="请输入联系电话...">
						<input type="submit" class="btn btn-primary" value="搜索" />
					</span>
				</div>
			</div>
		</form>
		<?php $repair_state_info=array('0'=>'未接单','1'=>'已接单','2'=>'已完成'); $repair_method_info=array('0'=>'调试','1'=>'换件'); ?>
		<table class="table table-hover table-bordered">
			<thead>
				<tr>
					<th width="50">ID</th>
					<th>用户名</th>
					<th>所在部门</th>
					<th>问题描述</th>
					<th>故障设备</th>
					<th>附件</th>
					<th>报修时间</th>
					<th>维修状态</th>
					<th>维修方式</th>
					<th>更换的硬件</th>
					<th>硬件价格</th>
					<th>联系电话</th>
					<!-- <th width="120">管理操作</th> -->
				</tr>
			</thead>
			<tbody>
				<?php if(is_array($lists)): foreach($lists as $key=>$vo): ?><tr>
					<td><?php echo ($vo["id"]); ?></td>
					<td><?php echo ($vo["username"]); ?></td>
					<td><?php echo ($vo["department"]); ?></td>
					<td><?php echo ($vo["desc"]); ?></td>
					<td><?php echo ($vo["device"]); ?></td>
					<td>
						<?php if($vo["imgs"] == 0): ?><font color="#cccccc">查看详情</font>
							<?php else: ?>
							<a href="javascript:open_iframe_dialog('<?php echo U('Report/detail',array('id'=>$vo['id']));?>','附件详情')">查看详情</a><?php endif; ?>
					</td>
					<td><?php echo ($vo["time"]); ?></td>
					<td><?php echo ($repair_state_info[$vo['repair_status']]); ?></td>
					<td><?php echo ($repair_method_info[$vo['repair_method']]); ?></td>
					<td><?php echo ($vo["replace_device"]); ?></td>
					<td><?php echo ($vo["replace_price"]); ?></td>
					<td><?php echo ($vo["telephone"]); ?></td>
					<!-- <td></td> -->
				</tr><?php endforeach; endif; ?>
			</tbody>
		</table>
		<div class="pagination"><?php echo ($page); ?><a href="<?php echo U('Report/download',array('username'=>$formget['username'],'start_time'=>$formget['start_time'],'end_time'=>$formget['end_time'],'device_id'=>$formget['device_id'],'telephone'=>$formget['telephone']));?>">导出数据</a></div>
	</div>
	<script src="/BaoXiu/statics/js/common.js"></script>
</body>
</html>