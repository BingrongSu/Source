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
	<div class="wrap jj">
		<ul class="nav nav-tabs">
			<li><a href="<?php echo U('Goods/index');?>">商品列表</a></li>
			<li><a href="<?php echo U('Goods/add');?>">添加商品</a></li>
			<li class="active"><a href="<?php echo U('Goods/edit');?>">修改</a></li>
		</ul>
		<div class="common-form">
			<form method="post" class="form-horizontal J_ajaxForms" action="<?php echo U('Goods/edit_post');?>">
				<fieldset>
					<div class="control-group">
						<label class="control-label">名称:</label>
						<div class="controls">
							<input type="hidden" name="id" value="<?php echo ($goods["id"]); ?>">
							<input type="text" id="specific_device" class="input" required name="specific_device" value="<?php echo ($goods["specific_device"]); ?>">
						</div>
					</div>
					<div class="control-group">
						<label class="control-label">一维码编号:</label>
						<div class="controls">
							<input type="text" id="code" class="input" name="code" value="<?php echo ($goods["code"]); ?>">
						</div>
					</div>
					<div class="control-group">
						<label class="control-label">含税价格:</label>
						<div class="controls">
							<input type="text" id="price" class="input" required name="price" value="<?php echo ($goods["price"]); ?>">
						</div>
					</div>
					<div class="control-group">
						<label class="control-label">扣税价格:</label>
						<div class="controls">
							<input type="text" id="net_price" class="input" required name="net_price" value="<?php echo ($goods["net_price"]); ?>">
						</div>
					</div>
					<div class="control-group">
						<label class="control-label">税费:</label>
						<div class="controls">
							<input type="text" id="tax" class="input" required name="tax" value="<?php echo ($goods["tax"]); ?>">
						</div>
					</div>
					<div class="control-group">
						<label class="control-label">税率:</label>
						<div class="controls">
							<input type="text" id="tax_rate" class="input" required name="tax_rate" value="<?php echo ($goods["tax_rate"]); ?>">
						</div>
					</div>
					<div class="control-group">
						<label class="control-label">单位:</label>
						<div class="controls">
							<input type="text" id="unit" class="input" required name="unit" value="<?php echo ($goods["unit"]); ?>">
						</div>
					</div>
				</fieldset>
				<div class="form-actions">
					<button type="submit"class="btn btn-primary btn_submit J_ajax_submit_btn">保存</button>
					<a class="btn" href="/BaoXiu/index.php/Admin/Goods">返回</a>
				</div>
			</form>
		</div>
	</div>
	<script src="/BaoXiu/statics/js/common.js"></script>
	<script type="text/javascript" src="/BaoXiu/statics/js/content_addtop.js"></script>
	<script type="text/javascript"> 
	$(function () {
		Wind.use('validate', 'ajaxForm', 'artDialog', function () {
		        var form = $('form.J_ajaxForms');
		        //ie处理placeholder提交问题
		        if ($.browser.msie) {
		            form.find('[placeholder]').each(function () {
		                var input = $(this);
		                if (input.val() == input.attr('placeholder')) {
		                    input.val('');
		                }
		            });
		        }
		        
		        var formloading=false;
		        //表单验证开始
		        form.validate({
					//是否在获取焦点时验证
					onfocusout:false,
					//是否在敲击键盘时验证
					onkeyup:false,
					//当鼠标掉级时验证
					onclick: false,
		            //验证错误
		            showErrors: function (errorMap, errorArr) {
						//errorMap {'name':'错误信息'}
						//errorArr [{'message':'错误信息',element:({})}]
						try{
							$(errorArr[0].element).focus();
							art.dialog({
								id:'error',
								icon: 'error',
								lock: true,
								fixed: true,
								background:"#CCCCCC",
								opacity:0,
								content: errorArr[0].message,
								cancelVal: '确定',
								cancel: function(){
									$(errorArr[0].element).focus();
								}
							});
						}catch(err){
						}
		            },
		            //验证规则
		            rules: {},
		            //验证未通过提示消息
		            messages: {},
		            //给未通过验证的元素加效果,闪烁等
		            highlight: false,
		            //是否在获取焦点时验证
		            onfocusout: false,
		            //验证通过，提交表单
		            submitHandler: function (forms) {
		            	if(formloading) return;
		                $(forms).ajaxSubmit({
		                    url: form.attr('action'), //按钮上是否自定义提交地址(多按钮情况)
		                    dataType: 'json',
		                    beforeSubmit: function (arr, $form, options) {
		                    	formloading=true;
		                    },
		                    success: function (data, statusText, xhr, $form) {
		                    	formloading=false;
		                        if(data.status){
									setCookie("refersh_time",1);
									// location.href='<?php echo U('Reg/index');?>';
									//添加成功
									Wind.use("artDialog", function () {
									    art.dialog({
									        id: "succeed",
									        icon: "succeed",
									        fixed: true,
									        lock: true,
									        background: "#CCCCCC",
									        opacity: 0,
									        content: data.info,
											button:[
												{
													name: '确定',
													callback:function(){
														location='<?php echo U('Goods/index');?>';
														return true;
													}
												}
											]
									    });
									});
								}else{
									isalert(data.info);
								}
		                    }
		                });
		            }
		        });
		    });
	});
	</script>
</body>
</html>