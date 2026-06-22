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
    <!-- sdk -->
    <script type="text/javascript" src="http://app.cloopen.com/im50/ytx-web-im.min.5-1-2.js"></script>
    
    <!-- demo业务、表情包、录音 -->
    <script type="text/javascript" src="/BaoXiu/statics/im/js/justdo.js"></script>
    <script type="text/javascript" src="/BaoXiu/statics/im/js/emoji.js"></script>
    
    <!-- boostrap文件、日期插件 -->
    <!--
    <script type="text/javascript" src="/BaoXiu/statics/im/assets/js/bootstrap.min.js"></script>-->
    <script type="text/javascript" src="/BaoXiu/statics/im/assets/js/bootstrap-datetimepicker.js"></script>
    <script type="text/javascript" src="/BaoXiu/statics/im/assets/js/bootstrap-datetimepicker.zh-CN.js"></script>
    
	<link href="/BaoXiu/statics/im/css/emoji.css" rel="stylesheet">
    <link href="/BaoXiu/statics/im/assets/css/bootstrap.css" rel="stylesheet">
    <link href="/BaoXiu/statics/im/assets/css/bootstrap-responsive.css" rel="stylesheet">
    <link href="/BaoXiu/statics/im/assets/css/bootstrap-datetimepicker.css" rel="stylesheet"> 
    <link href="/BaoXiu/statics/im/assets/css/docs.css" rel="stylesheet">
 	<link rel="apple-touch-icon-precomposed" sizes="144x144" href="/BaoXiu/statics/im/assets/ico/apple-touch-icon-144-precomposed.png">
    <link rel="apple-touch-icon-precomposed" sizes="114x114" href="/BaoXiu/statics/im/assets/ico/apple-touch-icon-114-precomposed.png">
    <link rel="apple-touch-icon-precomposed" sizes="72x72" href="/BaoXiu/statics/im/assets/ico/apple-touch-icon-72-precomposed.png">
    <link rel="apple-touch-icon-precomposed" href="/BaoXiu/statics/im/assets/ico/apple-touch-icon-57-precomposed.png">
    <link rel="shortcut icon" href="/BaoXiu/statics/im/assets/ico/favicon.png">
    <style type="text/css">
        @media (max-width: 767px){
            body {
                 padding-right: 0px;
                 padding-left: 0px;
            }
            .navbar-fixed-top,
            .navbar-fixed-bottom,
            .navbar-static-top {
                margin-right: 0px;
                margin-left: 0px;
            }
        }
        .navbar .brand{
            float: left;
            color: #eeeeee;
            margin-left: 0px;
        }
        .navbar-inverse .brand {
            color: #eeeeee;
        }
        .nav-list > .active > a, .nav-list > .active > a:hover, .nav-list > .active > a:focus{
            background-color: #0044cc;
        }
        .nav > li > a{
            color: #000000;
        }
        .navbar-inverse .navbar-inner{
            border-color: #0044cc;
            background-image: linear-gradient(to bottom, #0044cc, #0044cc);
            background-image: -webkit-gradient(linear, 0 0, 0 100%, from(#0044cc), to(#0044cc));
            background-image: -webkit-linear-gradient(top, #0044cc, #0044cc);
            filter: progid:DXImageTransform.Microsoft.gradient(startColorstr='#ff0044cc', endColorstr='#ff0044cc', GradientType=0); BACKGROUND-COLOR: #0044cc;
        }
        .nav-pills > .active > a, .nav-pills > .active > a:hover, .nav-pills > .active > a:focus{
            background-color: #0044cc;
        }
        .hero-unit {
            background-color: #d9edf7;
            padding-top: 60px;
            padding-bottom: 30px;
            padding-left: 60px;
            padding-right: 60px;
            margin-bottom: 0px;
            margin-top: 20px;
        }
        .scrollspy-contact-example{
            height: 330px;
            overflow: auto;
            position: relative;
            margin-bottom: 10px;
        }
        .scrollspy-content-example{
            height: 360px;
            overflow: auto;
            position: relative;
            margin-top: 12px;
            margin-bottom: 10px;
        }
        .alert{
            word-break:break-all;
            width: 60%;
            margin-top: 6px;
            margin-bottom: 6px;
        }
        .alert-right{
            float: right;
            margin-right: 12px;
            padding: 8px 14px 8px 14px;
        }
        .alert-left{
            float: left;
            margin-left: 12px;
            padding: 8px 14px 8px 14px;
        }
        div code{
            font-size:18px;
        }
        .modal-body div{
            height: 30px;
            padding-bottom: 6px;
        }
        #pop .table-striped{
            margin-bottom: 0px;
        }
        #pop .table-striped td{
             border-left: 0px solid #dddddd;
         }
        #pop .label{
            margin-left:10px;
            cursor:pointer;
            line-height:18px;
        }
        .emoji-img {
            width: 18px;
            height: 18px;
        }
        #im_send_content_copy{
            display: none;
        }
        #im_send_content{
            background-color:white;
            height:55px;
            max-width:750px;
            font-size:18px;
            font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif;
            margin:0 0 0 0;
            overflow-y: auto;
            overflow-x: hidden;
        }
        #im_content_list pre{
            font-size:18px;
            font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif;
            border: none;
            background: none;
            margin:0 0 0 0;
        }
        .navbar-form{display: none;}
    </style>
    
