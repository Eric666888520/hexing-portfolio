//删除进销存案例数据库中的表
DROP TABLE jxc_operator;
DROP TABLE jxc_goods;
DROP TABLE jxc_sheet_buy;
DROP TABLE jxc_sheet_sale;
DROP TABLE jxc_goods_amount;
DROP TABLE jxc_report_amount;
DROP TABLE jxc_goods_price;
DROP TABLE jxc_report_mone;

//创建进销存案例数据库中的表
//1.操作员表
CREATE TABLE jxc_operator(  
	zth char(2) not null,
	oper_code char(10) not null,
	oper_name char(10),
	password char(10),
PRIMARY KEY(zth,oper_code));
//2.商品信息表
CREATE TABLE jxc_goods(
	zth char(2) not null,
	code char(13) not null,
	name char(60),
	sort char(20),
	model char(50),
	unit char(10),
	price decimal(12,2),
	manufacturer char(10),
	photo char(100),
PRIMARY KEY (zth,code));
//3.采购单
CREATE TABLE jxc_sheet_buy(
	zth char(2) not null,
	sheetid char(13) not null,
	sheetdate date,
	oper_code char(10),
	code char(13),
	amount integer,
	price decimal(10,2),
	mone decimal(10,2),
	tax decimal(10,2),
	flag_qr char(2),
	oper_qr char(10),
	date_qr date,	
	note char(200),
PRIMARY KEY (zth,sheetid));
//4.销售单
CREATE TABLE jxc_sheet_sale(
	zth char(2) not null,
	sheetid char(13) not null,
	sheetdate date,
	oper_code char(10),
	code char(13),
	amount integer,
	price decimal(10,2),
	mone decimal(10,2),
	tax decimal(10,2),
	flag_qr char(2),
	oper_qr char(10),
	date_qr date,	
	note char(200),
PRIMARY KEY (zth,sheetid));

//5.商品库存表
CREATE TABLE jxc_goods_amount(
	zth char(2) not null,
	code char(13) not null,
	amount integer, 
PRIMARY KEY (zth,code));
//6.数量月报表
CREATE TABLE jxc_report_amount(
	zth char(2) not null,
	date_min date not null,
	date_max date,
	code char(13) not null, 
	amount_ini integer,
	amount_buy integer,
	amount_sale integer,
	amount_end integer,
PRIMARY KEY (zth,date_min,code));

//7.成本单价表
create table jxc_goods_price (
               zth char(2) not null,
	date_min date not null,
	date_max date,
	code char(13) not null,
	price decimal(12,2), //月末一次加权平均法单价
   //三种计价方法的月度最终单价
   price3   decimal(10,2),          //先进先出法单价
    price2   decimal(10,2),        //移动加权平均法单价
PRIMARY KEY(zth,code,date_min));


//8.金额月报表
CREATE TABLE jxc_report_mone(
	zth char(2) not null,
	date_min date not null,
	date_max date,
	code char(13) not null,
	mone_ini decimal(12,2),
	mone_buy decimal(12,2),
	mone_sale decimal(12,2),
	mone_end decimal(12,2),
PRIMARY KEY (zth,date_min,code));


//创建账务处理案例数据库中的表

