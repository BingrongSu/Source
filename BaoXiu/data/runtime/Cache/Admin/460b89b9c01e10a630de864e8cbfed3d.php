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
.table td,.table th{text-align: center;vertical-align: middle;font-size: 16px;}
</style>
</head>
<body class="J_scroll_fixed">
	<div class="wrap J_check_wrap">
		<ul class="nav nav-tabs">
			<li class="active"><a href="<?php echo U('Count/index');?>">统计信息</a></li>
		</ul>
		<table class="table table-hover table-bordered">
			<thead>
				<tr>
					<th>年</th>
					<th>季度</th>
					<th>月</th>
				</tr>
			</thead>
			<tbody>
				<?php if(is_array($data)): foreach($data as $key=>$vo): ?><tr>
					<td><?php echo ($vo["year"]); ?></td>
					<td>
						<?php $quarter=1; ?>
						<?php if(is_array($vo["quarter"])): foreach($vo["quarter"] as $key=>$vo_quarter): echo ($quarter); ?>季度：<?php echo ($vo_quarter); ?>(元)</br>
							<?php $quarter++; endforeach; endif; ?>
					</td>
					<td>
						<?php $month=1; ?>
						<?php if(is_array($vo["month"])): foreach($vo["month"] as $key=>$vo_month): echo ($month); ?>月份：<?php echo ($vo_month); ?>(元)</br>
							<?php $month++; endforeach; endif; ?>
					</td>
				</tr><?php endforeach; endif; ?>
			</tbody>
		</table>
		<div class="pagination"><?php echo ($page); ?></div>
	</div>
	<script src="/BaoXiu/statics/js/common.js"></script>
</body>
</html>