</head>
<body id="im_body1" style="overflow-x: hidden; overflow-y: auto; height: 500px;" onkeydown="IM.EV_keyCode(event)">
    <div id="im_body" style="overflow: hidden;">
        <!--<body>-->
        <div id="navbar" class="navbar navbar-inverse navbar-fixed-top" style="z-index: 999999">
            <div class="navbar-inner">
                <div class="container">
                    <button type="button" class="btn btn-navbar" data-toggle="collapse" data-target=".nav-collapse">
                        <span class="icon-bar"></span>
                        <span class="icon-bar"></span>
                        <span class="icon-bar"></span>
                    </button>
                    <span><audio id="im_ring" src="js/ring.mp3"></audio></span>
                    <span style="float: left;display: block;font-size: 20px;font-weight: 200;
                    padding-top: 10px;padding-right: 20px;padding-bottom: 10px;padding-left: 20px;text-shadow: 0px 0px 0px;color:#eee">云通讯 IM</span>
                    <div id="navbar_login" class="nav-collapse in collapse" style="height: auto;">
                        <div class="navbar-form pull-right">
                            <input id='voip_account' style="width:160px;margin-right: 5px;" type="text" placeholder="VOIP 账号" value="8008937200000006">
	                   		<input id='voip_pwd' style="width:160px;margin-right: 5px" type="text" placeholder="VOIP 密码" value="jtiSkQ6N">
                            <input class="btn" type="button" onclick="IM.DO_login()" value="登录" />
                        </div>
                    </div>
                    <div id="navbar_login_show" class="nav-collapse in collapse" style="display:none; height: auto; float: right;">
                      
                    </div>
                </div>
            </div>
        </div>

        <div id="hero-unit" class="hero-unit">
            <div class="container">
                <div class="row">
                    <div class="span12">
                        <div style="z-index: 778888; position: relative; left: 0px; top: 0px; display: none;">
                            <div id="alert-error" class="alert alert-error text-center" style="display: none;">
                                <button type="button" class="close" data-dismiss="alert" onclick="IM.HTML_closeAlert('alert-error')">×</button>
                                <strong id="alert-error_content">Oh snap!...</strong>
                            </div>
                            <div id="alert-info" class="alert alert-info text-center" style="display: none;">
                                <button type="button" class="close" data-dismiss="alert" onclick="IM.HTML_closeAlert('alert-info')">×</button>
                                <strong id="alert-info_content">Oh snap!...</strong>
                            </div>
                            <div id="alert-warning" class="alert alert-warning text-center" style="display: none;">
                                <button type="button" class="close" data-dismiss="alert" onclick="IM.HTML_closeAlert('alert-warning')">×</button>
                                <strong id="alert-warning_content">Oh snap!...</strong>
                            </div>
                            <div id="alert-success" class="alert alert-success text-center" style="display: none;">
                                <button type="button" class="close" data-dismiss="alert" onclick="IM.HTML_closeAlert('alert-success')">×</button>
                                <strong id="alert-success_content">Oh snap!...</strong>
                            </div>
                        </div>

                        <div class="row">
                            <div class="span4">
                                <div>
                                    <ul id="im_contact_type" class="nav nav-pills">
                                        <li contact_type="C" onclick="IM.DO_choose_contact_type('C')" class="active"><a href="#">沟通</a></li>
                                        <!-- <li contact_type="G" onclick="IM.DO_choose_contact_type('G')"><a href="#">群组</a></li> -->
                                        <li contact_type="M" onclick="IM.DO_choose_contact_type('M')" style="display:none"><a href="#">客服</a></li>
                                    </ul>
                                </div>
                                <div id="im_add" class="input-prepend" style="display:none;">
                                    <span class="add-on"><i class="icon-user"></i></span>
                                    <input class="span3" imtype="im_add_contact" type="text" placeholder="填写对方帐号，点击添加!">
                                    <input class="span3" imtype="im_add_group" type="text" placeholder="填写群组名称，创建群组!" style="display:none;">
                                    <input class="span3" imtype="im_add_mcm" type="text" placeholder="选择客服号咨询!" style="display:none;" disabled>
                                    <button class="btn" imtype="im_add_btn_contact" type="button" onclick="IM.DO_addContactToList()">Add</button>
                                    <div class="btn-group" imtype="im_add_btn_group" style="display: none;">
                                        <button class="btn dropdown-toggle" data-toggle="dropdown">Add<span class="caret"></span></button>
                                        <ul class="dropdown-menu">
                                            <li><a href="#" onclick="IM.DO_addGroupToList(1)">默认可直接加入</a></li>
                                            <li><a href="#" onclick="IM.DO_addGroupToList(2)">需要身份验证</a></li>
                                            <li><a href="#" onclick="IM.DO_addGroupToList(3)">私有群组,仅能管理员邀请</a></li>
                                            <li><a href="#" onclick="IM.DO_addGroupToList(4);">创建讨论组</a></li>
                                        </ul>
                                    </div>
                                </div>
                                <div id="im_contact" data-spy="scroll" data-target="#navbarExample" data-offset="0" class="scrollspy-contact-example" style="background-color: white">
                                    <ul id="im_contact_list" class="nav nav-list"> </ul>
                                </div>
                            </div>
                            <div class="span8">
                                <div class="row">
                                    <div class="span8">
										<div id="im_content_list" data-spy="scroll" data-target="#navbarExample" data-offset="0" class="scrollspy-content-example" style="background-color: white">
										<div id="getHistoryMsgDiv" style="width: 100%;height:20px;text-align: center;z-index: 1;position: relative;top:25px;display:none;"></div>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="span8">
                                        <div class="input-append span8" style="position: relative; margin:0 0 2px 0;">
                                            <div class="row">
                                                <div class="span4">
                                                    <div id="emoji_div" class="span8 popover top" style="display:none; top: -140px; max-width: 750px; margin-left: 5px;">
                                                        <div class="arrow"></div>
                                                        <div class="popover-content" style="max-height: 120px; font-size:18px; overflow-y: auto">
                                                        </div>
                                                    </div>
                                                    <div id="groupMemList_div" class="span8 popover top" style="display:none; top: 20px; max-width: 35%; margin-left: 0px;">
                                                        <div class="popover-content" style="max-height: 120px; font-size:18px; overflow-y: auto">
                                                        </div>
                                                    </div>
                                                    <span class="add-on" onclick="IM.HTML_showOrHideEmojiDiv()"><label><i class="icon-heart"></i></label></span>
                                                    <!-- <span id="camera_button" class="add-on" onclick="IM.DO_takePicture()" style="cursor:pointer;" ><i class="icon-camera"></i></span>
                                                    <span class="add-on" ><label for="im_attachment_file" id="file_button"><i class="icon-folder-open"></i></label></span> -->
                                                    <!-- <span class="add-on" ><label for="im_image_file" id="image_button" ><i class="icon-picture"></i></label></span> -->
                                                   	<!-- <span class="add-on" id="voipInvite" onclick="IM.DO_inviteCall(1)" style="cursor:pointer;"><i class="icon-facetime-video"></i></span>
                                                   	<span class="add-on" id="voiceInvite" onclick="IM.DO_inviteCall(0)" style="cursor:pointer;"><i class="icon-volume-up"></i></span> -->
                                                    <!-- <span class="add-on" id="startRecorder" onclick="IM.DO_startRecorder()" style="cursor:pointer;" ><img style="width:15px;height:13px;padding-bottom: 3px;" src="assets/img/1801322612444452.png" /></span> -->
													<!-- <span id="fireMessage" class="add-on" onclick="IM.DO_fireMsg(this)" style="cursor:pointer;">阅后即焚</span> -->
                                                  
                                                     <!-- <input type="hide" name="im_image_file" id="im_image_file" style="display:none;margin: 0 auto;" onclick="IM.DO_im_image_file()">
                                                     <input type="hide" name="im_attachment_file" id="im_attachment_file" style="display:none;margin: 0 auto;" onclick="IM.DO_im_attachment_file()"> -->
                                                     <span class="add-on" onclick="get_history()"><label><i class="">历史消息</i></label></span>
                                                </div>
                                                <div id="sendMenu" class="input-append span4" style="position: relative;">
	                                                <div class="span4 pull-right">
	                                                	<span style="float:right;"><button class="btn" type="button" onclick="IM.DO_sendMsg()">Send</button></span>
	                                                    <span class="add-on" style="float:right">Ctrl+Enter 发送</span>
	                                                </div>
                                            	</div>
                                            </div>

                                        </div>
                                    </div>
                                </div>
                    
                                <div id="contentEditDiv" class="row" style="position:relative;top:-10px">
                                    <div class="span8">
                                        <pre id="im_send_content" contenteditable="true"></pre>
                                        <pre id="im_send_content_copy"></pre>
                                    </div>
                                </div>

                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </div>

        <div id="lvjing" style="display: block; z-index: 668888; position: absolute; margin-left: 0px; padding-left: 0px; left: 0px; top: 0px; height: 0px; width: 0px;">
            <canvas id="lvjing_canvas" style="border:1px solid #aaa; display: block;"></canvas>
            <img style="display: block;position: absolute; top:0px; left:0px;" src="assets/img/logo-blue.png" />
        </div>
        <div id="pop" oncontextmenu="IM.preventDefault(event)" style="display:none; z-index: 888887; width: 100%; position: absolute; top: 0px;left: 0px; margin: 20px 0 20px 0;">
            <div class="container">
                <div class="row" style="margin: 20px 30px 20px 30px;">
                </div>
            </div>
        </div>

        <div id="pop_photo" style="display:none; z-index: 888888; width: 100%; height:auto; position: absolute; top: 0px;left: 0px; margin: 5px 0 5px 0;">
            <div class="carousel slide" imtype="pop_photo_top" style="position: relative; top: auto; left: auto; right: auto; margin: 0 auto 0px; z-index: 1; max-width: 100%;">
                <div class="carousel-inner">
                    <div class="carousel slide" id="carousels" style="text-align: center;">
                    </div>
                </div>
                <a class="left carousel-control" href="#myCarousel" data-slide="prev" onclick="IM.DO_pop_photo_up()">‹</a>
                <a class="right carousel-control" href="#myCarousel" data-slide="next" onclick="IM.DO_pop_photo_down()">›</a>
                <a class="right carousel-control" href="#myCarousel" data-slide="next" style="top:5%; height:auto;" onclick="IM.HTML_pop_photo_hide()">×</a>
            </div>
        </div>
        <div id="pop_takePicture" style="display:none; z-index: 888889; width: 100%; height:auto; position: absolute; top: 0px;left: 0px; margin: 5px 0 5px 0;">
            <div class="carousel slide" imtype="pop_takePicture_top" style="position: relative; top: auto; left: auto; right: auto; margin: 0 auto 0px; z-index: 1; max-width: 100%;">
            	<div id="takePhoto" class="modal" style="position: relative; top: auto; left: auto; right: auto; margin: 0 auto 0px; z-index: 1; max-width: 100%;text-align:center;border:0px;">
                    <video autoplay id="video" width="100%" style="position:relative;top:-20px;left:0px;background-color:gray;" ></video>
                    <div style="position:relative;bottom:25px;left:auto;right:auto;padding-top:5px;background:#333">
	                    <a onclick="IM._cancelTakePic();" style="position:relative;right:10%;text-decoration: none;color:white">取消</a>
	                    <img class="img-circle" src="assets/img/white.png" id="snap" onclick="IM._snapshot()" />
                    </div>
                </div>
            </div>
        </div>
        <div id="pop_videoView" style="display: none; width: 100%; position: absolute; top: 0px;left: 0px; margin: 5px 0 5px 0;">
            <canvas id="videoViewCanvas" style="width:100%;z-index: 50;position: absolute;top:0px;left:0px;" ></canvas>
           	<div id="videoView" style="width:50%;position: absolute; top: 40px; z-index: 100; text-align:center;display:none;background:gray">
                 <video autoplay="autoplay" id="receivedVideo" width="100%" style="z-index:200;" ></video>
                 <video autoplay="autoplay" id="localVideo" width="25%" style="position:absolute;top:0px;right:-1px; z-index:300;" ></video>
                
            </div>
            <div id="voiceCallDiv_audio" style="width:50%;position: absolute; top: 40px; z-index: 100; text-align:center;display:none;background:gray;padding-top:20px;padding-bottom:10px">
                 <audio id="voiceCallAudio" autoplay="autoplay" controls="controls"></audio>
            </div>
            
            <audio id="voipCallRing" src="js/ringback.wav" style="display:none" loop="loop"></audio>
        </div>
        <div id="pop_recorder" style="display: none; width: 100%; position: absolute; top: 0px;left: 0px; margin: 5px 0 5px 0;" >
        	<canvas id="recorderCanvas" style="width:100%;position: absolute;top:0px;left:0px;" ></canvas>
        	<div style="position:absolute;top:200px;left:200px;z-index:100;width:430px" >
	        	<div style="position:relative;top:40px;z-index:200;height: 30px;width: 200px;"></div>
	        	<audio id="recorderAudio" controls="controls" autoplay="autoplay" style="float: left;margin-right: 5px;height:37px;"></audio>
	        	<button class="btn btn-primary" onclick="IM.DO_endRecorder()" style="margin-top: 7px;">完成</button>
	        	<button class="btn btn-primary" onclick="IM.EV_cancel()" style="margin-top: 7px;">取消</button>
        	</div>
        </div>
		<audio style="display:none;" id="audio" controls="controls" autoplay="autoplay" loop="loop"></audio>
        <!-- <canvas style="display:none;" id="canvas" width="270px" height="200px"></canvas> -->
    </div>
    <script src="/BaoXiu/statics/js/common.js"></script>
    <script type="text/javascript">

    $(document).ready(function() {
        IM.init();
        IM.EV_login($("#voip_account").val(),$("#voip_pwd").val(),"",get_time());
        //添加联系人列表
        $.ajax({
                // type: "post",
                url : IM._get_contact_list,
                dataType : 'json',
                data : {},
                success : function(result) {
                    // alert("成功");
                    $.each(result, function(i, item) {
                        $('#im_add').find('input[imtype="im_add_contact"]').val(item.from_voip);
                        IM.DO_addContactToList();
                    });
                },
                error : function() {
                    // alert("傻逼");
                    // var resp = {};
                    // resp.msg = 'Get SIG fail from 3rd server!';
                    // onError(resp);
                },
                    timeout : 5000
            });
    });
   function get_time()
   {
        var currDate = new Date();
        var d = new Date();
        var YMDHMS = d.getFullYear()+(d.getMonth()+1)+ d.getDate()+ d.getHours() +d.getMinutes()+ d.getSeconds(); 
       return YMDHMS;
    }
    function get_history(){
        var content_type = '';
        var content_you = '';
        var b = false;
        $('#im_contact_list').find('li').each(function() {
            if ($(this).hasClass('active')) {
                content_type = $(this).attr('contact_type');
                content_you = $(this).attr('contact_you');   //通过active查找要发送给对方用户的voip
                b = true;
            }
        });
        if (!b) {
            alert("请选择要对话的联系人或群组");
            return;
        };
        alert(content_you);
    }
</script>

</body>
</html>