//1.科目类别码表
CREATE TABLE zw_c_kmlb(
	kmlb_code  char(2)  not null, 
	kmlb_name  char(10), 
PRIMARY KEY(kmlb_code));
//2.科目性质码表
CREATE TABLE zw_c_kmxz( 
	kmxz_code  char(2)  not null, 
	kmxz_name  char(4), 
PRIMARY KEY(kmxz_code));
//3.币别码表
CREATE TABLE zw_c_bb(
	bb_code  char(2)  not null, 
	bb_name  char(10), 
PRIMARY KEY(bb_code));
//4.行业码表
CREATE TABLE zw_c_hy(
	hy_code  char(10) not null, 
	hy_name  char(50),
PRIMARY KEY(hy_code));
//5.财务指标码表
CREATE TABLE zw_c_cwzbmb (    
	zth char(2) not null,
	cwzb_code char(10)  not null, 
	cwzb_name   char(30),
	cwzb_dy  char(260),
	cwzb_jsgs char(100),	
PRIMARY KEY(zth,cwzb_code));
//6.账套信息表
CREATE TABLE zw_d_ztxxb(
	zth  char(2)  not null,
	ztmc  char(30),
	hy_code char(10), 
	bb_code char(2),
	qjs  integer,
	qsrq  date,
	jsrq  date, 
	qyrq  date,
	nkjqj  char(10),
	zt  char(10), 
PRIMARY KEY(zth));
//7.会计科目编码表
CREATE TABLE zw_d_kjkmbmb(
	zth char(2)  not null, 
	km_code char(10) not null,
	km_name char(30), 
	kmlb_code  char(2), 
	kmxz_code  char(2), 
	yefx  char(2),
PRIMARY KEY(zth, km_code));
//8.操作员表
CREATE TABLE zw_d_czy(
	zth  char(2)  not null, 
	czy_code  char(10) not null,
	czy_name char(20),
	mm  char(10), 
PRIMARY KEY(zth, czy_code));
//9.凭证主表
CREATE TABLE zw_pz_zb(
	zth char(2)  not null, 
	nkjqj char(10) not null,
	ykjqj char(10) not null, 
	pzh char(4)  not null, 
	rq   date, 
	fdjs  integer, 
	zdr  char(10), 
	zdrq date,    
	shr  char(10), 
	shrq  date,
	shbj  char(2),
	jzr  char(10),
	jzrq   date, 
	jzbj  char(2),
	bz char(100),
PRIMARY KEY(zth, nkjqj, ykjqj, pzh));
//10.凭证明细表
CREATE TABLE zw_pz_mxb(
	zth char(2)  not null,
	nkjqj char(10) not null,
	ykjqj char(10) not null,
	pzh char(4)  not null,
	km_code char(10) not null,
	zy  char(100),
	jfje decimal(12,2),
	dfje decimal(12,2),
PRIMARY KEY(zth, nkjqj, ykjqj, pzh, km_code));
//11.科目余额表
CREATE TABLE zw_zb_kmyeb(
	zth char(2)  not null,
	nkjqj char(10) not null,
	ykjqj char(10) not null,
	km_code char(10) not null,
	qcjfye decimal(12,2),
	qcdfye decimal(12,2),
	qcye decimal(12,2),
	 jffse decimal(12,2),
	dffse decimal(12,2),
	 jflj decimal(12,2),
	dflj decimal(12,2),
	qmjfye decimal(12,2),
	qmdfye decimal(12,2),
	qmye decimal(12,2),
PRIMARY KEY(zth, km_code, nkjqj, ykjqj));
//12.明细账表
CREATE TABLE zw_zb_mxzb(
	zth char(2)  not null,
	nkjqj char(10) not null,
	ykjqj char(10) not null,
	km_code char(10) not null,
	xh integer  not null,
	rq date,
	pzh char(4)  not null,
	zy char(100),
	jfje decimal(12,2),
	dfje decimal(12,2),
PRIMARY KEY(zth, nkjqj, ykjqj, km_code, xh,pzh));
//13.资产负债表
CREATE TABLE zw_yb_zcfzb(
	zth char(2) not null,
	nkjqj char(10) not null,
	ykjqj char(10) not null,
	hbzjqcye decimal(12,2),
	hbzjqmye decimal(12,2),
	gyjzjljrzcqcye decimal(12,2),
	gyjzjljrzcqmye decimal(12,2),
	yspjjyszkqcye decimal(12,2),
	yspjjyszkqmye decimal(12,2),
	yfkxqcye decimal(12,2),
	yfkxqmye decimal(12,2),
	qtyskqcye decimal(12,2),
	qtyskqmye decimal(12,2),
	chqcye decimal(12,2),
	chqmye decimal(12,2),
	ldzchjqcye decimal(12,2),
	ldzchjqmye decimal(12,2),
	cyzdqtzqcye decimal(12,2),
	cyzdqtzqmye decimal(12,2),
	cqyskqcye decimal(12,2),
	cqyskqmye decimal(12,2),
	cqgqtzqcye decimal(12,2),
	cqgqtzqmye decimal(12,2),
	tzxfdcqcye decimal(12,2),
	tzxfdcqmye decimal(12,2),
	gdzcqcye decimal(12,2),
	gdzcqmye decimal(12,2),
	zjgcqcye decimal(12,2),
	zjgcqmye decimal(12,2),
	wxzcqcye decimal(12,2),
	wxzcqmye decimal(12,2),
	kfzcqcye decimal(12,2),
	kfzcqmye decimal(12,2),
	cqdtfyqcye decimal(12,2),
	cqdtfyqmye decimal(12,2),
	dysdszcqcye decimal(12,2),
	dysdszcqmye decimal(12,2),
	fldzchjqcye decimal(12,2),
	fldzchjqmye decimal(12,2),
	zczjqcye decimal(12,2),
	zczjqmye decimal(12,2),
	dqjkqcye decimal(12,2),
	dqjkqmye decimal(12,2),
	yfpjjyfzkqcye decimal(12,2),
	yfpjjyfzkqmye decimal(12,2),
	yskxqcye decimal(12,2),
	yskxqmye decimal(12,2),
	yfzgxcqcye decimal(12,2),
	yfzgxcqmye decimal(12,2),
	yjsfqcye decimal(12,2),
	yjsfqmye decimal(12,2),
	qtyfkqcye decimal(12,2),
	qtyfkqmye decimal(12,2),
	ldfzhjqcye decimal(12,2),
	ldfzhjqmye decimal(12,2),
	cqjkqcye decimal(12,2),
	cqjkqmye decimal(12,2),
	yfzqqcye decimal(12,2),
	yfzqqmye decimal(12,2),
	cqyfkqcye decimal(12,2),
	cqyfkqmye decimal(12,2),
	dysdsfzqcye decimal(12,2),
	dysdsfzqmye decimal(12,2),
	fldfzhjqcye decimal(12,2),
	fldfzhjqmye decimal(12,2),
	fzhjqcye decimal(12,2),
	fzhjqmye decimal(12,2),
	sszbqcye decimal(12,2),
	sszbqmye decimal(12,2),
	zbgjqcye decimal(12,2),
	zbgjqmye decimal(12,2),
	kcgqcye decimal(12,2),
	kcgqmye decimal(12,2),
	qtzhsyqcye decimal(12,2),
	qtzhsyqmye decimal(12,2),
	yygjqcye decimal(12,2),
	yygjqmye decimal(12,2),
	wfplrqcye decimal(12,2),
	wfplrqmye decimal(12,2),
	syzqyhjqcye decimal(12,2),
	syzqyhjqmye decimal(12,2),
	fzhsyzqyzjqcye decimal(12,2),
	fzhsyzqyzjqmye decimal(12,2),
PRIMARY KEY(zth, nkjqj, ykjqj));
//14.利润表
CREATE TABLE  zw_yb_lrb(
	zth char(2) not null,
	nkjqj char(10) not null,
	ykjqj char(10) not null,
	yysrsqje decimal(12,2),
	yysrbqje decimal(12,2),
	yycbsqje decimal(12,2),
	yycbbqje decimal(12,2),
	sjjfjsqje decimal(12,2),
	sjjfjbqje decimal(12,2),
	xsfysqje decimal(12,2),
	xsfybqje decimal(12,2),
	glfysqje decimal(12,2),
	glfybqje decimal(12,2),
	yffysqje decimal(12,2),
	yffybqje decimal(12,2),
	cwfysqje decimal(12,2),
	cwfybqje decimal(12,2),
	lxfysqje decimal(12,2),
	lxfybqje decimal(12,2),
	lxsrsqje decimal(12,2),
	lxsrbqje decimal(12,2),
	zcjzsssqje decimal(12,2),
	zcjzssbqje decimal(12,2),
	qtsysqje decimal(12,2),
	qtsybqje decimal(12,2),
	tzsysqje decimal(12,2),
	tzsybqje decimal(12,2),
	gyjzbdsysqje decimal(12,2),
	gyjzbdsybqje decimal(12,2),
	zcczsysqje decimal(12,2),
	zcczsybqje decimal(12,2),
	yylrsqje decimal(12,2),
	yylrbqje decimal(12,2),
	yywsrsqje decimal(12,2),
	yywsrbqje decimal(12,2),
	yywzcsqje decimal(12,2),
	yywzcbqje decimal(12,2),
	lrzesqje decimal(12,2),
	lrzebqje decimal(12,2),
	sdsfysqje decimal(12,2),
	sdsfybqje decimal(12,2),
	jlrsqje decimal(12,2),
	jlrbqje decimal(12,2),
	qtzhsydshjesqje decimal(12,2),
	qtzhsydshjebqje decimal(12,2),
	zhsyzesqje decimal(12,2),
	zhsyzebqje decimal(12,2),
	mgsysqje decimal(12,2),
	mgsybqje decimal(12,2),
PRIMARY KEY(zth, nkjqj, ykjqj));

