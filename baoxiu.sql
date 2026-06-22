/*
Navicat MySQL Data Transfer

Source Server         : 本地
Source Server Version : 50624
Source Host           : 127.0.0.1:3306
Source Database       : baoxiu

Target Server Type    : MYSQL
Target Server Version : 50624
File Encoding         : 65001

Date: 2016-01-28 16:38:54
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for sp_ad
-- ----------------------------
DROP TABLE IF EXISTS `sp_ad`;
CREATE TABLE `sp_ad` (
  `ad_id` bigint(20) NOT NULL AUTO_INCREMENT COMMENT '广告id',
  `ad_name` varchar(255) NOT NULL,
  `ad_content` text,
  `status` int(2) NOT NULL DEFAULT '1' COMMENT '状态，1显示，0不显示',
  PRIMARY KEY (`ad_id`),
  KEY `ad_name` (`ad_name`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_ad
-- ----------------------------

-- ----------------------------
-- Table structure for sp_asset
-- ----------------------------
DROP TABLE IF EXISTS `sp_asset`;
CREATE TABLE `sp_asset` (
  `aid` bigint(20) NOT NULL AUTO_INCREMENT,
  `key` varchar(50) NOT NULL,
  `filename` varchar(50) DEFAULT NULL,
  `filesize` int(11) DEFAULT NULL,
  `filepath` varchar(200) NOT NULL,
  `uploadtime` int(11) NOT NULL,
  `status` int(2) NOT NULL DEFAULT '1',
  `meta` text,
  `suffix` varchar(50) DEFAULT NULL,
  `download_times` int(6) NOT NULL,
  PRIMARY KEY (`aid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_asset
-- ----------------------------

-- ----------------------------
-- Table structure for sp_auth_access
-- ----------------------------
DROP TABLE IF EXISTS `sp_auth_access`;
CREATE TABLE `sp_auth_access` (
  `role_id` mediumint(8) unsigned NOT NULL COMMENT '角色',
  `rule_name` varchar(255) NOT NULL COMMENT '规则唯一英文标识,全小写',
  `type` varchar(30) DEFAULT NULL COMMENT '权限规则分类，请加应用前缀,如admin_',
  KEY `role_id` (`role_id`),
  KEY `rule_name` (`rule_name`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_auth_access
-- ----------------------------

-- ----------------------------
-- Table structure for sp_auth_rule
-- ----------------------------
DROP TABLE IF EXISTS `sp_auth_rule`;
CREATE TABLE `sp_auth_rule` (
  `id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '规则id,自增主键',
  `module` varchar(20) NOT NULL COMMENT '规则所属module',
  `type` varchar(30) NOT NULL DEFAULT '1' COMMENT '权限规则分类，请加应用前缀,如admin_',
  `name` varchar(255) NOT NULL DEFAULT '' COMMENT '规则唯一英文标识,全小写',
  `param` varchar(255) DEFAULT NULL COMMENT '额外url参数',
  `title` varchar(20) NOT NULL DEFAULT '' COMMENT '规则中文描述',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '是否有效(0:无效,1:有效)',
  `condition` varchar(300) NOT NULL DEFAULT '' COMMENT '规则附加条件',
  PRIMARY KEY (`id`),
  KEY `module` (`module`,`status`,`type`)
) ENGINE=MyISAM AUTO_INCREMENT=170 DEFAULT CHARSET=utf8 COMMENT='权限规则表';

-- ----------------------------
-- Records of sp_auth_rule
-- ----------------------------
INSERT INTO `sp_auth_rule` VALUES ('1', 'Admin', 'admin_url', 'admin/content/default', null, '内容管理', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('2', 'Api', 'admin_url', 'api/guestbookadmin/index', null, '所有留言', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('3', 'Api', 'admin_url', 'api/guestbookadmin/delete', null, '删除网站留言', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('4', 'Comment', 'admin_url', 'comment/commentadmin/index', null, '评论管理', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('5', 'Comment', 'admin_url', 'comment/commentadmin/delete', null, '删除评论', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('6', 'Comment', 'admin_url', 'comment/commentadmin/check', null, '评论审核', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('7', 'Portal', 'admin_url', 'portal/adminpost/index', null, '文章管理', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('8', 'Portal', 'admin_url', 'portal/adminpost/listorders', null, '文章排序', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('9', 'Portal', 'admin_url', 'portal/adminpost/top', null, '文章置顶', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('10', 'Portal', 'admin_url', 'portal/adminpost/recommend', null, '文章推荐', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('11', 'Portal', 'admin_url', 'portal/adminpost/move', null, '批量移动', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('12', 'Portal', 'admin_url', 'portal/adminpost/check', null, '文章审核', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('13', 'Portal', 'admin_url', 'portal/adminpost/delete', null, '删除文章', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('14', 'Portal', 'admin_url', 'portal/adminpost/edit', null, '编辑文章', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('15', 'Portal', 'admin_url', 'portal/adminpost/edit_post', null, '提交编辑', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('16', 'Portal', 'admin_url', 'portal/adminpost/add', null, '添加文章', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('17', 'Portal', 'admin_url', 'portal/adminpost/add_post', null, '提交添加', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('18', 'Portal', 'admin_url', 'portal/adminterm/index', null, '分类管理', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('19', 'Portal', 'admin_url', 'portal/adminterm/listorders', null, '文章分类排序', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('20', 'Portal', 'admin_url', 'portal/adminterm/delete', null, '删除分类', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('21', 'Portal', 'admin_url', 'portal/adminterm/edit', null, '编辑分类', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('22', 'Portal', 'admin_url', 'portal/adminterm/edit_post', null, '提交编辑', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('23', 'Portal', 'admin_url', 'portal/adminterm/add', null, '添加分类', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('24', 'Portal', 'admin_url', 'portal/adminterm/add_post', null, '提交添加', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('25', 'Portal', 'admin_url', 'portal/adminpage/index', null, '页面管理', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('26', 'Portal', 'admin_url', 'portal/adminpage/listorders', null, '页面排序', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('27', 'Portal', 'admin_url', 'portal/adminpage/delete', null, '删除页面', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('28', 'Portal', 'admin_url', 'portal/adminpage/edit', null, '编辑页面', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('29', 'Portal', 'admin_url', 'portal/adminpage/edit_post', null, '提交编辑', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('30', 'Portal', 'admin_url', 'portal/adminpage/add', null, '添加页面', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('31', 'Portal', 'admin_url', 'portal/adminpage/add_post', null, '提交添加', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('32', 'Admin', 'admin_url', 'admin/recycle/default', null, '回收站', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('33', 'Portal', 'admin_url', 'portal/adminpost/recyclebin', null, '文章回收', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('34', 'Portal', 'admin_url', 'portal/adminpost/restore', null, '文章还原', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('35', 'Portal', 'admin_url', 'portal/adminpost/clean', null, '彻底删除', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('36', 'Portal', 'admin_url', 'portal/adminpage/recyclebin', null, '页面回收', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('37', 'Portal', 'admin_url', 'portal/adminpage/clean', null, '彻底删除', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('38', 'Portal', 'admin_url', 'portal/adminpage/restore', null, '页面还原', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('39', 'Admin', 'admin_url', 'admin/extension/default', null, '扩展工具', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('40', 'Admin', 'admin_url', 'admin/backup/default', null, '备份管理', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('41', 'Admin', 'admin_url', 'admin/backup/restore', null, '数据还原', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('42', 'Admin', 'admin_url', 'admin/backup/index', null, '数据备份', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('43', 'Admin', 'admin_url', 'admin/backup/index_post', null, '提交数据备份', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('44', 'Admin', 'admin_url', 'admin/backup/download', null, '下载备份', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('45', 'Admin', 'admin_url', 'admin/backup/del_backup', null, '删除备份', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('46', 'Admin', 'admin_url', 'admin/backup/import', null, '数据备份导入', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('47', 'Admin', 'admin_url', 'admin/plugin/index', null, '插件管理', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('48', 'Admin', 'admin_url', 'admin/plugin/toggle', null, '插件启用切换', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('49', 'Admin', 'admin_url', 'admin/plugin/setting', null, '插件设置', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('50', 'Admin', 'admin_url', 'admin/plugin/setting_post', null, '插件设置提交', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('51', 'Admin', 'admin_url', 'admin/plugin/install', null, '插件安装', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('52', 'Admin', 'admin_url', 'admin/plugin/uninstall', null, '插件卸载', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('53', 'Admin', 'admin_url', 'admin/slide/default', null, '幻灯片', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('54', 'Admin', 'admin_url', 'admin/slide/index', null, '幻灯片管理', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('55', 'Admin', 'admin_url', 'admin/slide/listorders', null, '幻灯片排序', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('56', 'Admin', 'admin_url', 'admin/slide/toggle', null, '幻灯片显示切换', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('57', 'Admin', 'admin_url', 'admin/slide/delete', null, '删除幻灯片', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('58', 'Admin', 'admin_url', 'admin/slide/edit', null, '编辑幻灯片', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('59', 'Admin', 'admin_url', 'admin/slide/edit_post', null, '提交编辑', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('60', 'Admin', 'admin_url', 'admin/slide/add', null, '添加幻灯片', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('61', 'Admin', 'admin_url', 'admin/slide/add_post', null, '提交添加', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('62', 'Admin', 'admin_url', 'admin/slidecat/index', null, '幻灯片分类', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('63', 'Admin', 'admin_url', 'admin/slidecat/delete', null, '删除分类', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('64', 'Admin', 'admin_url', 'admin/slidecat/edit', null, '编辑分类', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('65', 'Admin', 'admin_url', 'admin/slidecat/edit_post', null, '提交编辑', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('66', 'Admin', 'admin_url', 'admin/slidecat/add', null, '添加分类', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('67', 'Admin', 'admin_url', 'admin/slidecat/add_post', null, '提交添加', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('68', 'Admin', 'admin_url', 'admin/ad/index', null, '网站广告', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('69', 'Admin', 'admin_url', 'admin/ad/toggle', null, '广告显示切换', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('70', 'Admin', 'admin_url', 'admin/ad/delete', null, '删除广告', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('71', 'Admin', 'admin_url', 'admin/ad/edit', null, '编辑广告', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('72', 'Admin', 'admin_url', 'admin/ad/edit_post', null, '提交编辑', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('73', 'Admin', 'admin_url', 'admin/ad/add', null, '添加广告', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('74', 'Admin', 'admin_url', 'admin/ad/add_post', null, '提交添加', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('75', 'Admin', 'admin_url', 'admin/link/index', null, '友情链接', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('76', 'Admin', 'admin_url', 'admin/link/listorders', null, '友情链接排序', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('77', 'Admin', 'admin_url', 'admin/link/toggle', null, '友链显示切换', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('78', 'Admin', 'admin_url', 'admin/link/delete', null, '删除友情链接', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('79', 'Admin', 'admin_url', 'admin/link/edit', null, '编辑友情链接', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('80', 'Admin', 'admin_url', 'admin/link/edit_post', null, '提交编辑', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('81', 'Admin', 'admin_url', 'admin/link/add', null, '添加友情链接', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('82', 'Admin', 'admin_url', 'admin/link/add_post', null, '提交添加', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('83', 'Api', 'admin_url', 'api/oauthadmin/setting', null, '第三方登陆', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('84', 'Api', 'admin_url', 'api/oauthadmin/setting_post', null, '提交设置', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('85', 'Admin', 'admin_url', 'admin/menu/default', null, '菜单管理', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('86', 'Admin', 'admin_url', 'admin/navcat/default1', null, '前台菜单', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('87', 'Admin', 'admin_url', 'admin/nav/index', null, '菜单管理', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('88', 'Admin', 'admin_url', 'admin/nav/listorders', null, '前台导航排序', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('89', 'Admin', 'admin_url', 'admin/nav/delete', null, '删除菜单', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('90', 'Admin', 'admin_url', 'admin/nav/edit', null, '编辑菜单', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('91', 'Admin', 'admin_url', 'admin/nav/edit_post', null, '提交编辑', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('92', 'Admin', 'admin_url', 'admin/nav/add', null, '添加菜单', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('93', 'Admin', 'admin_url', 'admin/nav/add_post', null, '提交添加', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('94', 'Admin', 'admin_url', 'admin/navcat/index', null, '菜单分类', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('95', 'Admin', 'admin_url', 'admin/navcat/delete', null, '删除分类', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('96', 'Admin', 'admin_url', 'admin/navcat/edit', null, '编辑分类', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('97', 'Admin', 'admin_url', 'admin/navcat/edit_post', null, '提交编辑', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('98', 'Admin', 'admin_url', 'admin/navcat/add', null, '添加分类', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('99', 'Admin', 'admin_url', 'admin/navcat/add_post', null, '提交添加', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('100', 'Admin', 'admin_url', 'admin/menu/index', null, '后台菜单', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('101', 'Admin', 'admin_url', 'admin/menu/add', null, '添加菜单', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('102', 'Admin', 'admin_url', 'admin/menu/add_post', null, '提交添加', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('103', 'Admin', 'admin_url', 'admin/menu/listorders', null, '后台菜单排序', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('104', 'Admin', 'admin_url', 'admin/menu/export_menu', null, '菜单备份', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('105', 'Admin', 'admin_url', 'admin/menu/edit', null, '编辑菜单', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('106', 'Admin', 'admin_url', 'admin/menu/edit_post', null, '提交编辑', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('107', 'Admin', 'admin_url', 'admin/menu/delete', null, '删除菜单', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('108', 'Admin', 'admin_url', 'admin/menu/lists', null, '所有菜单', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('109', 'Admin', 'admin_url', 'admin/setting/default', null, '设置', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('110', 'Admin', 'admin_url', 'admin/setting/userdefault', null, '个人信息', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('111', 'Admin', 'admin_url', 'admin/user/userinfo', null, '修改信息', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('112', 'Admin', 'admin_url', 'admin/user/userinfo_post', null, '修改信息提交', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('113', 'Admin', 'admin_url', 'admin/setting/password', null, '修改密码', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('114', 'Admin', 'admin_url', 'admin/setting/password_post', null, '提交修改', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('115', 'Admin', 'admin_url', 'admin/setting/site', null, '网站信息', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('116', 'Admin', 'admin_url', 'admin/setting/site_post', null, '提交修改', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('117', 'Admin', 'admin_url', 'admin/route/index', null, '路由列表', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('118', 'Admin', 'admin_url', 'admin/route/add', null, '路由添加', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('119', 'Admin', 'admin_url', 'admin/route/add_post', null, '路由添加提交', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('120', 'Admin', 'admin_url', 'admin/route/edit', null, '路由编辑', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('121', 'Admin', 'admin_url', 'admin/route/edit_post', null, '路由编辑提交', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('122', 'Admin', 'admin_url', 'admin/route/delete', null, '路由删除', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('123', 'Admin', 'admin_url', 'admin/route/ban', null, '路由禁止', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('124', 'Admin', 'admin_url', 'admin/route/open', null, '路由启用', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('125', 'Admin', 'admin_url', 'admin/route/listorders', null, '路由排序', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('126', 'Admin', 'admin_url', 'admin/mailer/default', null, '邮箱配置', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('127', 'Admin', 'admin_url', 'admin/mailer/index', null, 'SMTP配置', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('128', 'Admin', 'admin_url', 'admin/mailer/index_post', null, '提交配置', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('129', 'Admin', 'admin_url', 'admin/mailer/active', null, '邮件模板', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('130', 'Admin', 'admin_url', 'admin/mailer/active_post', null, '提交模板', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('131', 'Admin', 'admin_url', 'admin/setting/clearcache', null, '清除缓存', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('132', 'User', 'admin_url', 'user/indexadmin/default', null, '用户管理', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('133', 'User', 'admin_url', 'user/indexadmin/default1', null, '用户组', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('134', 'User', 'admin_url', 'user/indexadmin/index', null, '本站用户', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('135', 'User', 'admin_url', 'user/indexadmin/ban', null, '拉黑会员', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('136', 'User', 'admin_url', 'user/indexadmin/cancelban', null, '启用会员', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('137', 'User', 'admin_url', 'user/oauthadmin/index', null, '第三方用户', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('138', 'User', 'admin_url', 'user/oauthadmin/delete', null, '第三方用户解绑', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('139', 'User', 'admin_url', 'user/indexadmin/default3', null, '管理组', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('140', 'Admin', 'admin_url', 'admin/rbac/index', null, '角色管理', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('141', 'Admin', 'admin_url', 'admin/rbac/member', null, '成员管理', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('142', 'Admin', 'admin_url', 'admin/rbac/authorize', null, '权限设置', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('143', 'Admin', 'admin_url', 'admin/rbac/authorize_post', null, '提交设置', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('144', 'Admin', 'admin_url', 'admin/rbac/roleedit', null, '编辑角色', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('145', 'Admin', 'admin_url', 'admin/rbac/roleedit_post', null, '提交编辑', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('146', 'Admin', 'admin_url', 'admin/rbac/roledelete', null, '删除角色', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('147', 'Admin', 'admin_url', 'admin/rbac/roleadd', null, '添加角色', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('148', 'Admin', 'admin_url', 'admin/rbac/roleadd_post', null, '提交添加', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('149', 'Admin', 'admin_url', 'admin/user/index', null, '管理员', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('150', 'Admin', 'admin_url', 'admin/user/delete', null, '删除管理员', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('151', 'Admin', 'admin_url', 'admin/user/edit', null, '管理员编辑', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('152', 'Admin', 'admin_url', 'admin/user/edit_post', null, '编辑提交', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('153', 'Admin', 'admin_url', 'admin/user/add', null, '管理员添加', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('154', 'Admin', 'admin_url', 'admin/user/add_post', null, '添加提交', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('155', 'Admin', 'admin_url', 'admin/plugin/update', null, '插件更新', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('156', 'Admin', 'admin_url', 'admin/storage/index', null, '文件存储', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('157', 'Admin', 'admin_url', 'admin/storage/setting_post', null, '文件存储设置提交', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('158', 'Admin', 'admin_url', 'admin/slide/ban', null, '禁用幻灯片', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('159', 'Admin', 'admin_url', 'admin/slide/cancelban', null, '启用幻灯片', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('160', 'Admin', 'admin_url', 'admin/user/ban', null, '禁用管理员', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('161', 'Admin', 'admin_url', 'admin/user/cancelban', null, '启用管理员', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('162', 'Admin', 'admin_url', 'admin/im/index', null, '协助', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('163', 'Admin', 'admin_url', 'admin/department/index', null, '部门管理', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('164', 'Admin', 'admin_url', 'admin/report/index', null, '报修', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('165', 'Admin', 'admin_url', 'admin/buser/index', null, '工程师管理', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('166', 'Admin', 'admin_url', 'admin/count/index', null, '数据统计', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('167', 'Admin', 'admin_url', 'admin/goods/index', null, '商品管理', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('168', 'Admin', 'admin_url', 'admin/paaword/index', null, '注册口令', '1', '');
INSERT INTO `sp_auth_rule` VALUES ('169', 'Admin', 'admin_url', 'admin/password/index', null, '注册口令', '1', '');

-- ----------------------------
-- Table structure for sp_baoxiu_comment
-- ----------------------------
DROP TABLE IF EXISTS `sp_baoxiu_comment`;
CREATE TABLE `sp_baoxiu_comment` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `report_id` int(11) DEFAULT NULL,
  `comment1` int(11) DEFAULT NULL,
  `comment2` int(11) DEFAULT NULL,
  `comment3` int(11) DEFAULT NULL,
  `comment4` int(11) DEFAULT NULL,
  `comment5` int(11) DEFAULT NULL,
  `score` int(11) DEFAULT NULL,
  `time` int(11) DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_baoxiu_comment
-- ----------------------------
INSERT INTO `sp_baoxiu_comment` VALUES ('1', '10', '1', '1', '1', '1', '1', '100', '1451706466');
INSERT INTO `sp_baoxiu_comment` VALUES ('2', '0', '1', '1', '1', '1', '1', '100', '1451706466');
INSERT INTO `sp_baoxiu_comment` VALUES ('3', '0', '1', '1', '1', '1', '0', '80', '1451706503');
INSERT INTO `sp_baoxiu_comment` VALUES ('4', '12', '1', '1', '1', '1', '0', '80', '1451706518');
INSERT INTO `sp_baoxiu_comment` VALUES ('5', '12', '1', '1', '1', '1', '0', '60', '1451706529');
INSERT INTO `sp_baoxiu_comment` VALUES ('6', '0', '0', '0', '0', '0', '0', '0', '1452263442');
INSERT INTO `sp_baoxiu_comment` VALUES ('7', '0', '0', '0', '0', '0', '0', '0', '1452263716');
INSERT INTO `sp_baoxiu_comment` VALUES ('8', '0', '0', '1', '0', '0', '0', '20', '1452263999');
INSERT INTO `sp_baoxiu_comment` VALUES ('9', '65', '1', '1', '1', '1', '0', '80', '1452264137');
INSERT INTO `sp_baoxiu_comment` VALUES ('10', '63', '1', '0', '1', '0', '1', '60', '1452265453');
INSERT INTO `sp_baoxiu_comment` VALUES ('11', '73', '1', '0', '1', '0', '0', '40', '1452268496');
INSERT INTO `sp_baoxiu_comment` VALUES ('12', '75', '1', '0', '0', '0', '1', '40', '1452268900');
INSERT INTO `sp_baoxiu_comment` VALUES ('13', '64', '1', '1', '0', '0', '0', '40', '1452269165');
INSERT INTO `sp_baoxiu_comment` VALUES ('14', '76', '1', '0', '1', '1', '0', '60', '1452272186');
INSERT INTO `sp_baoxiu_comment` VALUES ('15', '77', '0', '1', '0', '0', '0', '20', '1452272761');
INSERT INTO `sp_baoxiu_comment` VALUES ('16', '78', '0', '0', '1', '0', '0', '20', '1452273139');
INSERT INTO `sp_baoxiu_comment` VALUES ('17', '25', '1', '0', '1', '0', '0', '40', '1452351101');
INSERT INTO `sp_baoxiu_comment` VALUES ('18', '30', '1', '0', '0', '0', '0', '20', '1452388936');
INSERT INTO `sp_baoxiu_comment` VALUES ('19', '107', '1', '0', '0', '0', '1', '40', '1452496701');
INSERT INTO `sp_baoxiu_comment` VALUES ('20', '115', '1', '0', '0', '0', '1', '40', '1452503840');
INSERT INTO `sp_baoxiu_comment` VALUES ('21', '117', '1', '0', '1', '0', '0', '40', '1452504314');
INSERT INTO `sp_baoxiu_comment` VALUES ('22', '119', '1', '0', '0', '0', '0', '20', '1452504490');
INSERT INTO `sp_baoxiu_comment` VALUES ('23', '121', '1', '0', '0', '0', '1', '40', '1452507868');
INSERT INTO `sp_baoxiu_comment` VALUES ('24', '122', '1', '1', '1', '1', '1', '100', '1452516890');
INSERT INTO `sp_baoxiu_comment` VALUES ('25', '124', '1', '0', '0', '0', '0', '20', '1452584326');
INSERT INTO `sp_baoxiu_comment` VALUES ('26', '125', '1', '0', '1', '0', '0', '40', '1452585682');
INSERT INTO `sp_baoxiu_comment` VALUES ('27', '164', '1', '1', '1', '1', '1', '100', '1452677181');
INSERT INTO `sp_baoxiu_comment` VALUES ('28', '203', '1', '0', '0', '0', '0', '20', '1453202054');
INSERT INTO `sp_baoxiu_comment` VALUES ('29', '202', '0', '0', '0', '0', '0', '0', '1453202455');
INSERT INTO `sp_baoxiu_comment` VALUES ('30', '201', '0', '0', '0', '0', '0', '0', '1453202498');
INSERT INTO `sp_baoxiu_comment` VALUES ('31', '200', '0', '0', '0', '0', '0', '0', '1453202656');
INSERT INTO `sp_baoxiu_comment` VALUES ('32', '199', '1', '0', '0', '0', '0', '20', '1453206120');
INSERT INTO `sp_baoxiu_comment` VALUES ('33', '198', '0', '0', '0', '0', '0', '0', '1453206615');

-- ----------------------------
-- Table structure for sp_baoxiu_department
-- ----------------------------
DROP TABLE IF EXISTS `sp_baoxiu_department`;
CREATE TABLE `sp_baoxiu_department` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `department` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_baoxiu_department
-- ----------------------------
INSERT INTO `sp_baoxiu_department` VALUES ('1', '新闻部');
INSERT INTO `sp_baoxiu_department` VALUES ('3', '人事部');
INSERT INTO `sp_baoxiu_department` VALUES ('4', '人力资源');
INSERT INTO `sp_baoxiu_department` VALUES ('5', '财务部');

-- ----------------------------
-- Table structure for sp_baoxiu_device
-- ----------------------------
DROP TABLE IF EXISTS `sp_baoxiu_device`;
CREATE TABLE `sp_baoxiu_device` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `device_name` varchar(255) DEFAULT NULL,
  `device_price` varchar(64) DEFAULT NULL,
  `device_model` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_baoxiu_device
-- ----------------------------
INSERT INTO `sp_baoxiu_device` VALUES ('1', '台式机', null, null);
INSERT INTO `sp_baoxiu_device` VALUES ('2', '笔记本', null, null);
INSERT INTO `sp_baoxiu_device` VALUES ('3', '显示器', null, null);
INSERT INTO `sp_baoxiu_device` VALUES ('4', '外设（投影仪/打印机/复印机）', null, null);
INSERT INTO `sp_baoxiu_device` VALUES ('5', '网络设备', null, null);

-- ----------------------------
-- Table structure for sp_baoxiu_duty_department
-- ----------------------------
DROP TABLE IF EXISTS `sp_baoxiu_duty_department`;
CREATE TABLE `sp_baoxiu_duty_department` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `uid` bigint(20) DEFAULT NULL,
  `department` int(11) DEFAULT NULL,
  `time` int(10) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_baoxiu_duty_department
-- ----------------------------
INSERT INTO `sp_baoxiu_duty_department` VALUES ('20', '13', '1', '1453640815');
INSERT INTO `sp_baoxiu_duty_department` VALUES ('21', '11', '3', '1453737520');
INSERT INTO `sp_baoxiu_duty_department` VALUES ('24', '27', '5', '1453950229');

-- ----------------------------
-- Table structure for sp_baoxiu_im_record
-- ----------------------------
DROP TABLE IF EXISTS `sp_baoxiu_im_record`;
CREATE TABLE `sp_baoxiu_im_record` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uid` bigint(20) DEFAULT '0' COMMENT '用户的uid',
  `type` int(4) DEFAULT '0' COMMENT '消息的类型 0 文本 1 图片 2 文件  3语音',
  `content` varchar(255) DEFAULT '' COMMENT '内容，如果是文本消息则为文本内容，否则为指向文本或者文件的连接',
  `datetime` int(14) DEFAULT '0' COMMENT '上传的时间，为时间戳',
  `suffix` varchar(255) DEFAULT '' COMMENT '如果是文件，则保存文件的后缀名',
  `from_voip` varchar(255) DEFAULT '' COMMENT '发送者的voip',
  `to_voip` varchar(255) DEFAULT '' COMMENT '发送对象的voip',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=83 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_baoxiu_im_record
-- ----------------------------
INSERT INTO `sp_baoxiu_im_record` VALUES ('3', '12', '0', 'ffsvf', '1453430130', '', '1234', '4321');
INSERT INTO `sp_baoxiu_im_record` VALUES ('4', '12', '1', 'data/upload/images/56a1964eb7e46.jpg', '1453430350', '', '1234', '4321');
INSERT INTO `sp_baoxiu_im_record` VALUES ('5', '13', '0', '呵呵', '1453462909', '', '8008937200000005', '');
INSERT INTO `sp_baoxiu_im_record` VALUES ('6', '1', '0', '12213', '0', '', '8008937200000006', '8008937200000002');
INSERT INTO `sp_baoxiu_im_record` VALUES ('7', '1', '0', '我在测试', '0', '', '8008937200000006', '8008937200000002');
INSERT INTO `sp_baoxiu_im_record` VALUES ('8', '1', '0', '\n你搞的怎么样了', '0', '', '8008937200000006', '8008937200000002');
INSERT INTO `sp_baoxiu_im_record` VALUES ('9', '1', '0', '\n\n历史消息呢', '0', '', '8008937200000006', '8008937200000002');
INSERT INTO `sp_baoxiu_im_record` VALUES ('10', '1', '0', '\n路径设置是不是不对', '0', '', '8008937200000006', '8008937200000002');
INSERT INTO `sp_baoxiu_im_record` VALUES ('12', '1', '0', '我看你发的表情可以正常显示啊', '0', '', '8008937200000006', '8008937200000002');
INSERT INTO `sp_baoxiu_im_record` VALUES ('13', '1', '0', '13131', '0', '', '8008937200000006', '1234561');
INSERT INTO `sp_baoxiu_im_record` VALUES ('14', '16', '0', '在不大神', '1453467399', '', '8008937200000003', '8008937200000014');
INSERT INTO `sp_baoxiu_im_record` VALUES ('15', '16', '1', 'data/upload/images/56a2270f22a84.jpg', '1453467407', '', '8008937200000003', '8008937200000014');
INSERT INTO `sp_baoxiu_im_record` VALUES ('16', '16', '0', '在不', '1453468294', '', '8008937200000003', '8008937200000014');
INSERT INTO `sp_baoxiu_im_record` VALUES ('17', '16', '0', '在不', '1453468328', '', '8008937200000003', '8008937200000014');
INSERT INTO `sp_baoxiu_im_record` VALUES ('18', '16', '0', '苍井空找你有事', '1453468339', '', '8008937200000003', '8008937200000014');
INSERT INTO `sp_baoxiu_im_record` VALUES ('19', '16', '0', '我在测试', '1453468390', '', '8008937200000003', '8008937200000014');
INSERT INTO `sp_baoxiu_im_record` VALUES ('20', '9', '0', '呵呵', '1453475433', '', '8008937200000002', '8008937200000014');
INSERT INTO `sp_baoxiu_im_record` VALUES ('21', '9', '0', '在不', '1453475571', '', '8008937200000002', '8008937200000014');
INSERT INTO `sp_baoxiu_im_record` VALUES ('22', '9', '1', 'data/upload/images/56a247092d926.jpg', '1453475593', '', '8008937200000002', '8008937200000014');
INSERT INTO `sp_baoxiu_im_record` VALUES ('23', '9', '0', '', '1453475684', '', '8008937200000002', '8008937200000006');
INSERT INTO `sp_baoxiu_im_record` VALUES ('24', '9', '0', '干嘛呢', '1453540452', '', '8008937200000002', '8008937200000006');
INSERT INTO `sp_baoxiu_im_record` VALUES ('61', '21', '0', '12212312', '0', '', null, '8008937200000003');
INSERT INTO `sp_baoxiu_im_record` VALUES ('62', '21', '0', '\n谁', '0', '', null, '8008937200000003');
INSERT INTO `sp_baoxiu_im_record` VALUES ('63', '21', '0', '12312312', '0', '', null, '8008937200000002');
INSERT INTO `sp_baoxiu_im_record` VALUES ('64', '0', '0', '', '0', '', '8008937200000003', '8008937200000014');
INSERT INTO `sp_baoxiu_im_record` VALUES ('65', '21', '0', '1312', '1453773536', '', '8008937200000002', '8008937200000014');
INSERT INTO `sp_baoxiu_im_record` VALUES ('66', '21', '0', '131', '1453773551', '', '8008937200000014', '8008937200000003');
INSERT INTO `sp_baoxiu_im_record` VALUES ('67', '21', '0', '1231231', '1453811057', '', '8008937200000014', '8008937200000003');
INSERT INTO `sp_baoxiu_im_record` VALUES ('68', '21', '0', '✖️✔️❓↕️', '1453811097', '', '8008937200000014', '8008937200000003');
INSERT INTO `sp_baoxiu_im_record` VALUES ('69', '21', '0', '2132', '1453814921', '', '8008937200000014', '8008937200000003');
INSERT INTO `sp_baoxiu_im_record` VALUES ('70', '9', '0', '1321', '1453816182', '', '8008937200000014', '8008937200000002');
INSERT INTO `sp_baoxiu_im_record` VALUES ('81', '0', '1', '1453882510.jpg', '0', '', '8008937200000014', null);
INSERT INTO `sp_baoxiu_im_record` VALUES ('82', '9', '0', '收到没有', '1453883339', '', '8008937200000014', '8008937200000002');

-- ----------------------------
-- Table structure for sp_baoxiu_registe_code
-- ----------------------------
DROP TABLE IF EXISTS `sp_baoxiu_registe_code`;
CREATE TABLE `sp_baoxiu_registe_code` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_baoxiu_registe_code
-- ----------------------------
INSERT INTO `sp_baoxiu_registe_code` VALUES ('1', '12344');

-- ----------------------------
-- Table structure for sp_baoxiu_replace_devices
-- ----------------------------
DROP TABLE IF EXISTS `sp_baoxiu_replace_devices`;
CREATE TABLE `sp_baoxiu_replace_devices` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `report_id` int(11) DEFAULT '0',
  `specific_device_id` int(11) DEFAULT '0',
  `time` int(11) DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_baoxiu_replace_devices
-- ----------------------------
INSERT INTO `sp_baoxiu_replace_devices` VALUES ('1', '9', '1', '1450877543');
INSERT INTO `sp_baoxiu_replace_devices` VALUES ('2', '3', '3', '1450877543');
INSERT INTO `sp_baoxiu_replace_devices` VALUES ('3', '5', '3', '1450877543');
INSERT INTO `sp_baoxiu_replace_devices` VALUES ('4', '119', '4', '1450877543');
INSERT INTO `sp_baoxiu_replace_devices` VALUES ('5', '125', '4', '1450877543');
INSERT INTO `sp_baoxiu_replace_devices` VALUES ('6', '163', '5', '1450877543');
INSERT INTO `sp_baoxiu_replace_devices` VALUES ('7', '164', '5', '1453380215');

-- ----------------------------
-- Table structure for sp_baoxiu_report
-- ----------------------------
DROP TABLE IF EXISTS `sp_baoxiu_report`;
CREATE TABLE `sp_baoxiu_report` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uid` int(11) DEFAULT NULL COMMENT '保修者的uid',
  `username` varchar(255) DEFAULT NULL,
  `department_id` int(11) DEFAULT NULL,
  `engineer_uid` int(11) DEFAULT NULL,
  `desc` varchar(255) DEFAULT NULL COMMENT '故障的描述',
  `device_id` int(11) DEFAULT NULL COMMENT '设备的id',
  `imgs` varchar(255) DEFAULT '',
  `video` varchar(255) DEFAULT NULL,
  `time` int(13) DEFAULT NULL COMMENT '保修的时间',
  `repair_status` int(4) DEFAULT '0',
  `comment_status` int(4) DEFAULT '0',
  `repair_method` int(4) DEFAULT '0',
  `engineer_over` int(4) DEFAULT '0' COMMENT '工程师是否确认 0：否 1：是',
  `arrive_time` int(11) DEFAULT '0' COMMENT '工程师接单后承诺到达的时间',
  `receive_time` int(11) DEFAULT '0',
  `score` int(4) DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=205 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_baoxiu_report
-- ----------------------------
INSERT INTO `sp_baoxiu_report` VALUES ('1', '7', 'demo', '1', '9', 'revf', '1', '人数vsr', null, '1451701805', '1', null, null, '1', '10', '1452363795', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('2', '12', null, '1', '9', 'revf', '2', null, null, '1451701808', null, null, null, '1', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('3', '7', null, '1', null, 'revf', '3', 'data/upload/images/5687406d9a835.jpg,data/upload/images/5687407622263.jpg,data/upload/images/5687409c33019.jpg,data/upload/images/5687409fe2e8d.jpg,data/upload/images/568740a0f1214.jpg,data/upload/images/568740a1b6043.jpg,data/upload/images/568cb7756b07e.', null, '1451701809', null, null, null, '1', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('4', '12', null, '1', null, 'revf', '4', '', null, '1451701810', null, null, null, null, '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('5', '12', null, '2', null, 'revf', '5', '', null, '1451701811', null, null, null, '1', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('6', '12', null, '2', null, 'revf', '1', '', null, '1451701855', null, null, null, null, '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('7', '12', null, '2', null, 'revf', '1', '', null, '1451701856', null, null, null, null, '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('8', '12', null, '2', null, 'revf', '4', '', null, '1451701925', null, null, null, null, '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('9', '12', null, '2', '9', 'revf', '5', '', null, '1451701927', null, null, null, null, '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('10', '12', null, '2', '9', 'revf', '2', '', null, '1451701928', null, null, null, null, '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('11', '12', null, '2', '9', 'revf', '1', 'data/upload/images/568741e3c1415.jpg', 'data/upload/videos/569f64a915c74.mp4', '1451701929', null, null, null, null, '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('12', '12', null, '2', '9', 'revf', '2', 'data/upload/images/569246ad55119.jpg', 'data/upload/videos/569f64a915c74.mp4', '1451706391', null, null, null, null, '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('13', '12', null, '2', '9', 'revf', '3', '', null, '1451800783', null, null, null, '1', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('14', '12', '', '1', '9', 'revf', '12', '', null, '1452062145', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('15', '12', '', '1', '9', 'revf', '12', '', null, '1452071968', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('16', '12', '23', '2', '9', 'revf', '12', '', null, '1452072018', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('17', '12', '23', '1', '9', 'revf', '12', '', null, '1452075936', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('18', '11', 'pudge01', '2', '9', '内存条坏了', '1', 'data/upload/images/5689e92db661b.jpg,data/upload/images/5689e92db661b.jpg,data/upload/images/5689e92db661b.jpg', null, '1452075936', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('19', '11', 'pudge01', '2', '9', '笔记本屏幕坏了', '2', 'data/upload/images/5689e92db661b.jpg,data/upload/images/5689e92db661b.jpg,data/upload/images/5689e92db661b.jpg', null, '1452075936', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('20', '11', 'pudge01', '2', '9', '显示器有花点', '3', '', null, '1452075937', '1', '0', '0', '0', '10', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('21', '11', 'pudge01', '2', '9', '电源适配器坏了', '1', 'data/upload/images/5689e92db661b.jpg,data/upload/images/5689e92db661b.jpg,data/upload/images/5689e92db661b.jpg', null, '1452075950', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('22', '9', 'demo', '1', null, '呵呵', '2', '', null, '1452347845', '1', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('23', '9', 'demo', '1', null, '呵呵', '2', '', null, '1452348210', '2', '0', '0', '1', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('24', '9', 'demo', '1', null, '呵呵', '2', '', null, '1452348515', '1', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('25', '9', 'demo', '1', null, '呵呵', '2', '', null, '1452348535', '2', '1', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('26', '9', 'demo', '1', null, '呵呵', '3', '', null, '1452348668', '1', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('27', '9', 'demo', '1', '13', '呵呵', '2', '', null, '1452349000', '2', '0', '0', '1', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('28', '9', 'demo', '1', '13', '呵呵', '2', '', null, '1452349080', '2', '0', '0', '1', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('29', '9', 'demo', '1', '13', '测试', '3', '', null, '1452349158', '1', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('30', '9', 'demo', '1', '13', '测试', '3', '', null, '1452349737', '2', '1', '0', '1', '0', '0', '20');
INSERT INTO `sp_baoxiu_report` VALUES ('31', '9', 'demo', '1', '13', '有花点', '3', '', null, '1452354395', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('32', '9', 'demo', '1', '13', '有花点', '3', '', null, '1452354812', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('33', '9', 'demo', '1', '13', '有花点', '3', '', null, '1452354961', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('34', '9', 'demo', '1', null, '有花点', '3', '', null, '1452359760', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('35', '9', 'demo', '1', null, '风扇响声很大', '1', '', null, '1452359873', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('36', '9', 'demo', '1', null, '坏了', '1', '', null, '1452360017', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('37', '9', 'demo', '1', null, '太热了', '1', '', null, '1452360098', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('38', '9', 'demo', '1', null, '太热了', '1', 'data/upload/images/569141aed52cb.jpg', null, '1452360110', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('39', '9', 'demo', '1', null, '风扇太响了', '1', 'data/upload/images/569141d620e78.jpg,data/upload/images/569141d644cca.jpg', null, '1452360149', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('40', '9', 'demo', '1', null, '硬盘坏了', '4', 'data/upload/images/56914241dd53a.jpg', null, '1452360257', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('41', '9', 'demo', '1', null, '硬盘烧了', '4', 'data/upload/images/569142a48cfe5.jpg,data/upload/images/569142a4b5e4c.jpg,data/upload/images/569142a4d8cfe.jpg', 'data/upload/videos/5691432866bdd.mp4', '1452360356', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('42', '9', 'demo', '1', null, '屏幕坏了', '2', '', 'data/upload/videos/569143c1f33ef.mp4', '1452360641', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('43', '9', 'demo', '1', null, '有问题', '3', '', null, '1452360907', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('44', '9', 'demo', '1', null, '屏幕破了点皮', '2', '', null, '1452361097', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('45', '9', 'demo', '1', null, '硬盘坏了', '4', '', null, '1452361251', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('46', '9', 'demo', '1', null, '硬盘坏了', '4', '', null, '1452361289', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('47', '9', 'demo', '1', null, '硬盘坏了', '4', '', null, '1452361303', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('48', '9', 'demo', '1', null, '笔记本键盘坏了', '2', '', null, '1452426569', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('49', '9', 'demo', '1', null, '笔记本键盘坏了', '2', '', null, '1452426595', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('50', '9', 'demo', '1', null, '笔记本键盘坏了', '2', '', null, '1452426636', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('51', '9', 'demo', '1', null, '键盘坏了', '2', '', null, '1452426726', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('52', '9', 'demo', '1', null, '键盘坏了', '2', 'data/upload/images/569245fe96da4.jpg', null, '1452426750', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('53', '9', 'demo', '1', null, '键盘坏了', '2', 'data/upload/images/5692461deb2e6.jpg', null, '1452426781', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('54', '9', 'demo', '1', null, '键盘坏了', '2', '', 'data/upload/videos/5692467277859.mp4', '1452426837', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('55', '9', 'demo', '1', null, '有花点', '3', 'data/upload/images/5692477d3735b.jpg,data/upload/images/5692477d96f3d.jpg', null, '1452427132', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('56', '9', 'demo', '1', null, '硬盘坏了', '4', 'data/upload/images/569248e3b4c29.jpg,data/upload/images/569248e3e284e.jpg', null, '1452427489', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('57', '9', 'demo', '1', null, '路由器坏了', '5', 'data/upload/images/56924918136b4.jpg', null, '1452427542', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('58', '9', 'demo', '1', null, '有问题', '3', 'data/upload/images/56924a977db38.jpg,data/upload/images/56924a987798c.jpg', null, '1452427926', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('59', '9', 'demo', '1', null, 'U盘坏了', '4', '', null, '1452428021', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('60', '9', 'demo', '1', null, 'U盘坏了', '4', 'data/upload/images/56924b0e33d85.jpg', 'data/upload/videos/56924b2343f83.mp4', '1452428045', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('61', '9', 'demo', '1', null, 'U盘坏了', '4', 'data/upload/images/56924b3c763f8.jpg,data/upload/images/56924b3c9b6b5.jpg', 'data/upload/videos/56924b5814687.mp4', '1452428092', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('62', '9', 'demo', '1', null, 'U盘坏了', '4', 'data/upload/images/569258e441bea.jpg,data/upload/images/569258e4c7232.jpg', null, '1452431576', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('63', '14', '小吴吴胜利者', '1', null, '蓝屏', '2', 'data/upload/images/56927a6b8306d.jpg,data/upload/images/56927a6bb4ce3.jpg', null, '1452440171', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('64', '9', 'demo', '1', null, '有花点', '3', 'data/upload/images/5692d919584a0.jpg,data/upload/images/5692d919988f0.jpg,data/upload/images/5692d919cc6c0.jpg,data/upload/images/5692d91a14295.jpg', null, '1452464408', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('65', '9', 'demo', '1', null, '交换机坏了', '5', 'data/upload/images/5692da1093bf6.jpg,data/upload/images/5692da10d9e27.jpg', null, '1452464656', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('66', '9', 'demo', '1', null, '坏了', '2', 'data/upload/images/56931b3b79dac.jpg', null, '1452481338', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('67', '9', 'demo', '1', null, '坏了', '2', 'data/upload/images/56931b4aad7ef.jpg,data/upload/images/56931b4ad7587.jpg', 'data/upload/videos/56931b4c3c6f8.mp4', '1452481354', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('68', '9', 'demo', '1', null, '坏了', '3', 'data/upload/images/56931bafb7c77.jpg', null, '1452481455', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('69', '9', 'demo', '1', null, '坏了', '3', 'data/upload/images/56931bb91e2f3.jpg', null, '1452481464', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('70', '9', 'demo', '1', null, '坏了', '3', 'data/upload/images/56931bc4aeed7.jpg', 'data/upload/videos/56931bc536767.mp4', '1452481476', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('71', '9', 'demo', '1', null, '风扇太响了', '2', 'data/upload/images/56931cf965326.jpg,data/upload/images/56931cf989ab6.jpg', null, '1452481785', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('72', '9', 'demo', '1', null, '坏了', '3', 'data/upload/images/56931e254cade.jpg,data/upload/images/56931e2572f58.jpg', null, '1452482084', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('73', '9', 'demo', '1', null, '坏了', '3', 'data/upload/images/56931e5e14a06.jpg,data/upload/images/56931e5e37125.jpg', null, '1452482141', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('74', '9', 'demo', '1', null, '键盘坏了', '2', 'data/upload/images/56931f437a0cc.jpg,data/upload/images/56931f43a6aeb.jpg', null, '1452482370', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('75', '9', 'demo', '1', null, '坏了', '3', 'data/upload/images/5693215f6faf4.jpg', null, '1452482911', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('76', '9', 'demo', '1', null, '坏了', '3', 'data/upload/images/569322289d8c6.jpg', null, '1452483112', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('77', '9', 'demo', '1', null, '坏了', '3', 'data/upload/images/5693248a278bd.jpg,data/upload/images/5693248a7424b.jpg', null, '1452483720', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('78', '9', 'demo', '1', null, '坏了', '3', 'data/upload/images/5693249f1a15e.jpg,data/upload/images/5693249f3ecef.jpg', null, '1452483742', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('79', '9', 'demo', '1', null, '有花点', '3', 'data/upload/images/569326a6cf671.jpg,data/upload/images/569326a70575a.jpg', null, '1452484262', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('80', '9', 'demo', '1', null, '有花点', '3', 'data/upload/images/569326debd1eb.jpg,data/upload/images/569326dee2bee.jpg', null, '1452484318', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('81', '9', 'demo', '1', null, '坏了', '2', 'data/upload/images/569327a471f37.jpg', null, '1452484516', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('82', '9', 'demo', '1', null, '坏了', '2', 'data/upload/images/56932af15e3ad.jpg', null, '1452485361', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('83', '9', 'demo', '1', null, '坏了', '2', 'data/upload/images/56932e2faf2e7.jpg,data/upload/images/56932e2feaef5.jpg', null, '1452486191', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('84', '9', 'demo', '1', null, '坏了', '3', 'data/upload/images/56932fbbac350.jpg,data/upload/images/56932fbbe28bd.jpg', null, '1452486587', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('85', '9', 'demo', '1', null, '测试', '3', 'data/upload/images/569331f6b74b5.jpg,data/upload/images/569331f7281e9.jpg', null, '1452487158', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('86', '9', 'demo', '1', null, '测试', '2', 'data/upload/images/569332fabee81.jpg,data/upload/images/569332fadd2f4.jpg', null, '1452487418', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('87', '9', 'demo', '1', null, '测试', '2', 'data/upload/images/5693340b2e07c.jpg,data/upload/images/5693340b529c0.jpg', null, '1452487690', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('88', '9', 'demo', '1', null, '测试', '2', 'data/upload/images/569334ba1aaaa.jpg,data/upload/images/569334ba42241.jpg', null, '1452487865', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('89', '9', 'demo', '1', null, '坏了', '2', 'data/upload/images/569335aa3bd43.jpg,data/upload/images/569335aa5d47f.jpg,data/upload/images/569335aa7d437.jpg', null, '1452488105', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('90', '9', 'demo', '1', null, '坏了', '3', 'data/upload/images/56933635ed213.jpg,data/upload/images/5693363619fab.jpg', null, '1452488245', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('91', '9', 'demo', '1', null, '呵呵', '3', 'data/upload/images/569339718d28b.jpg,data/upload/images/56933971ba5df.jpg', null, '1452489073', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('92', '9', 'demo', '1', null, '呵呵', '3', 'data/upload/images/56933b54edc9a.jpg', 'data/upload/videos/56933b55a20cc.mp4', '1452489556', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('93', '9', 'demo', '1', null, '坏了', '3', '', null, '1452489583', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('94', '9', 'demo', '1', null, '坏了', '2', 'data/upload/images/56933d1ca2bd9.jpg,data/upload/images/56933d1cc659e.jpg,data/upload/images/56933d1ceca27.jpg', 'data/upload/videos/56933d1dd241e.mp4', '1452490012', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('95', '9', 'demo', '1', null, '呵呵', '1', '', null, '1452492505', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('96', '9', 'demo', '1', null, '坏了', '4', '', null, '1452492540', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('97', '9', 'demo', '1', null, '呵呵', '2', '', null, '1452492713', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('98', '9', 'demo', '1', null, '坏了', '3', '', null, '1452492751', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('99', '9', 'demo', '1', null, '呵呵', '3', 'data/upload/images/569347dfd9373.jpg', null, '1452492767', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('100', '9', 'demo', '1', null, '坏了', '1', '', null, '1452492975', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('101', '9', 'demo', '1', null, '坏了', '3', 'data/upload/images/569348bc3f7ac.jpg', null, '1452492987', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('102', '9', 'demo', '1', null, '坏了', '2', '', null, '1452492994', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('103', '9', 'demo', '1', null, '坏了', '2', 'data/upload/images/569348dfad489.jpg,data/upload/images/569348dfd6bbc.jpg', null, '1452493023', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('104', '9', 'demo', '1', null, '呵呵', '2', '', null, '1452493797', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('105', '9', 'demo', '1', null, '有星星', '3', 'data/upload/images/56934c010e644.jpg', null, '1452493824', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('106', '9', 'demo', '1', null, '风扇声音有点大', '2', 'data/upload/images/569353fe62bdc.jpg', null, '1452495869', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('107', '9', 'demo', '1', '13', '坏了', '2', 'data/upload/images/569356532ee20.jpg', 'data/upload/videos/56935654cf2c3.mp4', '1452496466', '2', '1', '0', '0', '0', '0', '40');
INSERT INTO `sp_baoxiu_report` VALUES ('108', '14', '小吴吴胜利者', '1', null, '花瓶', '3', 'data/upload/images/56935b4866c61.jpg,data/upload/images/56935b4889ec6.jpg,data/upload/images/56935b48b52f7.jpg,data/upload/images/56935b48e4c0d.jpg', null, '1452497736', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('109', '9', 'demo', '1', null, '风扇坏了', '1', '', null, '1452497979', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('110', '9', 'demo', '1', null, '风扇不转', '1', 'data/upload/images/56935d1511f6c.jpg', null, '1452498196', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('111', '9', 'demo', '1', null, '风扇不转', '1', 'data/upload/images/56935d1964fe9.jpg', null, '1452498200', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('112', '14', '小吴吴胜利者', '1', null, '话题材股', '2', 'data/upload/images/56936448861e5.jpg,data/upload/images/56936448b1602.jpg', null, '1452500034', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('113', '9', 'demo', '1', null, '风扇太响了', '1', 'data/upload/images/569365ee596f1.jpg', 'data/upload/videos/5693662b159e5.mp4', '1452500461', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('114', '9', 'demo', '1', null, '有条线', '3', 'data/upload/images/569369b6eabc9.jpg', null, '1452501422', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('115', '9', 'demo', '1', null, '坏了', '2', '', null, '1452503663', '2', '1', '1', '0', '10', '1452503673', '40');
INSERT INTO `sp_baoxiu_report` VALUES ('116', '9', 'demo', '1', null, '坏了', '3', '', null, '1452504224', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('117', '9', 'demo', '1', '2147483647', '硬盘坏了', '4', '', null, '1452504257', '2', '1', '0', '0', '10', '1452504263', '40');
INSERT INTO `sp_baoxiu_report` VALUES ('118', '9', 'demo', '1', null, '屏幕坏了', '2', '', null, '1452504418', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('119', '9', 'demo', '1', '13', '胡扯', '3', '', null, '1452504452', '2', '1', '1', '1', '30', '1452504461', '20');
INSERT INTO `sp_baoxiu_report` VALUES ('120', '9', 'demo', '1', null, '测试', '2', '', null, '1452507691', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('121', '9', 'demo', '1', '13', '呵呵', '2', '', null, '1452507730', '2', '1', '0', '1', '10', '1452507748', '40');
INSERT INTO `sp_baoxiu_report` VALUES ('122', '9', 'demo', '1', '13', '感觉健康', '2', 'data/upload/images/5693a5ba334ed.jpg', null, '1452516793', '2', '1', '0', '1', '30', '1452516805', '100');
INSERT INTO `sp_baoxiu_report` VALUES ('123', '9', 'demo', '1', null, '123456', '3', '', null, '1452584208', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('124', '9', 'demo', '1', '13', '有响声', '2', '', null, '1452584277', '2', '1', '0', '0', '10', '1452584282', '20');
INSERT INTO `sp_baoxiu_report` VALUES ('125', '9', 'demo', '1', '13', '呵呵', '3', '', null, '1452584973', '2', '1', '1', '1', '10', '1452585629', '40');
INSERT INTO `sp_baoxiu_report` VALUES ('126', '9', 'demo', '1', null, 'jjkkkk', '3', '', null, '1452592483', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('127', '9', 'demo', '1', null, 'jjkkkk', '3', '', null, '1452592494', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('128', '9', 'demo', '1', null, 'ghhu', '3', '', null, '1452592583', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('129', '9', 'demo', '1', null, 'ghhu', '3', '', null, '1452592625', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('130', '9', 'demo', '1', null, 'ghhu', '3', '', null, '1452592636', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('131', '9', 'demo', '1', null, 'ghhu', '3', '', null, '1452592763', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('132', '9', 'demo', '1', null, 'ghhu', '3', '', null, '1452592804', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('133', '9', 'demo', '1', null, 'ghhu', '3', '', null, '1452592805', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('134', '9', 'demo', '1', null, 'ghhu', '3', '', null, '1452592807', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('135', '9', 'demo', '1', null, 'ghhu', '3', '', null, '1452592808', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('136', '9', 'demo', '1', null, 'ghhu', '3', '', null, '1452592809', '2', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('137', '9', 'demo', '1', null, 'ghhu', '3', '', null, '1452592810', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('138', '9', 'demo', '1', null, 'ghhu', '3', '', null, '1452592810', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('139', '9', 'demo', '1', null, '呵呵', '3', '', null, '1452592837', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('140', '9', 'demo', '1', null, 'fff', '1', '', null, '1452592936', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('141', '9', 'demo', '1', null, 'fff', '1', '', null, '1452593287', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('142', '9', 'demo', '1', null, 'fff', '1', '', null, '1452593562', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('143', '9', 'demo', '1', null, 'fff', '1', '', null, '1452593564', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('144', '9', 'demo', '1', null, 'fff', '1', '', null, '1452593565', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('145', '9', 'demo', '1', null, 'fff', '1', '', null, '1452593608', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('146', '9', 'demo', '1', null, 'fff', '1', '', null, '1452593683', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('147', '9', 'demo', '1', null, 'fff', '1', '', null, '1452593923', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('148', '9', 'demo', '1', null, 'fff', '1', '', null, '1452593953', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('149', '9', 'demo', '1', null, 'fff', '1', '', null, '1452594153', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('150', '9', 'demo', '1', null, 'fff', '1', '', null, '1452594191', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('151', '9', 'demo', '1', null, 'fff', '1', '', null, '1452594227', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('152', '9', 'demo', '1', null, 'fff', '1', '', null, '1452594249', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('153', '9', 'demo', '1', null, 'fff', '1', '', null, '1452594329', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('154', '9', 'demo', '1', null, 'fff', '1', '', null, '1452594549', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('155', '9', 'demo', '1', null, 'fff', '1', '', null, '1452594721', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('156', '9', 'demo', '1', null, 'fff', '1', '', null, '1452595214', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('157', '9', 'demo', '1', null, 'fff', '1', '', null, '1452595726', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('158', '9', 'demo', '1', null, 'fff', '1', '', null, '1452595749', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('159', '9', 'demo', '1', '13', 'fff', '1', '', null, '1452595964', '1', '0', '0', '0', '30', '1452733424', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('160', '9', 'demo', '1', null, 'fff', '1', '', null, '1452595966', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('161', '9', 'demo', '1', '13', '坏了', '2', '', null, '1452595979', '1', '0', '0', '0', '30', '1452733437', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('162', '9', 'demo', '1', null, '坏了', '3', 'data/upload/images/5694db2790a37.jpg,data/upload/images/5694db27ca323.jpg', null, '1452596007', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('163', '9', 'demo', '1', '13', '坏了', '5', 'data/upload/images/5694db710412c.jpg,data/upload/images/5694db713787a.jpg', 'data/upload/videos/5694db71c3769.mp4', '1452596080', '2', '0', '1', '1', '60', '1452596146', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('164', '9', 'demo', '1', '13', 'Fhjjvcd', '2', 'data/upload/images/569617a8054e0.jpg', 'data/upload/videos/569617aa0506d.mp4', '1452677031', '2', '1', '1', '1', '30', '1452677120', '100');
INSERT INTO `sp_baoxiu_report` VALUES ('165', '9', 'demo', '1', null, 'sdfdsfdsfdsf', '2', '', null, '1453110182', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('166', '9', 'demo', '1', null, 'sdfdsfdsf', '3', '', null, '1453113533', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('167', '9', 'demo', '1', null, 'dsfdsf', '1', '', null, '1453113585', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('168', '9', 'demo', '1', null, 'asdasdasd', '1', '', null, '1453113656', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('169', '9', 'demo', '1', null, 'dsfsf', '1', '', null, '1453113957', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('170', '9', 'demo', '1', null, 'dasdasd', '1', '', null, '1453114000', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('171', '9', 'demo', '1', null, 'retert', '1', '', null, '1453114764', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('172', '9', 'demo', '1', null, 'asfsdfdsfdsf', '1', '', null, '1453114836', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('173', '9', 'demo', '1', null, 'dfgdfgdf', '1', '', null, '1453115053', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('174', '9', 'demo', '1', null, 'dfger', '1', '', null, '1453115126', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('175', '9', 'demo', '1', null, 'dxvsdf', '1', '', null, '1453115167', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('176', '9', 'demo', '1', null, 'dfgdfgdfgd', '1', '', null, '1453115634', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('177', '9', 'demo', '1', null, '122', '5', '', null, '1453115961', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('178', '9', 'demo', '1', null, 'sfdsfdsfdsf', '1', '', null, '1453117187', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('179', '9', 'demo', '1', null, 'awdasf', '1', '', null, '1453117251', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('180', '9', 'demo', '1', null, 'dfgdfgdfg', '1', '', null, '1453117422', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('181', '9', 'demo', '1', null, 'sfdsfds', '1', '', null, '1453117541', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('182', '9', 'demo', '1', null, 'asdasdas', '1', '', null, '1453117582', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('183', '9', 'demo', '1', null, 'sdfsdfdsf', '1', '', null, '1453118162', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('184', '9', 'demo', '1', null, 'sdfsdfdsf', '1', '', null, '1453118182', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('185', '9', 'demo', '1', null, 'sdfsdf', '1', '', null, '1453118221', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('186', '9', 'demo', '1', null, 'asdasd', '1', '', null, '1453118281', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('187', '9', 'demo', '1', null, 'dfgdfgdfg', '1', '', null, '1453118677', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('188', '9', 'demo', '1', null, 'dfgdfg', '1', '', null, '1453118731', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('189', '9', 'demo', '1', null, 'dsfsdf', '1', '', null, '1453118805', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('190', '9', 'demo', '1', null, 'sdfdsfsdf', '1', '', null, '1453119082', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('191', '9', 'demo', '1', null, 'dasdasd', '1', '', null, '1453119195', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('192', '9', 'demo', '1', null, 'asdasd', '1', 'data/upload/images/569cd7db90d0a.jpg', null, '1453119431', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('193', '9', 'demo', '1', null, 'asdasd', '1', 'data/upload/images/569cda8828cd8.jpg', null, '1453120119', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('194', '9', 'demo', '1', null, 'asfsdf', '1', '', null, '1453120605', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('195', '9', 'demo', '1', null, 'asdasd', '1', '', null, '1453120661', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('196', '9', 'demo', '1', null, 'asdsad', '1', '', null, '1453120735', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('197', '9', 'demo', '1', null, 'asdasd', '5', 'data/upload/images/569cdd2643f95.jpg,data/upload/images/569cdd2985d85.jpg', null, '1453120768', '0', '0', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('198', '9', 'demo', '1', null, 'asdasdasd', '1', 'data/upload/images/569cdd92a1378.jpg', null, '1453120875', '0', '1', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('199', '9', 'demo', '1', null, 'asdasd', '1', '', null, '1453121531', '0', '1', '0', '0', '0', '0', '20');
INSERT INTO `sp_baoxiu_report` VALUES ('200', '9', 'demo', '1', null, 'asdasd', '1', 'data/upload/images/569ce4e560e70.jpg', null, '1453122788', '0', '1', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('201', '9', 'demo', '1', null, 'asdasd', '1', 'data/upload/images/569ce55fe5977.jpg', null, '1453122886', '0', '1', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('202', '9', 'demo', '1', null, 'asdasd', '1', 'data/upload/images/569ce5a0a0c4e.jpg', null, '1453122976', '0', '1', '0', '0', '0', '0', '0');
INSERT INTO `sp_baoxiu_report` VALUES ('203', '9', 'demo', '1', null, 'asdasf', '4', 'data/upload/images/569ce5ff80b1b.jpg', null, '1453123070', '2', '1', '0', '0', '0', '0', '20');
INSERT INTO `sp_baoxiu_report` VALUES ('204', '9', 'demo', '1', null, 'dhdhdh', '1', '', 'data/upload/videos/569e33c88f551.mp4', '1453208514', '0', '0', '0', '0', '0', '0', '0');

-- ----------------------------
-- Table structure for sp_baoxiu_specific_devices
-- ----------------------------
DROP TABLE IF EXISTS `sp_baoxiu_specific_devices`;
CREATE TABLE `sp_baoxiu_specific_devices` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `specific_device` varchar(255) DEFAULT '',
  `device_kind` int(11) DEFAULT '0',
  `code` varchar(255) DEFAULT NULL COMMENT '一维码',
  `price` varchar(255) DEFAULT NULL COMMENT '商品含税单价',
  `net_price` varchar(255) DEFAULT NULL COMMENT '商品净价',
  `tax` varchar(255) DEFAULT NULL COMMENT '税额',
  `tax_rate` varchar(255) DEFAULT NULL COMMENT '税率',
  `unit` varchar(255) DEFAULT NULL COMMENT '单位',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_baoxiu_specific_devices
-- ----------------------------
INSERT INTO `sp_baoxiu_specific_devices` VALUES ('1', '联想笔记本键盘', '2', 'N25005928', '350', '299.15', '50.85', '0.17', '块');
INSERT INTO `sp_baoxiu_specific_devices` VALUES ('2', '联想笔记本鼠标', '2', 'N25005873', '150', '128.21', '21.79', '0.17', '支');
INSERT INTO `sp_baoxiu_specific_devices` VALUES ('3', '笔记本电源适配器', '2', '36000666', '350', '299.15', '50.85', '0.17', '个');
INSERT INTO `sp_baoxiu_specific_devices` VALUES ('4', '台式机主板二级维修', '1', '31020356', '350', '299.15', '50.85', '0.17', '次');
INSERT INTO `sp_baoxiu_specific_devices` VALUES ('5', '笔记本主板二级维修', '2', '31020357', '650', '555.56', '94.44', '0.17', '次');
INSERT INTO `sp_baoxiu_specific_devices` VALUES ('6', '液晶显示器二级维修', '3', '31020358', '500', '427.35', '72.65', '0.17', '次');
INSERT INTO `sp_baoxiu_specific_devices` VALUES ('7', '64G SSD 固态硬盘', '4', 'N16200005', '350', '299.15', '50.85', '0.17', '块');
INSERT INTO `sp_baoxiu_specific_devices` VALUES ('8', '128G SSD固态硬盘', '4', 'N16200006', '550', '470.09', '79.91', '0.17', '块');
INSERT INTO `sp_baoxiu_specific_devices` VALUES ('9', '打印机/复印机/一体机', '4', null, '800', '683.76', '116.24', '0.17', '台');
INSERT INTO `sp_baoxiu_specific_devices` VALUES ('10', '投影仪', '4', null, '800', '683.76', '116.24', '0.17', '台');
INSERT INTO `sp_baoxiu_specific_devices` VALUES ('11', '交换机', '5', null, '800', '683.76', '116.24', '0.17', '台');

-- ----------------------------
-- Table structure for sp_baoxiu_user
-- ----------------------------
DROP TABLE IF EXISTS `sp_baoxiu_user`;
CREATE TABLE `sp_baoxiu_user` (
  `uid` int(10) NOT NULL AUTO_INCREMENT COMMENT '用户的uid',
  `username` varchar(64) NOT NULL,
  `telephone` varchar(64) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `department` varchar(64) DEFAULT NULL,
  `role` int(2) DEFAULT NULL COMMENT '用户的角色',
  `voip` varchar(255) DEFAULT '',
  `voip_token` varchar(255) DEFAULT '',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_baoxiu_user
-- ----------------------------
INSERT INTO `sp_baoxiu_user` VALUES ('7', 'fdsvfsvfd', '13212786578', 'e10adc3949ba59abbe56e057f20f883e', '2', '1', '86517000000177', '7JauLdAb');
INSERT INTO `sp_baoxiu_user` VALUES ('8', 'fdsvf2343svfd', '13212786578', 'e10adc3949ba59abbe56e057f20f883e', '2', '1', '86517000000178', 'MuYf8Mj4');
INSERT INTO `sp_baoxiu_user` VALUES ('9', 'demo', '13212785678', 'e10adc3949ba59abbe56e057f20f883e', '1', '1', '8008937200000002', 'dRvMdA7I');
INSERT INTO `sp_baoxiu_user` VALUES ('10', '测试计算机学院', '13212452361', 'e10adc3949ba59abbe56e057f20f883e', '1', '1', '86517000000180', 'TRsw6MrI');
INSERT INTO `sp_baoxiu_user` VALUES ('11', 'pudge01', '18771009073', 'e10adc3949ba59abbe56e057f20f883e', '3', '1', '86517000000182', 'Dir79fB9');
INSERT INTO `sp_baoxiu_user` VALUES ('12', 'pudge02', '18771009073', 'e10adc3949ba59abbe56e057f20f883e', '1', '1', '86517000000183', 'U4tZnLyh');
INSERT INTO `sp_baoxiu_user` VALUES ('13', 'rockstore', '13212785197', 'e10adc3949ba59abbe56e057f20f883e', '1', '2', '8008937200000005', '7EKAzTA8');
INSERT INTO `sp_baoxiu_user` VALUES ('14', '小吴吴胜利者', '15623881708', 'e807f1fcf82d132f9bb018ca6738a19f', '1', '1', '86517000000185', 'DyHF5i4j');
INSERT INTO `sp_baoxiu_user` VALUES ('16', '123456', '15342783725', 'e10adc3949ba59abbe56e057f20f883e', '1', '1', '8008937200000003', 'ea0nHdPk');
INSERT INTO `sp_baoxiu_user` VALUES ('18', 'admin', '13212789098', 'e10adc3949ba59abbe56e057f20f883e', '1', '2', '8008937200000006', 'jtiSkQ6N');
INSERT INTO `sp_baoxiu_user` VALUES ('19', 'ws', '15623592771', 'e10adc3949ba59abbe56e057f20f883e', '3', '2', '8008937200000012', 'A8MlcNgK');
INSERT INTO `sp_baoxiu_user` VALUES ('20', 'yl', '15972949081', 'e10adc3949ba59abbe56e057f20f883e', '3', '3', '8008937200000013', 'QPuPsDFg');
INSERT INTO `sp_baoxiu_user` VALUES ('21', 'service', '13212567890', 'e10adc3949ba59abbe56e057f20f883e', '4', '4', '8008937200000014', 'ZkvpowjO');
INSERT INTO `sp_baoxiu_user` VALUES ('22', 'aaaa', '15623881708', 'e10adc3949ba59abbe56e057f20f883e', '1', '1', '8008937200000015', 'fxNal2YA');
INSERT INTO `sp_baoxiu_user` VALUES ('23', 'tunnel', '15607192730', 'd3fbfe2e05cdcede2784addd49c5f8a9', '2', '1', '8008937200000016', 'SdgyOcrr');
INSERT INTO `sp_baoxiu_user` VALUES ('24', '1234567', '13256892356', 'fcea920f7412b5da7be0cf42b8c93759', '2', '1', '8008937200000017', 'qByRqqGY');
INSERT INTO `sp_baoxiu_user` VALUES ('27', 'supy', '15972949081', 'e10adc3949ba59abbe56e057f20f883e', null, '2', '', '');

-- ----------------------------
-- Table structure for sp_baoxiu_user_log
-- ----------------------------
DROP TABLE IF EXISTS `sp_baoxiu_user_log`;
CREATE TABLE `sp_baoxiu_user_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `ip` varchar(255) DEFAULT NULL,
  `time` int(10) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_baoxiu_user_log
-- ----------------------------
INSERT INTO `sp_baoxiu_user_log` VALUES ('2', '::1', '1453745953');
INSERT INTO `sp_baoxiu_user_log` VALUES ('3', '::1', '1453745953');

-- ----------------------------
-- Table structure for sp_comments
-- ----------------------------
DROP TABLE IF EXISTS `sp_comments`;
CREATE TABLE `sp_comments` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_table` varchar(100) NOT NULL COMMENT '评论内容所在表，不带表前缀',
  `post_id` int(11) unsigned NOT NULL DEFAULT '0',
  `url` varchar(255) DEFAULT NULL COMMENT '原文地址',
  `uid` int(11) NOT NULL DEFAULT '0' COMMENT '发表评论的用户id',
  `to_uid` int(11) NOT NULL DEFAULT '0' COMMENT '被评论的用户id',
  `full_name` varchar(50) DEFAULT NULL COMMENT '评论者昵称',
  `email` varchar(255) DEFAULT NULL COMMENT '评论者邮箱',
  `createtime` datetime NOT NULL DEFAULT '2000-01-01 00:00:00',
  `content` text NOT NULL COMMENT '评论内容',
  `type` smallint(1) NOT NULL DEFAULT '1' COMMENT '评论类型；1实名评论',
  `parentid` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '被回复的评论id',
  `path` varchar(500) DEFAULT NULL,
  `status` smallint(1) NOT NULL DEFAULT '1' COMMENT '状态，1已审核，0未审核',
  PRIMARY KEY (`id`),
  KEY `comment_post_ID` (`post_id`),
  KEY `comment_approved_date_gmt` (`status`),
  KEY `comment_parent` (`parentid`),
  KEY `table_id_status` (`post_table`,`post_id`,`status`),
  KEY `createtime` (`createtime`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_comments
-- ----------------------------

-- ----------------------------
-- Table structure for sp_common_action_log
-- ----------------------------
DROP TABLE IF EXISTS `sp_common_action_log`;
CREATE TABLE `sp_common_action_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user` bigint(20) DEFAULT '0' COMMENT '用户id',
  `object` varchar(100) DEFAULT NULL COMMENT '访问对象的id,格式：不带前缀的表名+id;如posts1表示xx_posts表里id为1的记录',
  `action` varchar(50) DEFAULT NULL COMMENT '操作名称；格式规定为：应用名+控制器+操作名；也可自己定义格式只要不发生冲突且惟一；',
  `count` int(11) DEFAULT '0' COMMENT '访问次数',
  `last_time` int(11) DEFAULT '0' COMMENT '最后访问的时间戳',
  `ip` varchar(15) DEFAULT NULL COMMENT '访问者最后访问ip',
  PRIMARY KEY (`id`),
  KEY `user_object_action` (`user`,`object`,`action`),
  KEY `user_object_action_ip` (`user`,`object`,`action`,`ip`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_common_action_log
-- ----------------------------

-- ----------------------------
-- Table structure for sp_guestbook
-- ----------------------------
DROP TABLE IF EXISTS `sp_guestbook`;
CREATE TABLE `sp_guestbook` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `full_name` varchar(50) NOT NULL COMMENT '留言者姓名',
  `email` varchar(100) NOT NULL COMMENT '留言者邮箱',
  `title` varchar(255) DEFAULT NULL COMMENT '留言标题',
  `msg` text NOT NULL COMMENT '留言内容',
  `createtime` datetime NOT NULL,
  `status` smallint(2) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_guestbook
-- ----------------------------

-- ----------------------------
-- Table structure for sp_links
-- ----------------------------
DROP TABLE IF EXISTS `sp_links`;
CREATE TABLE `sp_links` (
  `link_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `link_url` varchar(255) NOT NULL COMMENT '友情链接地址',
  `link_name` varchar(255) NOT NULL COMMENT '友情链接名称',
  `link_image` varchar(255) DEFAULT NULL COMMENT '友情链接图标',
  `link_target` varchar(25) NOT NULL DEFAULT '_blank' COMMENT '友情链接打开方式',
  `link_description` text NOT NULL COMMENT '友情链接描述',
  `link_status` int(2) NOT NULL DEFAULT '1',
  `link_rating` int(11) NOT NULL DEFAULT '0' COMMENT '友情链接评级',
  `link_rel` varchar(255) DEFAULT '',
  `listorder` int(10) NOT NULL DEFAULT '0' COMMENT '排序',
  PRIMARY KEY (`link_id`),
  KEY `link_visible` (`link_status`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_links
-- ----------------------------
INSERT INTO `sp_links` VALUES ('1', 'http://www.thinkcmf.com', 'ThinkCMF', '', '_blank', '', '1', '0', '', '0');

-- ----------------------------
-- Table structure for sp_menu
-- ----------------------------
DROP TABLE IF EXISTS `sp_menu`;
CREATE TABLE `sp_menu` (
  `id` smallint(6) unsigned NOT NULL AUTO_INCREMENT,
  `parentid` smallint(6) unsigned NOT NULL DEFAULT '0',
  `app` char(20) NOT NULL COMMENT '应用名称app',
  `model` char(20) NOT NULL COMMENT '控制器',
  `action` char(20) NOT NULL COMMENT '操作名称',
  `data` char(50) NOT NULL COMMENT '额外参数',
  `type` tinyint(1) NOT NULL DEFAULT '0' COMMENT '菜单类型  1：权限认证+菜单；0：只作为菜单',
  `status` tinyint(1) unsigned NOT NULL DEFAULT '0' COMMENT '状态，1显示，0不显示',
  `name` varchar(50) NOT NULL COMMENT '菜单名称',
  `icon` varchar(50) DEFAULT NULL COMMENT '菜单图标',
  `remark` varchar(255) NOT NULL COMMENT '备注',
  `listorder` smallint(6) unsigned NOT NULL DEFAULT '0' COMMENT '排序ID',
  PRIMARY KEY (`id`),
  KEY `status` (`status`),
  KEY `parentid` (`parentid`),
  KEY `model` (`model`)
) ENGINE=MyISAM AUTO_INCREMENT=169 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_menu
-- ----------------------------
INSERT INTO `sp_menu` VALUES ('1', '0', 'Admin', 'Content', 'default', '', '0', '0', '内容管理', 'th', '', '30');
INSERT INTO `sp_menu` VALUES ('2', '1', 'Api', 'Guestbookadmin', 'index', '', '1', '1', '所有留言', '', '', '0');
INSERT INTO `sp_menu` VALUES ('3', '2', 'Api', 'Guestbookadmin', 'delete', '', '1', '0', '删除网站留言', '', '', '0');
INSERT INTO `sp_menu` VALUES ('4', '1', 'Comment', 'Commentadmin', 'index', '', '1', '1', '评论管理', '', '', '0');
INSERT INTO `sp_menu` VALUES ('5', '4', 'Comment', 'Commentadmin', 'delete', '', '1', '0', '删除评论', '', '', '0');
INSERT INTO `sp_menu` VALUES ('6', '4', 'Comment', 'Commentadmin', 'check', '', '1', '0', '评论审核', '', '', '0');
INSERT INTO `sp_menu` VALUES ('7', '1', 'Portal', 'AdminPost', 'index', '', '1', '1', '文章管理', '', '', '1');
INSERT INTO `sp_menu` VALUES ('8', '7', 'Portal', 'AdminPost', 'listorders', '', '1', '0', '文章排序', '', '', '0');
INSERT INTO `sp_menu` VALUES ('9', '7', 'Portal', 'AdminPost', 'top', '', '1', '0', '文章置顶', '', '', '0');
INSERT INTO `sp_menu` VALUES ('10', '7', 'Portal', 'AdminPost', 'recommend', '', '1', '0', '文章推荐', '', '', '0');
INSERT INTO `sp_menu` VALUES ('11', '7', 'Portal', 'AdminPost', 'move', '', '1', '0', '批量移动', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('12', '7', 'Portal', 'AdminPost', 'check', '', '1', '0', '文章审核', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('13', '7', 'Portal', 'AdminPost', 'delete', '', '1', '0', '删除文章', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('14', '7', 'Portal', 'AdminPost', 'edit', '', '1', '0', '编辑文章', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('15', '14', 'Portal', 'AdminPost', 'edit_post', '', '1', '0', '提交编辑', '', '', '0');
INSERT INTO `sp_menu` VALUES ('16', '7', 'Portal', 'AdminPost', 'add', '', '1', '0', '添加文章', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('17', '16', 'Portal', 'AdminPost', 'add_post', '', '1', '0', '提交添加', '', '', '0');
INSERT INTO `sp_menu` VALUES ('18', '1', 'Portal', 'AdminTerm', 'index', '', '0', '1', '分类管理', '', '', '2');
INSERT INTO `sp_menu` VALUES ('19', '18', 'Portal', 'AdminTerm', 'listorders', '', '1', '0', '文章分类排序', '', '', '0');
INSERT INTO `sp_menu` VALUES ('20', '18', 'Portal', 'AdminTerm', 'delete', '', '1', '0', '删除分类', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('21', '18', 'Portal', 'AdminTerm', 'edit', '', '1', '0', '编辑分类', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('22', '21', 'Portal', 'AdminTerm', 'edit_post', '', '1', '0', '提交编辑', '', '', '0');
INSERT INTO `sp_menu` VALUES ('23', '18', 'Portal', 'AdminTerm', 'add', '', '1', '0', '添加分类', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('24', '23', 'Portal', 'AdminTerm', 'add_post', '', '1', '0', '提交添加', '', '', '0');
INSERT INTO `sp_menu` VALUES ('25', '1', 'Portal', 'AdminPage', 'index', '', '1', '1', '页面管理', '', '', '3');
INSERT INTO `sp_menu` VALUES ('26', '25', 'Portal', 'AdminPage', 'listorders', '', '1', '0', '页面排序', '', '', '0');
INSERT INTO `sp_menu` VALUES ('27', '25', 'Portal', 'AdminPage', 'delete', '', '1', '0', '删除页面', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('28', '25', 'Portal', 'AdminPage', 'edit', '', '1', '0', '编辑页面', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('29', '28', 'Portal', 'AdminPage', 'edit_post', '', '1', '0', '提交编辑', '', '', '0');
INSERT INTO `sp_menu` VALUES ('30', '25', 'Portal', 'AdminPage', 'add', '', '1', '0', '添加页面', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('31', '30', 'Portal', 'AdminPage', 'add_post', '', '1', '0', '提交添加', '', '', '0');
INSERT INTO `sp_menu` VALUES ('32', '1', 'Admin', 'Recycle', 'default', '', '1', '1', '回收站', '', '', '4');
INSERT INTO `sp_menu` VALUES ('33', '32', 'Portal', 'AdminPost', 'recyclebin', '', '1', '1', '文章回收', '', '', '0');
INSERT INTO `sp_menu` VALUES ('34', '33', 'Portal', 'AdminPost', 'restore', '', '1', '0', '文章还原', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('35', '33', 'Portal', 'AdminPost', 'clean', '', '1', '0', '彻底删除', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('36', '32', 'Portal', 'AdminPage', 'recyclebin', '', '1', '1', '页面回收', '', '', '1');
INSERT INTO `sp_menu` VALUES ('37', '36', 'Portal', 'AdminPage', 'clean', '', '1', '0', '彻底删除', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('38', '36', 'Portal', 'AdminPage', 'restore', '', '1', '0', '页面还原', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('39', '0', 'Admin', 'Extension', 'default', '', '0', '0', '扩展工具', 'cloud', '', '40');
INSERT INTO `sp_menu` VALUES ('40', '39', 'Admin', 'Backup', 'default', '', '1', '1', '备份管理', '', '', '0');
INSERT INTO `sp_menu` VALUES ('41', '40', 'Admin', 'Backup', 'restore', '', '1', '1', '数据还原', '', '', '0');
INSERT INTO `sp_menu` VALUES ('42', '40', 'Admin', 'Backup', 'index', '', '1', '1', '数据备份', '', '', '0');
INSERT INTO `sp_menu` VALUES ('43', '42', 'Admin', 'Backup', 'index_post', '', '1', '0', '提交数据备份', '', '', '0');
INSERT INTO `sp_menu` VALUES ('44', '40', 'Admin', 'Backup', 'download', '', '1', '0', '下载备份', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('45', '40', 'Admin', 'Backup', 'del_backup', '', '1', '0', '删除备份', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('46', '40', 'Admin', 'Backup', 'import', '', '1', '0', '数据备份导入', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('47', '39', 'Admin', 'Plugin', 'index', '', '1', '1', '插件管理', '', '', '0');
INSERT INTO `sp_menu` VALUES ('48', '47', 'Admin', 'Plugin', 'toggle', '', '1', '0', '插件启用切换', '', '', '0');
INSERT INTO `sp_menu` VALUES ('49', '47', 'Admin', 'Plugin', 'setting', '', '1', '0', '插件设置', '', '', '0');
INSERT INTO `sp_menu` VALUES ('50', '49', 'Admin', 'Plugin', 'setting_post', '', '1', '0', '插件设置提交', '', '', '0');
INSERT INTO `sp_menu` VALUES ('51', '47', 'Admin', 'Plugin', 'install', '', '1', '0', '插件安装', '', '', '0');
INSERT INTO `sp_menu` VALUES ('52', '47', 'Admin', 'Plugin', 'uninstall', '', '1', '0', '插件卸载', '', '', '0');
INSERT INTO `sp_menu` VALUES ('53', '39', 'Admin', 'Slide', 'default', '', '1', '1', '幻灯片', '', '', '1');
INSERT INTO `sp_menu` VALUES ('54', '53', 'Admin', 'Slide', 'index', '', '1', '1', '幻灯片管理', '', '', '0');
INSERT INTO `sp_menu` VALUES ('55', '54', 'Admin', 'Slide', 'listorders', '', '1', '0', '幻灯片排序', '', '', '0');
INSERT INTO `sp_menu` VALUES ('56', '54', 'Admin', 'Slide', 'toggle', '', '1', '0', '幻灯片显示切换', '', '', '0');
INSERT INTO `sp_menu` VALUES ('57', '54', 'Admin', 'Slide', 'delete', '', '1', '0', '删除幻灯片', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('58', '54', 'Admin', 'Slide', 'edit', '', '1', '0', '编辑幻灯片', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('59', '58', 'Admin', 'Slide', 'edit_post', '', '1', '0', '提交编辑', '', '', '0');
INSERT INTO `sp_menu` VALUES ('60', '54', 'Admin', 'Slide', 'add', '', '1', '0', '添加幻灯片', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('61', '60', 'Admin', 'Slide', 'add_post', '', '1', '0', '提交添加', '', '', '0');
INSERT INTO `sp_menu` VALUES ('62', '53', 'Admin', 'Slidecat', 'index', '', '1', '1', '幻灯片分类', '', '', '0');
INSERT INTO `sp_menu` VALUES ('63', '62', 'Admin', 'Slidecat', 'delete', '', '1', '0', '删除分类', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('64', '62', 'Admin', 'Slidecat', 'edit', '', '1', '0', '编辑分类', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('65', '64', 'Admin', 'Slidecat', 'edit_post', '', '1', '0', '提交编辑', '', '', '0');
INSERT INTO `sp_menu` VALUES ('66', '62', 'Admin', 'Slidecat', 'add', '', '1', '0', '添加分类', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('67', '66', 'Admin', 'Slidecat', 'add_post', '', '1', '0', '提交添加', '', '', '0');
INSERT INTO `sp_menu` VALUES ('68', '39', 'Admin', 'Ad', 'index', '', '1', '1', '网站广告', '', '', '2');
INSERT INTO `sp_menu` VALUES ('69', '68', 'Admin', 'Ad', 'toggle', '', '1', '0', '广告显示切换', '', '', '0');
INSERT INTO `sp_menu` VALUES ('70', '68', 'Admin', 'Ad', 'delete', '', '1', '0', '删除广告', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('71', '68', 'Admin', 'Ad', 'edit', '', '1', '0', '编辑广告', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('72', '71', 'Admin', 'Ad', 'edit_post', '', '1', '0', '提交编辑', '', '', '0');
INSERT INTO `sp_menu` VALUES ('73', '68', 'Admin', 'Ad', 'add', '', '1', '0', '添加广告', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('74', '73', 'Admin', 'Ad', 'add_post', '', '1', '0', '提交添加', '', '', '0');
INSERT INTO `sp_menu` VALUES ('75', '39', 'Admin', 'Link', 'index', '', '0', '1', '友情链接', '', '', '3');
INSERT INTO `sp_menu` VALUES ('76', '75', 'Admin', 'Link', 'listorders', '', '1', '0', '友情链接排序', '', '', '0');
INSERT INTO `sp_menu` VALUES ('77', '75', 'Admin', 'Link', 'toggle', '', '1', '0', '友链显示切换', '', '', '0');
INSERT INTO `sp_menu` VALUES ('78', '75', 'Admin', 'Link', 'delete', '', '1', '0', '删除友情链接', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('79', '75', 'Admin', 'Link', 'edit', '', '1', '0', '编辑友情链接', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('80', '79', 'Admin', 'Link', 'edit_post', '', '1', '0', '提交编辑', '', '', '0');
INSERT INTO `sp_menu` VALUES ('81', '75', 'Admin', 'Link', 'add', '', '1', '0', '添加友情链接', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('82', '81', 'Admin', 'Link', 'add_post', '', '1', '0', '提交添加', '', '', '0');
INSERT INTO `sp_menu` VALUES ('83', '39', 'Api', 'Oauthadmin', 'setting', '', '1', '1', '第三方登陆', 'leaf', '', '4');
INSERT INTO `sp_menu` VALUES ('84', '83', 'Api', 'Oauthadmin', 'setting_post', '', '1', '0', '提交设置', '', '', '0');
INSERT INTO `sp_menu` VALUES ('85', '0', 'Admin', 'Menu', 'default', '', '1', '1', '菜单管理', 'list', '', '20');
INSERT INTO `sp_menu` VALUES ('86', '85', 'Admin', 'Navcat', 'default1', '', '1', '0', '前台菜单', '', '', '0');
INSERT INTO `sp_menu` VALUES ('87', '86', 'Admin', 'Nav', 'index', '', '1', '1', '菜单管理', '', '', '0');
INSERT INTO `sp_menu` VALUES ('88', '87', 'Admin', 'Nav', 'listorders', '', '1', '0', '前台导航排序', '', '', '0');
INSERT INTO `sp_menu` VALUES ('89', '87', 'Admin', 'Nav', 'delete', '', '1', '0', '删除菜单', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('90', '87', 'Admin', 'Nav', 'edit', '', '1', '0', '编辑菜单', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('91', '90', 'Admin', 'Nav', 'edit_post', '', '1', '0', '提交编辑', '', '', '0');
INSERT INTO `sp_menu` VALUES ('92', '87', 'Admin', 'Nav', 'add', '', '1', '0', '添加菜单', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('93', '92', 'Admin', 'Nav', 'add_post', '', '1', '0', '提交添加', '', '', '0');
INSERT INTO `sp_menu` VALUES ('94', '86', 'Admin', 'Navcat', 'index', '', '1', '1', '菜单分类', '', '', '0');
INSERT INTO `sp_menu` VALUES ('95', '94', 'Admin', 'Navcat', 'delete', '', '1', '0', '删除分类', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('96', '94', 'Admin', 'Navcat', 'edit', '', '1', '0', '编辑分类', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('97', '96', 'Admin', 'Navcat', 'edit_post', '', '1', '0', '提交编辑', '', '', '0');
INSERT INTO `sp_menu` VALUES ('98', '94', 'Admin', 'Navcat', 'add', '', '1', '0', '添加分类', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('99', '98', 'Admin', 'Navcat', 'add_post', '', '1', '0', '提交添加', '', '', '0');
INSERT INTO `sp_menu` VALUES ('100', '85', 'Admin', 'Menu', 'index', '', '1', '1', '后台菜单', '', '', '0');
INSERT INTO `sp_menu` VALUES ('101', '100', 'Admin', 'Menu', 'add', '', '1', '0', '添加菜单', '', '', '0');
INSERT INTO `sp_menu` VALUES ('102', '101', 'Admin', 'Menu', 'add_post', '', '1', '0', '提交添加', '', '', '0');
INSERT INTO `sp_menu` VALUES ('103', '100', 'Admin', 'Menu', 'listorders', '', '1', '0', '后台菜单排序', '', '', '0');
INSERT INTO `sp_menu` VALUES ('104', '100', 'Admin', 'Menu', 'export_menu', '', '1', '0', '菜单备份', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('105', '100', 'Admin', 'Menu', 'edit', '', '1', '0', '编辑菜单', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('106', '105', 'Admin', 'Menu', 'edit_post', '', '1', '0', '提交编辑', '', '', '0');
INSERT INTO `sp_menu` VALUES ('107', '100', 'Admin', 'Menu', 'delete', '', '1', '0', '删除菜单', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('108', '100', 'Admin', 'Menu', 'lists', '', '1', '0', '所有菜单', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('109', '0', 'Admin', 'Setting', 'default', '', '0', '1', '设置', 'cogs', '', '0');
INSERT INTO `sp_menu` VALUES ('110', '109', 'Admin', 'Setting', 'userdefault', '', '0', '1', '个人信息', '', '', '0');
INSERT INTO `sp_menu` VALUES ('111', '110', 'Admin', 'User', 'userinfo', '', '1', '1', '修改信息', '', '', '0');
INSERT INTO `sp_menu` VALUES ('112', '111', 'Admin', 'User', 'userinfo_post', '', '1', '0', '修改信息提交', '', '', '0');
INSERT INTO `sp_menu` VALUES ('113', '110', 'Admin', 'Setting', 'password', '', '1', '1', '修改密码', '', '', '0');
INSERT INTO `sp_menu` VALUES ('114', '113', 'Admin', 'Setting', 'password_post', '', '1', '0', '提交修改', '', '', '0');
INSERT INTO `sp_menu` VALUES ('115', '109', 'Admin', 'Setting', 'site', '', '1', '0', '网站信息', '', '', '0');
INSERT INTO `sp_menu` VALUES ('116', '115', 'Admin', 'Setting', 'site_post', '', '1', '0', '提交修改', '', '', '0');
INSERT INTO `sp_menu` VALUES ('117', '115', 'Admin', 'Route', 'index', '', '1', '0', '路由列表', '', '', '0');
INSERT INTO `sp_menu` VALUES ('118', '115', 'Admin', 'Route', 'add', '', '1', '0', '路由添加', '', '', '0');
INSERT INTO `sp_menu` VALUES ('119', '118', 'Admin', 'Route', 'add_post', '', '1', '0', '路由添加提交', '', '', '0');
INSERT INTO `sp_menu` VALUES ('120', '115', 'Admin', 'Route', 'edit', '', '1', '0', '路由编辑', '', '', '0');
INSERT INTO `sp_menu` VALUES ('121', '120', 'Admin', 'Route', 'edit_post', '', '1', '0', '路由编辑提交', '', '', '0');
INSERT INTO `sp_menu` VALUES ('122', '115', 'Admin', 'Route', 'delete', '', '1', '0', '路由删除', '', '', '0');
INSERT INTO `sp_menu` VALUES ('123', '115', 'Admin', 'Route', 'ban', '', '1', '0', '路由禁止', '', '', '0');
INSERT INTO `sp_menu` VALUES ('124', '115', 'Admin', 'Route', 'open', '', '1', '0', '路由启用', '', '', '0');
INSERT INTO `sp_menu` VALUES ('125', '115', 'Admin', 'Route', 'listorders', '', '1', '0', '路由排序', '', '', '0');
INSERT INTO `sp_menu` VALUES ('126', '109', 'Admin', 'Mailer', 'default', '', '1', '0', '邮箱配置', '', '', '0');
INSERT INTO `sp_menu` VALUES ('127', '126', 'Admin', 'Mailer', 'index', '', '1', '1', 'SMTP配置', '', '', '0');
INSERT INTO `sp_menu` VALUES ('128', '127', 'Admin', 'Mailer', 'index_post', '', '1', '0', '提交配置', '', '', '0');
INSERT INTO `sp_menu` VALUES ('129', '126', 'Admin', 'Mailer', 'active', '', '1', '1', '邮件模板', '', '', '0');
INSERT INTO `sp_menu` VALUES ('130', '129', 'Admin', 'Mailer', 'active_post', '', '1', '0', '提交模板', '', '', '0');
INSERT INTO `sp_menu` VALUES ('131', '109', 'Admin', 'Setting', 'clearcache', '', '1', '1', '清除缓存', '', '', '1');
INSERT INTO `sp_menu` VALUES ('132', '0', 'User', 'Indexadmin', 'default', '', '1', '0', '用户管理', 'user', '', '10');
INSERT INTO `sp_menu` VALUES ('133', '132', 'User', 'Indexadmin', 'default1', '', '1', '1', '用户组', '', '', '0');
INSERT INTO `sp_menu` VALUES ('134', '133', 'User', 'Indexadmin', 'index', '', '1', '1', '本站用户', 'leaf', '', '0');
INSERT INTO `sp_menu` VALUES ('135', '134', 'User', 'Indexadmin', 'ban', '', '1', '0', '拉黑会员', '', '', '0');
INSERT INTO `sp_menu` VALUES ('136', '134', 'User', 'Indexadmin', 'cancelban', '', '1', '0', '启用会员', '', '', '0');
INSERT INTO `sp_menu` VALUES ('137', '133', 'User', 'Oauthadmin', 'index', '', '1', '1', '第三方用户', 'leaf', '', '0');
INSERT INTO `sp_menu` VALUES ('138', '137', 'User', 'Oauthadmin', 'delete', '', '1', '0', '第三方用户解绑', '', '', '0');
INSERT INTO `sp_menu` VALUES ('139', '132', 'User', 'Indexadmin', 'default3', '', '1', '1', '管理组', '', '', '0');
INSERT INTO `sp_menu` VALUES ('140', '139', 'Admin', 'Rbac', 'index', '', '1', '1', '角色管理', '', '', '0');
INSERT INTO `sp_menu` VALUES ('141', '140', 'Admin', 'Rbac', 'member', '', '1', '0', '成员管理', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('142', '140', 'Admin', 'Rbac', 'authorize', '', '1', '0', '权限设置', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('143', '142', 'Admin', 'Rbac', 'authorize_post', '', '1', '0', '提交设置', '', '', '0');
INSERT INTO `sp_menu` VALUES ('144', '140', 'Admin', 'Rbac', 'roleedit', '', '1', '0', '编辑角色', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('145', '144', 'Admin', 'Rbac', 'roleedit_post', '', '1', '0', '提交编辑', '', '', '0');
INSERT INTO `sp_menu` VALUES ('146', '140', 'Admin', 'Rbac', 'roledelete', '', '1', '1', '删除角色', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('147', '140', 'Admin', 'Rbac', 'roleadd', '', '1', '1', '添加角色', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('148', '147', 'Admin', 'Rbac', 'roleadd_post', '', '1', '0', '提交添加', '', '', '0');
INSERT INTO `sp_menu` VALUES ('149', '139', 'Admin', 'User', 'index', '', '1', '1', '管理员', '', '', '0');
INSERT INTO `sp_menu` VALUES ('150', '149', 'Admin', 'User', 'delete', '', '1', '0', '删除管理员', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('151', '149', 'Admin', 'User', 'edit', '', '1', '0', '管理员编辑', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('152', '151', 'Admin', 'User', 'edit_post', '', '1', '0', '编辑提交', '', '', '0');
INSERT INTO `sp_menu` VALUES ('153', '149', 'Admin', 'User', 'add', '', '1', '0', '管理员添加', '', '', '1000');
INSERT INTO `sp_menu` VALUES ('154', '153', 'Admin', 'User', 'add_post', '', '1', '0', '添加提交', '', '', '0');
INSERT INTO `sp_menu` VALUES ('155', '47', 'Admin', 'Plugin', 'update', '', '1', '0', '插件更新', '', '', '0');
INSERT INTO `sp_menu` VALUES ('156', '39', 'Admin', 'Storage', 'index', '', '1', '1', '文件存储', '', '', '0');
INSERT INTO `sp_menu` VALUES ('157', '156', 'Admin', 'Storage', 'setting_post', '', '1', '0', '文件存储设置提交', '', '', '0');
INSERT INTO `sp_menu` VALUES ('158', '54', 'Admin', 'Slide', 'ban', '', '1', '0', '禁用幻灯片', '', '', '0');
INSERT INTO `sp_menu` VALUES ('159', '54', 'Admin', 'Slide', 'cancelban', '', '1', '0', '启用幻灯片', '', '', '0');
INSERT INTO `sp_menu` VALUES ('160', '149', 'Admin', 'User', 'ban', '', '1', '0', '禁用管理员', '', '', '0');
INSERT INTO `sp_menu` VALUES ('161', '149', 'Admin', 'User', 'cancelban', '', '1', '0', '启用管理员', '', '', '0');
INSERT INTO `sp_menu` VALUES ('162', '0', 'Admin', 'Im', 'index', '', '1', '0', '协助', 'comments-o', '', '0');
INSERT INTO `sp_menu` VALUES ('163', '0', 'Admin', 'Department', 'index', '', '1', '1', '部门管理', 'group', '', '0');
INSERT INTO `sp_menu` VALUES ('164', '0', 'Admin', 'Report', 'index', '', '1', '1', '报修', 'database', '', '0');
INSERT INTO `sp_menu` VALUES ('165', '0', 'Admin', 'Buser', 'index', '', '1', '1', '工程师管理', 'user', '', '0');
INSERT INTO `sp_menu` VALUES ('166', '0', 'Admin', 'Count', 'index', '', '1', '1', '数据统计', 'bar-chart-o', '', '0');
INSERT INTO `sp_menu` VALUES ('167', '0', 'Admin', 'Goods', 'index', '', '1', '1', '商品管理', 'dashboard (alias)', '', '0');
INSERT INTO `sp_menu` VALUES ('168', '0', 'Admin', 'Password', 'index', '', '1', '1', '注册口令', 'code', '', '0');

-- ----------------------------
-- Table structure for sp_nav
-- ----------------------------
DROP TABLE IF EXISTS `sp_nav`;
CREATE TABLE `sp_nav` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cid` int(11) NOT NULL,
  `parentid` int(11) NOT NULL,
  `label` varchar(255) NOT NULL,
  `target` varchar(50) DEFAULT NULL,
  `href` varchar(255) NOT NULL,
  `icon` varchar(255) NOT NULL,
  `status` int(2) NOT NULL DEFAULT '1',
  `listorder` int(6) DEFAULT '0',
  `path` varchar(255) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_nav
-- ----------------------------
INSERT INTO `sp_nav` VALUES ('1', '1', '0', '首页', '', 'home', '', '1', '0', '0-1');
INSERT INTO `sp_nav` VALUES ('2', '1', '0', '列表演示', '', 'a:2:{s:6:\"action\";s:17:\"Portal/List/index\";s:5:\"param\";a:1:{s:2:\"id\";s:1:\"1\";}}', '', '1', '0', '0-2');
INSERT INTO `sp_nav` VALUES ('3', '1', '0', '瀑布流', '', 'a:2:{s:6:\"action\";s:17:\"Portal/List/index\";s:5:\"param\";a:1:{s:2:\"id\";s:1:\"2\";}}', '', '1', '0', '0-3');

-- ----------------------------
-- Table structure for sp_nav_cat
-- ----------------------------
DROP TABLE IF EXISTS `sp_nav_cat`;
CREATE TABLE `sp_nav_cat` (
  `navcid` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `active` int(1) NOT NULL DEFAULT '1',
  `remark` text,
  PRIMARY KEY (`navcid`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_nav_cat
-- ----------------------------
INSERT INTO `sp_nav_cat` VALUES ('1', '主导航', '1', '主导航');

-- ----------------------------
-- Table structure for sp_oauth_user
-- ----------------------------
DROP TABLE IF EXISTS `sp_oauth_user`;
CREATE TABLE `sp_oauth_user` (
  `id` int(20) NOT NULL AUTO_INCREMENT,
  `from` varchar(20) NOT NULL COMMENT '用户来源key',
  `name` varchar(30) NOT NULL COMMENT '第三方昵称',
  `head_img` varchar(200) NOT NULL COMMENT '头像',
  `uid` int(20) NOT NULL COMMENT '关联的本站用户id',
  `create_time` datetime NOT NULL COMMENT '绑定时间',
  `last_login_time` datetime NOT NULL COMMENT '最后登录时间',
  `last_login_ip` varchar(16) NOT NULL COMMENT '最后登录ip',
  `login_times` int(6) NOT NULL COMMENT '登录次数',
  `status` tinyint(2) NOT NULL,
  `access_token` varchar(60) NOT NULL,
  `expires_date` int(12) NOT NULL COMMENT 'access_token过期时间',
  `openid` varchar(40) NOT NULL COMMENT '第三方用户id',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_oauth_user
-- ----------------------------

-- ----------------------------
-- Table structure for sp_options
-- ----------------------------
DROP TABLE IF EXISTS `sp_options`;
CREATE TABLE `sp_options` (
  `option_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `option_name` varchar(64) NOT NULL DEFAULT '',
  `option_value` longtext NOT NULL,
  `autoload` int(2) NOT NULL DEFAULT '1',
  PRIMARY KEY (`option_id`),
  UNIQUE KEY `option_name` (`option_name`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_options
-- ----------------------------
INSERT INTO `sp_options` VALUES ('1', 'member_email_active', '{\"title\":\"ThinkCMF\\u90ae\\u4ef6\\u6fc0\\u6d3b\\u901a\\u77e5.\",\"template\":\"<p>\\u672c\\u90ae\\u4ef6\\u6765\\u81ea<a href=\\\"http:\\/\\/www.thinkcmf.com\\\">ThinkCMF<\\/a><br\\/><br\\/>&nbsp; &nbsp;<strong>---------------<\\/strong><br\\/>&nbsp; &nbsp;<strong>\\u5e10\\u53f7\\u6fc0\\u6d3b\\u8bf4\\u660e<\\/strong><br\\/>&nbsp; &nbsp;<strong>---------------<\\/strong><br\\/><br\\/>&nbsp; &nbsp; \\u5c0a\\u656c\\u7684<span style=\\\"FONT-SIZE: 16px; FONT-FAMILY: Arial; COLOR: rgb(51,51,51); LINE-HEIGHT: 18px; BACKGROUND-COLOR: rgb(255,255,255)\\\">#username#\\uff0c\\u60a8\\u597d\\u3002<\\/span>\\u5982\\u679c\\u60a8\\u662fThinkCMF\\u7684\\u65b0\\u7528\\u6237\\uff0c\\u6216\\u5728\\u4fee\\u6539\\u60a8\\u7684\\u6ce8\\u518cEmail\\u65f6\\u4f7f\\u7528\\u4e86\\u672c\\u5730\\u5740\\uff0c\\u6211\\u4eec\\u9700\\u8981\\u5bf9\\u60a8\\u7684\\u5730\\u5740\\u6709\\u6548\\u6027\\u8fdb\\u884c\\u9a8c\\u8bc1\\u4ee5\\u907f\\u514d\\u5783\\u573e\\u90ae\\u4ef6\\u6216\\u5730\\u5740\\u88ab\\u6ee5\\u7528\\u3002<br\\/>&nbsp; &nbsp; \\u60a8\\u53ea\\u9700\\u70b9\\u51fb\\u4e0b\\u9762\\u7684\\u94fe\\u63a5\\u5373\\u53ef\\u6fc0\\u6d3b\\u60a8\\u7684\\u5e10\\u53f7\\uff1a<br\\/>&nbsp; &nbsp; <a title=\\\"\\\" href=\\\"http:\\/\\/#link#\\\" target=\\\"_self\\\">http:\\/\\/#link#<\\/a><br\\/>&nbsp; &nbsp; (\\u5982\\u679c\\u4e0a\\u9762\\u4e0d\\u662f\\u94fe\\u63a5\\u5f62\\u5f0f\\uff0c\\u8bf7\\u5c06\\u8be5\\u5730\\u5740\\u624b\\u5de5\\u7c98\\u8d34\\u5230\\u6d4f\\u89c8\\u5668\\u5730\\u5740\\u680f\\u518d\\u8bbf\\u95ee)<br\\/>&nbsp; &nbsp; \\u611f\\u8c22\\u60a8\\u7684\\u8bbf\\u95ee\\uff0c\\u795d\\u60a8\\u4f7f\\u7528\\u6109\\u5feb\\uff01<br\\/><br\\/>&nbsp; &nbsp; \\u6b64\\u81f4<br\\/>&nbsp; &nbsp; ThinkCMF \\u7ba1\\u7406\\u56e2\\u961f.<\\/p>\"}', '1');
INSERT INTO `sp_options` VALUES ('2', 'site_options', '            {\n            		\"site_name\":\"ThinkCMF内容管理框架\",\n            		\"site_host\":\"http://localhost/BaoXiu/\",\n            		\"site_root\":\"\",\n            		\"site_icp\":\"\",\n            		\"site_admin_email\":\"rockstore@163.com\",\n            		\"site_tongji\":\"\",\n            		\"site_copyright\":\"\",\n            		\"site_seo_title\":\"ThinkCMF内容管理框架\",\n            		\"site_seo_keywords\":\"\",\n            		\"site_seo_description\":\"ThinkCMF是简约风网络科技发布的一款用于快速开发的内容管理框架\"\n        }', '1');

-- ----------------------------
-- Table structure for sp_plugins
-- ----------------------------
DROP TABLE IF EXISTS `sp_plugins`;
CREATE TABLE `sp_plugins` (
  `id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '自增id',
  `name` varchar(50) NOT NULL COMMENT '插件名，英文',
  `title` varchar(50) NOT NULL DEFAULT '' COMMENT '插件名称',
  `description` text COMMENT '插件描述',
  `type` tinyint(2) DEFAULT '0' COMMENT '插件类型, 1:网站；8;微信',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '状态；1开启；',
  `config` text COMMENT '插件配置',
  `hooks` varchar(255) DEFAULT NULL COMMENT '实现的钩子;以“，”分隔',
  `has_admin` tinyint(2) DEFAULT '0' COMMENT '插件是否有后台管理界面',
  `author` varchar(50) DEFAULT '' COMMENT '插件作者',
  `version` varchar(20) DEFAULT '' COMMENT '插件版本号',
  `createtime` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '插件安装时间',
  `listorder` smallint(6) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COMMENT='插件表';

-- ----------------------------
-- Records of sp_plugins
-- ----------------------------

-- ----------------------------
-- Table structure for sp_posts
-- ----------------------------
DROP TABLE IF EXISTS `sp_posts`;
CREATE TABLE `sp_posts` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `post_author` bigint(20) unsigned DEFAULT '0' COMMENT '发表者id',
  `post_keywords` varchar(150) NOT NULL COMMENT 'seo keywords',
  `post_source` varchar(150) DEFAULT NULL COMMENT '转载文章的来源',
  `post_date` datetime DEFAULT '2000-01-01 00:00:00' COMMENT 'post创建日期，永久不变，一般不显示给用户',
  `post_content` longtext COMMENT 'post内容',
  `post_title` text COMMENT 'post标题',
  `post_excerpt` text COMMENT 'post摘要',
  `post_status` int(2) DEFAULT '1' COMMENT 'post状态，1已审核，0未审核',
  `comment_status` int(2) DEFAULT '1' COMMENT '评论状态，1允许，0不允许',
  `post_modified` datetime DEFAULT '2000-01-01 00:00:00' COMMENT 'post更新时间，可在前台修改，显示给用户',
  `post_content_filtered` longtext,
  `post_parent` bigint(20) unsigned DEFAULT '0' COMMENT 'post的父级post id,表示post层级关系',
  `post_type` int(2) DEFAULT NULL,
  `post_mime_type` varchar(100) DEFAULT '',
  `comment_count` bigint(20) DEFAULT '0',
  `smeta` text COMMENT 'post的扩展字段，保存相关扩展属性，如缩略图；格式为json',
  `post_hits` int(11) DEFAULT '0' COMMENT 'post点击数，查看数',
  `post_like` int(11) DEFAULT '0' COMMENT 'post赞数',
  `istop` tinyint(1) NOT NULL DEFAULT '0' COMMENT '置顶 1置顶； 0不置顶',
  `recommended` tinyint(1) NOT NULL DEFAULT '0' COMMENT '推荐 1推荐 0不推荐',
  PRIMARY KEY (`id`),
  KEY `type_status_date` (`post_type`,`post_status`,`post_date`,`id`),
  KEY `post_parent` (`post_parent`),
  KEY `post_author` (`post_author`),
  KEY `post_date` (`post_date`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_posts
-- ----------------------------

-- ----------------------------
-- Table structure for sp_role
-- ----------------------------
DROP TABLE IF EXISTS `sp_role`;
CREATE TABLE `sp_role` (
  `id` smallint(6) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(20) NOT NULL DEFAULT '角色名称',
  `pid` smallint(6) DEFAULT NULL COMMENT '父角色ID',
  `status` tinyint(1) unsigned DEFAULT NULL COMMENT '状态',
  `remark` varchar(255) DEFAULT NULL COMMENT '备注',
  `create_time` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '创建时间',
  `update_time` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '更新时间',
  `listorder` int(3) NOT NULL DEFAULT '0' COMMENT '排序字段',
  PRIMARY KEY (`id`),
  KEY `parentId` (`pid`),
  KEY `status` (`status`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_role
-- ----------------------------
INSERT INTO `sp_role` VALUES ('1', '超级管理员', '0', '1', '拥有网站最高管理员权限！', '1329633709', '1329633709', '0');

-- ----------------------------
-- Table structure for sp_role_user
-- ----------------------------
DROP TABLE IF EXISTS `sp_role_user`;
CREATE TABLE `sp_role_user` (
  `role_id` mediumint(9) unsigned DEFAULT NULL,
  `user_id` char(32) DEFAULT NULL,
  KEY `group_id` (`role_id`),
  KEY `user_id` (`user_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_role_user
-- ----------------------------

-- ----------------------------
-- Table structure for sp_route
-- ----------------------------
DROP TABLE IF EXISTS `sp_route`;
CREATE TABLE `sp_route` (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '路由id',
  `full_url` varchar(255) DEFAULT NULL COMMENT '完整url， 如：portal/list/index?id=1',
  `url` varchar(255) DEFAULT NULL COMMENT '实际显示的url',
  `listorder` int(5) DEFAULT '0' COMMENT '排序，优先级，越小优先级越高',
  `status` tinyint(1) DEFAULT '1' COMMENT '状态，1：启用 ;0：不启用',
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_route
-- ----------------------------

-- ----------------------------
-- Table structure for sp_slide
-- ----------------------------
DROP TABLE IF EXISTS `sp_slide`;
CREATE TABLE `sp_slide` (
  `slide_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `slide_cid` bigint(20) NOT NULL,
  `slide_name` varchar(255) NOT NULL,
  `slide_pic` varchar(255) DEFAULT NULL,
  `slide_url` varchar(255) DEFAULT NULL,
  `slide_des` varchar(255) DEFAULT NULL,
  `slide_content` text,
  `slide_status` int(2) NOT NULL DEFAULT '1',
  `listorder` int(10) DEFAULT '0',
  PRIMARY KEY (`slide_id`),
  KEY `slide_cid` (`slide_cid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_slide
-- ----------------------------

-- ----------------------------
-- Table structure for sp_slide_cat
-- ----------------------------
DROP TABLE IF EXISTS `sp_slide_cat`;
CREATE TABLE `sp_slide_cat` (
  `cid` bigint(20) NOT NULL AUTO_INCREMENT,
  `cat_name` varchar(255) NOT NULL,
  `cat_idname` varchar(255) NOT NULL,
  `cat_remark` text,
  `cat_status` int(2) NOT NULL DEFAULT '1',
  PRIMARY KEY (`cid`),
  KEY `cat_idname` (`cat_idname`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_slide_cat
-- ----------------------------

-- ----------------------------
-- Table structure for sp_terms
-- ----------------------------
DROP TABLE IF EXISTS `sp_terms`;
CREATE TABLE `sp_terms` (
  `term_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT COMMENT '分类id',
  `name` varchar(200) DEFAULT NULL COMMENT '分类名称',
  `slug` varchar(200) DEFAULT '',
  `taxonomy` varchar(32) DEFAULT NULL COMMENT '分类类型',
  `description` longtext COMMENT '分类描述',
  `parent` bigint(20) unsigned DEFAULT '0' COMMENT '分类父id',
  `count` bigint(20) DEFAULT '0' COMMENT '分类文章数',
  `path` varchar(500) DEFAULT NULL COMMENT '分类层级关系路径',
  `seo_title` varchar(500) DEFAULT NULL,
  `seo_keywords` varchar(500) DEFAULT NULL,
  `seo_description` varchar(500) DEFAULT NULL,
  `list_tpl` varchar(50) DEFAULT NULL COMMENT '分类列表模板',
  `one_tpl` varchar(50) DEFAULT NULL COMMENT '分类文章页模板',
  `listorder` int(5) NOT NULL DEFAULT '0' COMMENT '排序',
  `status` int(2) NOT NULL DEFAULT '1' COMMENT '状态，1发布，0不发布',
  PRIMARY KEY (`term_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_terms
-- ----------------------------
INSERT INTO `sp_terms` VALUES ('1', '列表演示', '', 'article', '', '0', '0', '0-1', '', '', '', 'list', 'article', '0', '1');
INSERT INTO `sp_terms` VALUES ('2', '瀑布流', '', 'article', '', '0', '0', '0-2', '', '', '', 'list_masonry', 'article', '0', '1');

-- ----------------------------
-- Table structure for sp_term_relationships
-- ----------------------------
DROP TABLE IF EXISTS `sp_term_relationships`;
CREATE TABLE `sp_term_relationships` (
  `tid` bigint(20) NOT NULL AUTO_INCREMENT,
  `object_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT 'posts表里文章id',
  `term_id` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT '分类id',
  `listorder` int(10) NOT NULL DEFAULT '0' COMMENT '排序',
  `status` int(2) NOT NULL DEFAULT '1' COMMENT '状态，1发布，0不发布',
  PRIMARY KEY (`tid`),
  KEY `term_taxonomy_id` (`term_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_term_relationships
-- ----------------------------

-- ----------------------------
-- Table structure for sp_users
-- ----------------------------
DROP TABLE IF EXISTS `sp_users`;
CREATE TABLE `sp_users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_login` varchar(60) NOT NULL DEFAULT '' COMMENT '用户名',
  `user_pass` varchar(64) NOT NULL DEFAULT '' COMMENT '登录密码；sp_password加密',
  `user_nicename` varchar(50) NOT NULL DEFAULT '' COMMENT '用户美名',
  `user_email` varchar(100) NOT NULL DEFAULT '' COMMENT '登录邮箱',
  `user_url` varchar(100) NOT NULL DEFAULT '' COMMENT '用户个人网站',
  `avatar` varchar(255) DEFAULT NULL COMMENT '用户头像，相对于upload/avatar目录',
  `sex` smallint(1) DEFAULT '0' COMMENT '性别；0：保密，1：男；2：女',
  `birthday` date DEFAULT NULL COMMENT '生日',
  `signature` varchar(255) DEFAULT NULL COMMENT '个性签名',
  `last_login_ip` varchar(16) NOT NULL COMMENT '最后登录ip',
  `last_login_time` datetime NOT NULL DEFAULT '2000-01-01 00:00:00' COMMENT '最后登录时间',
  `create_time` datetime NOT NULL DEFAULT '2000-01-01 00:00:00' COMMENT '注册时间',
  `user_activation_key` varchar(60) NOT NULL DEFAULT '' COMMENT '激活码',
  `user_status` int(11) NOT NULL DEFAULT '1' COMMENT '用户状态 0：禁用； 1：正常 ；2：未验证',
  `score` int(11) NOT NULL DEFAULT '0' COMMENT '用户积分',
  `user_type` smallint(1) DEFAULT '1' COMMENT '用户类型，1:admin ;2:会员',
  PRIMARY KEY (`id`),
  KEY `user_login_key` (`user_login`),
  KEY `user_nicename` (`user_nicename`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_users
-- ----------------------------
INSERT INTO `sp_users` VALUES ('1', 'admin', 'c535018ee94621232f297a57a5a743894a0e4a801fc389af', 'admin', 'rockstore@163.com', '', null, '0', null, null, '0.0.0.0', '2016-01-28 10:56:28', '2015-12-29 04:44:22', '', '1', '0', '1');

-- ----------------------------
-- Table structure for sp_user_favorites
-- ----------------------------
DROP TABLE IF EXISTS `sp_user_favorites`;
CREATE TABLE `sp_user_favorites` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `uid` bigint(20) DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL COMMENT '收藏内容的标题',
  `url` varchar(255) DEFAULT NULL COMMENT '收藏内容的原文地址，不带域名',
  `description` varchar(500) DEFAULT NULL COMMENT '收藏内容的描述',
  `table` varchar(50) DEFAULT NULL COMMENT '收藏实体以前所在表，不带前缀',
  `object_id` int(11) DEFAULT NULL COMMENT '收藏内容原来的主键id',
  `createtime` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `uid` (`uid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of sp_user_favorites
-- ----------------------------
