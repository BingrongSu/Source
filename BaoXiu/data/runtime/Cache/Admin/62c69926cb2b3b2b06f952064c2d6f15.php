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
<style type="text/css">
label{font-size: 20px;font-weight: 800;}
</style>
</head>
<body class="J_scroll_fixed">
	<div class="wrap J_check_wrap">
		<?php $repair_state_info=array('0'=>'未接单','1'=>'已接单','2'=>'已完成'); $repair_method_info=array('0'=>'调试','1'=>'换件'); ?>
		<label>订单详情:</label>
		<table class="table table-hover table-bordered">
			<thead>
				<tr>
					<th width="50">ID</th>
					<th>用户名</th>
					<th>所在部门</th>
					<th>问题描述</th>
					<th>故障设备</th>
					<!-- <th>附件</th> -->
					<th>报修时间</th>
					<th>联系电话</th>
				</tr>
			</thead>
			<tbody>
				<tr>
					<td><?php echo ($order["id"]); ?></td>
					<td><?php echo ($order["username"]); ?></td>
					<td><?php echo ($order["department"]); ?></td>
					<td><?php echo ($order["desc"]); ?></td>
					<td><?php echo ($order["device"]); ?></td>
					<!-- <td><?php echo ($order["imgs"]); ?></td> -->
					<td><?php echo ($order["time"]); ?></td>
					<td><?php echo ($order["telephone"]); ?></td>
				</tr>
			</tbody>
		</table>
		<label>工程师列表：</label>
		<form method="post" class="form-horizontal J_ajaxForms" action="<?php echo U('Report/do_push');?>">
			<table class="table table-hover table-bordered">
					<thead>
						<tr>
							<th width="50">ID</th>
							<th>用户名</th>
							<th>管理部门</th>
							<th>联系电话</th>
						</tr>
					</thead>
					<tbody>
						<?php if(is_array($users)): foreach($users as $key=>$vo): ?><tr>
								<td><input type="radio" name="uid" value="<?php echo ($vo["uid"]); ?>"></td>
								<td><?php echo ($vo["username"]); ?></td>
								<td><?php echo ($vo["department"]); ?></td>
								<td><?php echo ($vo["telephone"]); ?></td>
							</tr><?php endforeach; endif; ?>
					</tbody>
				</table>
				<input type="hidden" name="rid" value="<?php echo ($rid); ?>">
				<button type="submit" class="btn btn-primary btn_submit J_ajax_submit_btn">确定推送</button>
		</form>
	</div>
	<script src="/BaoXiu/statics/js/common.js"></script>
</body>
</html>