//15.财务指标统计表
CREATE TABLE zw_yb_cwzbtjb (    
	zth char(2) not null,	
	nkjqj char(10) not null,
	ykjqj char(10) not null,
	cwzb_code char(10)  not null,
	cwzb_jsjg   decimal(6,4),
	bz char(100),
PRIMARY KEY(zth,nkjqj,ykjqj,cwzb_code));


//16.杜邦分析表
CREATE TABLE zw_yb_dbfxb(
	zth char(2) NOT NULL,
	nkjqj char(10) NOT NULL,
	ykjqj char(10) NOT NULL,
	jzcsyl decimal(12,4),
	tzbcl decimal(12,4),
	pjqycs decimal(12,4),
	yyjll decimal(12,4),
	zzczzl decimal(12,4),
	jlr decimal(12,2),
	yysr decimal(12,2),
	zcpjze decimal(12,2),
	yylr decimal(12,2),
	yywsr decimal(12,2),
	yywzc decimal(12,2),
	sdsfy decimal(12,2),
	yycb decimal(12,2),
	xsfy decimal(12,2),
	glfy decimal(12,2),
	cwfy decimal(12,2),
	zcjzss decimal(12,2),
PRIMARY KEY(zth, nkjqj, ykjqj));


//【1-1】视图——账务系统
//删除凭证视图
drop view view_zw_pz;

// 创建凭证视图，包含凭证主表、凭证明细表的所有列
CREATE VIEW view_zw_pz AS
	SELECT zw_pz_zb.zth,zw_pz_zb.nkjqj,zw_pz_zb.ykjqj,zw_pz_zb.pzh,zw_pz_zb.rq,zw_pz_zb.fdjs,zw_pz_zb.zdr,zw_pz_zb.zdrq,zw_pz_zb.shr,zw_pz_zb.shbj,zw_pz_zb.shrq,zw_pz_zb.jzr,zw_pz_zb.jzrq,zw_pz_zb.jzbj,zw_pz_zb.bz,
			zw_pz_mxb.km_code,zw_pz_mxb.zy,zw_pz_mxb.jfje,zw_pz_mxb.dfje
	FROM zw_pz_zb,zw_pz_mxb 
	WHERE zw_pz_zb.zth=zw_pz_mxb.zth AND zw_pz_zb.nkjqj=zw_pz_mxb.nkjqj AND zw_pz_zb.ykjqj=zw_pz_mxb.ykjqj AND zw_pz_zb.pzh=zw_pz_mxb.pzh;
