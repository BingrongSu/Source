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
<style>
.home_info li em {
float: left;
width: 100px;
font-style: normal;
}
li {
list-style: none;
}
.col-auto { overflow: auto; _zoom: 1;_float: left;padding-top: 40px;padding-left: 20px;}
.col-right { float: left; width: 45%; overflow: hidden; margin-left: 6px; padding-right: 20px;padding-top: 40px;}
</style>
</head>

<body class="J_scroll_fixed">
<div class="wrap">
    <form class="well form-search" method="post" action="">
        <div class="search_type cc mb10">
            <div class="mb10">
                <span class="mr20">
                    时间：
                    <input type="text" id="start_time" name="start_time" class="J_date" value="" style="width: 120px;" autocomplete="off">-
                    <input type="text" id="end_time" class="J_date" name="end_time" value="" style="width: 120px;" autocomplete="off"> &nbsp; &nbsp;
                    <input type="button" id="repaire" class="btn" value="搜索" />
                </span>
            </div>
        </div>
    </form>
    <div class="table_full">
        <div class="col-right">
            <div id="main" style="height:700px"></div>
        </div>
  <!--   </div>
    <div class="table_full"> -->
        <div class="col-auto">
            <div id="main1" style="height:700px"></div>
        </div>
    </div>
</div>
<script src="/BaoXiu/statics/js/common.js"></script>
<script src="/BaoXiu/statics/js/echart/build/dist/echarts.js"></script>
<script type="text/javascript">
$(function(){
    function drawpie(id,data){
        // 路径配置
        require.config({
            paths: {
                echarts: '/BaoXiu/statics/js/echart/build/dist'
            }
        });
        
        // 使用
        require(
            [
                'echarts',
                'echarts/chart/pie' // 使用柱状图就加载bar模块，按需加载
                // 'echarts/chart/funnel'
            ],
            function (ec) {
                // 基于准备好的dom，初始化echarts图表
                var myChart = ec.init(document.getElementById(id));
                // 为echarts对象加载数据 
                myChart.setOption({
                        title : {
                            text: '联通报修平台',
                            subtext: data.title,
                            x:'center'
                        },
                        tooltip : {
                            trigger: 'item',
                            formatter: "{a} <br/>{b} : {c} ({d}%)"
                        },
                        legend: {    //左边文字列表
                            orient : 'vertical',
                            x : 'left',
                            data:data.legend
                        },
                        toolbox: {    //右上角工具栏
                            show : true,
                            feature : {
                                mark : {show: true},
                                dataView : {show: true, readOnly: false},
                                magicType : {
                                    show: true, 
                                    type: ['pie', 'funnel'],
                                    option: {
                                        funnel: {
                                            x: '25%',
                                            width: '50%',
                                            funnelAlign: 'left',
                                            max: 1548
                                        }
                                    }
                                },
                                restore : {show: true},
                                saveAsImage : {show: true}
                            }
                        },
                        calculable : true,
                        series : [
                            {
                                name:'访问来源',
                                type:'pie',
                                radius : '55%',
                                center: ['50%', '60%'],
                                data:data.series
                            }
                        ]
                    }
                ); 
            }
        );
    }

    $("#repaire").on('click', function (e) {
        e.preventDefault();
        var start_time=$("#start_time").val();
        var end_time=$("#end_time").val();
        var data="";
        // drawpie("main",data);
        // drawpie("main1",data);

        // name = '{"name":"computer",value:"0"}';
        // uw=name.replace(/^\{(.*)}$/,"$1");  //替换中括号
        
        $.ajax({
            type: 'POST',
            url: "<?php echo u('Main/repare_info');?>",
            data:{"start_time":start_time,"end_time":end_time},
            datatype: "json",
            beforeSend:function(){
                $(".fa-spin").show();
            },
            success:function(data){
                data=jQuery.parseJSON(data);
                // alert(data.data_1.legend);
                drawpie("main",data.data_1);
                drawpie("main1",data.data_2);
            },
            error:function(){alert("请求失败")},
        });
    });

    //默认执行
    function init(){
        var start_time=$("#start_time").val();
        var end_time=$("#end_time").val();
        $.ajax({
            type: 'POST',
            url: "<?php echo u('Main/repare_info');?>",
            data:{"start_time":start_time,"end_time":end_time},
            datatype: "json",
            beforeSend:function(){
                $(".fa-spin").show();
            },
            success:function(data){
                data=jQuery.parseJSON(data);
                // alert(data.data_1.legend);
                drawpie("main",data.data_1);
                drawpie("main1",data.data_2);
            },
            error:function(){alert("请求失败")},
        });
    }
    window.onload=init;
});
</script>
</body>
</html>