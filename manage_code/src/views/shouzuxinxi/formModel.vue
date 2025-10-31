<template>
	<div>
		<el-dialog v-model="formVisible" :title="formTitle" width="80%" destroy-on-close :fullscreen='false'>
			<el-form class="formModel_form" ref="formRef" :model="form" label-width="$template2.back.add.form.base.labelWidth" :rules="rules">
				<el-row>
					<el-col :span="12">
						<el-form-item label="账单号" prop="zhangdanhao">
							<el-input class="list_inp" v-model="form.zhangdanhao" :readonly="true" placeholder="账单号" />
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="计费区间" prop="jifeiqujian">
							<el-input class="list_inp" v-model="form.jifeiqujian" placeholder="计费区间"
								 type="text" 								:readonly="!isAdd||disabledForm.jifeiqujian?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="租金" prop="zujin">
							<el-input class="list_inp" v-model.number="form.zujin" placeholder="租金"
								 type="number" 								:readonly="!isAdd||disabledForm.zujin?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="电费" prop="dianfei">
							<el-input class="list_inp" v-model.number="form.dianfei" placeholder="电费"
								 type="number" 								:readonly="!isAdd||disabledForm.dianfei?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="水费" prop="shuifei">
							<el-input class="list_inp" v-model.number="form.shuifei" placeholder="水费"
								 type="number" 								:readonly="!isAdd||disabledForm.shuifei?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="管理费" prop="guanlifei">
							<el-input class="list_inp" v-model.number="form.guanlifei" placeholder="管理费"
								 type="number" 								:readonly="!isAdd||disabledForm.guanlifei?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="应付金额" prop="yingfujine">
							<el-input class="list_inp" v-model="yingfujine" :readonly="true" placeholder="应付金额" />
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="租户账号" prop="zuhuzhanghao">
							<el-select
								class="list_sel"
								:disabled="!isAdd||disabledForm.zuhuzhanghao?true:false"
								v-model="form.zuhuzhanghao" 
								placeholder="请选择租户账号"
								@change="zuhuzhanghaoChange">
								<el-option v-for="(item,index) in zuhuzhanghaoLists" :label="item" :value="item">
								</el-option>
							</el-select>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="租户姓名" prop="zuhuxingming">
							<el-input class="list_inp" v-model="form.zuhuxingming" placeholder="租户姓名"
								 type="text" 								:readonly="!isAdd||disabledForm.zuhuxingming?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="电话号码" prop="dianhuahaoma">
							<el-input class="list_inp" v-model="form.dianhuahaoma" placeholder="电话号码"
								 type="text" 								:readonly="!isAdd||disabledForm.dianhuahaoma?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="房东账号" prop="fangdongzhanghao">
							<el-input class="list_inp" v-model="form.fangdongzhanghao" placeholder="房东账号"
								 type="text" 								:readonly="!isAdd||disabledForm.fangdongzhanghao?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="房东姓名" prop="fangdongxingming">
							<el-input class="list_inp" v-model="form.fangdongxingming" placeholder="房东姓名"
								 type="text" 								:readonly="!isAdd||disabledForm.fangdongxingming?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="联系方式" prop="lianxifangshi">
							<el-input class="list_inp" v-model="form.lianxifangshi" placeholder="联系方式"
								 type="text" 								:readonly="!isAdd||disabledForm.lianxifangshi?true:false" />
						</el-form-item>
					</el-col>

				</el-row>
			</el-form>
			<template #footer v-if="isAdd||type=='logistics'||type=='reply'">
				<span class="formModel_btn_box">
					<el-button class="formModel_cancel" @click="closeClick">取消</el-button>
					<el-button class="formModel_confirm" type="primary" @click="save"
						>
						提交
					</el-button>
				</span>
			</template>
		</el-dialog>
	</div>
</template>
<script setup>
	import {
		reactive,
		ref,
		getCurrentInstance,
		nextTick,
		computed,
		defineEmits
	} from 'vue'
	const context = getCurrentInstance()?.appContext.config.globalProperties;	
	const emit = defineEmits(['formModelChange'])
	//基础信息
	const tableName = 'shouzuxinxi'
	const formName = '收租信息'
	//基础信息
	//form表单
	const form = ref({})
	const disabledForm = ref({
		zhangdanhao : false,
		jifeiqujian : false,
		zujin : false,
		dianfei : false,
		shuifei : false,
		guanlifei : false,
		yingfujine : false,
		zuhuzhanghao : false,
		zuhuxingming : false,
		dianhuahaoma : false,
		fangdongzhanghao : false,
		fangdongxingming : false,
		lianxifangshi : false,
		ispay : false,
	})
	const formVisible = ref(false)
	const isAdd = ref(false)
	const formTitle = ref('')
	//表单验证
	//匹配整数
	const validateIntNumber = (rule, value, callback) => {
		if (!value) {
			callback();
		} else if (!context?.$toolUtil.isIntNumer(value)) {
			callback(new Error("请输入整数"));
		} else {
			callback();
		}
	}
	//匹配数字
	const validateNumber = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isNumber(value)) {
			callback(new Error("请输入数字"));
		} else {
			callback();
		}
	}
	//匹配手机号码
	const validateMobile = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isMobile(value)) {
			callback(new Error("请输入正确的手机号码"));
		} else {
			callback();
		}
	}
	//匹配电话号码
	const validatePhone = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isPhone(value)) {
			callback(new Error("请输入正确的电话号码"));
		} else {
			callback();
		}
	}
	//匹配邮箱
	const validateEmail = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isEmail(value)) {
			callback(new Error("请输入正确的邮箱地址"));
		} else {
			callback();
		}
	}
	//匹配身份证
	const validateIdCard = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.checkIdCard(value)) {
			callback(new Error("请输入正确的身份证号码"));
		} else {
			callback();
		}
	}
	//匹配网站地址
	const validateUrl = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isURL(value)) {
			callback(new Error("请输入正确的URL地址"));
		} else {
			callback();
		}
	}
	const rules = ref({
		zhangdanhao: [
		],
		jifeiqujian: [
		],
		zujin: [
			{ validator: validateNumber, trigger: 'blur' },
		],
		dianfei: [
			{ validator: validateNumber, trigger: 'blur' },
		],
		shuifei: [
			{ validator: validateNumber, trigger: 'blur' },
		],
		guanlifei: [
			{ validator: validateNumber, trigger: 'blur' },
		],
		yingfujine: [
		],
		zuhuzhanghao: [
		],
		zuhuxingming: [
		],
		dianhuahaoma: [
		],
		fangdongzhanghao: [
		],
		fangdongxingming: [
		],
		lianxifangshi: [
		],
		ispay: [
		],
	})
	//表单验证
	
	const formRef = ref(null)
	const id = ref(0)
	const type = ref('')
	//租户账号列表
	const zuhuzhanghaoLists = ref([])
	const yingfujine =computed(()=>{
		let c = form.value
		let a = c.zujin+c.dianfei+c.shuifei+c.guanlifei
		form.value.yingfujine = a?a.toFixed(2) : 0
		return a?a.toFixed(2) : 0
	})
	//methods

	//获取唯一标识
	const getUUID =()=> {
      return new Date().getTime();
    }
	//重置
	const resetForm = () => {
		form.value = {
			zhangdanhao: getUUID(),
			jifeiqujian: '',
			zujin: '',
			dianfei: '',
			shuifei: '',
			guanlifei: '',
			yingfujine: '',
			zuhuzhanghao: '',
			zuhuxingming: '',
			dianhuahaoma: '',
			fangdongzhanghao: '',
			fangdongxingming: '',
			lianxifangshi: '',
			ispay: '未支付',
		}
	}
	//获取info
	const getInfo = ()=>{
		context?.$http({
			url: `${tableName}/info/${id.value}`,
			method: 'get'
		}).then(res => {
			let reg=new RegExp('../../../file','g')
			form.value = res.data.data
			formVisible.value = true
		})
	}
	const crossRow = ref('')
	const crossTable = ref('')
	const crossTips = ref('')
	const crossColumnName = ref('')
	const crossColumnValue = ref('')
	//初始化
	const init=(formId=null,formType='add',formNames='',row=null,table=null,statusColumnName=null,tips=null,statusColumnValue=null)=>{
		resetForm()
		if(formId){
			id.value = formId
			type.value = formType
		}
		if(formType == 'add'){
			isAdd.value = true
			formTitle.value = '新增' + formName
			formVisible.value = true
		}else if(formType == 'info'){
			isAdd.value = false
			formTitle.value = '查看' + formName
			getInfo()
		}else if(formType == 'edit'){
			isAdd.value = true
			formTitle.value = '修改' + formName
			getInfo()
		}
		else if(formType == 'cross'){
			isAdd.value = true
			formTitle.value = formNames
			// getInfo()
			for(let x in row){
				if(x=='zhangdanhao'){
					form.value.zhangdanhao = row[x];
					disabledForm.value.zhangdanhao = true;
					continue;
				}
				if(x=='jifeiqujian'){
					form.value.jifeiqujian = row[x];
					disabledForm.value.jifeiqujian = true;
					continue;
				}
				if(x=='zujin'){
					form.value.zujin = row[x];
					disabledForm.value.zujin = true;
					continue;
				}
				if(x=='dianfei'){
					form.value.dianfei = row[x];
					disabledForm.value.dianfei = true;
					continue;
				}
				if(x=='shuifei'){
					form.value.shuifei = row[x];
					disabledForm.value.shuifei = true;
					continue;
				}
				if(x=='guanlifei'){
					form.value.guanlifei = row[x];
					disabledForm.value.guanlifei = true;
					continue;
				}
				if(x=='yingfujine'){
					form.value.yingfujine = row[x];
					disabledForm.value.yingfujine = true;
					continue;
				}
				if(x=='zuhuzhanghao'){
					form.value.zuhuzhanghao = row[x];
					disabledForm.value.zuhuzhanghao = true;
					continue;
				}
				if(x=='zuhuxingming'){
					form.value.zuhuxingming = row[x];
					disabledForm.value.zuhuxingming = true;
					continue;
				}
				if(x=='dianhuahaoma'){
					form.value.dianhuahaoma = row[x];
					disabledForm.value.dianhuahaoma = true;
					continue;
				}
				if(x=='fangdongzhanghao'){
					form.value.fangdongzhanghao = row[x];
					disabledForm.value.fangdongzhanghao = true;
					continue;
				}
				if(x=='fangdongxingming'){
					form.value.fangdongxingming = row[x];
					disabledForm.value.fangdongxingming = true;
					continue;
				}
				if(x=='lianxifangshi'){
					form.value.lianxifangshi = row[x];
					disabledForm.value.lianxifangshi = true;
					continue;
				}
			}
			if(row){
				crossRow.value = row
			}
			if(table){
				crossTable.value = table
			}
			if(tips){
				crossTips.value = tips
			}
			if(statusColumnName){
				crossColumnName.value = statusColumnName
			}
			if(statusColumnValue){
				crossColumnValue.value = statusColumnValue
			}
			form.value.ispay='未支付'
			formVisible.value = true
		}

		context?.$http({
			url: `${context?.$toolUtil.storageGet('sessionTable')}/session`,
			method: 'get'
		}).then(res => {
			var json = res.data.data
			if(json.hasOwnProperty('fangdongzhanghao')&& context?.$toolUtil.storageGet("role")!="管理员"){
				form.value.fangdongzhanghao = json.fangdongzhanghao
				disabledForm.value.fangdongzhanghao = true;
			}
			if(json.hasOwnProperty('fangdongxingming')&& context?.$toolUtil.storageGet("role")!="管理员"){
				form.value.fangdongxingming = json.fangdongxingming
				disabledForm.value.fangdongxingming = true;
			}
			if(json.hasOwnProperty('lianxifangshi')&& context?.$toolUtil.storageGet("role")!="管理员"){
				form.value.lianxifangshi = json.lianxifangshi
				disabledForm.value.lianxifangshi = true;
			}
		})
		context?.$http({
			url: `option/zuhu/zuhuzhanghao`,
			method: 'get'
		}).then(res=>{
			zuhuzhanghaoLists.value = res.data.data
		})
		//由上级字段带出不可改
		disabledForm.value.zuhuxingming = true;
		//由上级字段带出不可改
		disabledForm.value.dianhuahaoma = true;
	}
	//初始化
	//声明父级调用
	defineExpose({
		init
	})
	//关闭
	const closeClick = () => {
		formVisible.value = false
	}
	const zuhuzhanghaoChange=()=>{
		context?.$http({
			url: `follow/zuhu/zuhuzhanghao?columnValue=` + form.value.zuhuzhanghao,
			method: 'get'
		}).then(res=>{
			if(res.data.data.zuhuxingming){
				form.value.zuhuxingming = res.data.data.zuhuxingming
			}
			if(res.data.data.dianhuahaoma){
				form.value.dianhuahaoma = res.data.data.dianhuahaoma
			}
		})
	}
	//富文本
	const editorChange = (e,name) =>{
		form.value[name] = e
	}
	//提交
	const save=()=>{
		var table = crossTable.value
		var objcross = JSON.parse(JSON.stringify(crossRow.value))
		let crossUserId = ''
		let crossRefId = ''
		let crossOptNum = ''
		if(type.value == 'cross'){
			if(crossColumnName.value!=''){
				if(!crossColumnName.value.startsWith('[')){
					for(let o in objcross){
						if(o == crossColumnName.value){
							objcross[o] = crossColumnValue.value
						}
					}
					//修改跨表数据
					changeCrossData(objcross)
				}else{
					crossUserId = context?.$toolUtil.storageGet('userid')
					crossRefId = objcross['id']
					crossOptNum = crossColumnName.value.replace(/\[/,"").replace(/\]/,"")
				}
			}
		}
		formRef.value.validate((valid)=>{
			if(valid){
				if(crossUserId&&crossRefId){
					form.value.crossuserid = crossUserId
					form.value.crossrefid = crossRefId
					let params = {
						page: 1,
						limit: 1000, 
						crossuserid:form.value.crossuserid,
						crossrefid:form.value.crossrefid,
					}
					context?.$http({
						url: `${tableName}/page`,
						method: 'get', 
						params: params 
					}).then(res=>{
						if(res.data.data.total>=crossOptNum){
							context?.$toolUtil.message(`${crossTips.value}`,'error')
							return false
						}else{
							context?.$http({
								url: `${tableName}/${!form.value.id ? "save" : "update"}`,
								method: 'post', 
								data: form.value 
							}).then(res=>{
								context?.$toolUtil.message(`操作成功`,'success',()=>{
									formVisible.value = false
									emit('formModelChange')
								})
							})
						}
					})
				}else{
					context?.$http({
						url: `${tableName}/${!form.value.id ? "save" : "update"}`,
						method: 'post', 
						data: form.value 
					}).then(res=>{
						context?.$toolUtil.message(`操作成功`,'success',()=>{
							formVisible.value = false
							emit('formModelChange')
						})
					})
				}
			}
		})
	}
	//修改跨表数据
	const changeCrossData=(row)=>{
		context?.$http({
			url: `${crossTable.value}/update`,
			method: 'post',
			data: row
		}).then(res=>{})
	}
</script>
<style lang="scss" scoped>
	// 表单
	.formModel_form{
		border: 0px solid #ddd;
		border-radius: 4px;
		padding: 30px;
		margin: 0;
		background: #fff;
		// form item
		:deep(.el-form-item) {
			margin: 0 150px 20px 0;
			background: none;
			display: flex;
			//label
			.el-form-item__label {
			 background: none;
			 font-weight: 500;
			 display: block;
			 width: 150px;
			 min-width: 150px;
			 text-align: right;
			}
			// 内容盒子
			.el-form-item__content {
				display: flex;
				width: calc(100% - 120px);
				justify-content: flex-start;
				align-items: center;
				flex-wrap: wrap;
				// 输入框
				.list_inp {
					border: 1px solid #139666;
					border-radius: 0px;
					padding: 0 10px;
					width: auto;
					line-height: 36px;
					box-sizing: border-box;
					min-width: 350px;
					height: 36px;
					//去掉默认样式
					.el-input__wrapper{
						border: none;
						box-shadow: none;
						background: none;
						border-radius: 0;
						height: 100%;
						padding: 0;
					}
					.is-focus {
						box-shadow: none !important;
					}
				}
				// 下拉框
				.list_sel {
					border: 1px solid #139666;
					border-radius: 0px;
					padding: 0 10px;
					width: auto;
					line-height: 36px;
					box-sizing: border-box;
					min-width: 350px;
					//去掉默认样式
					.select-trigger{
						height: 100%;
						.el-input{
							height: 100%;
							.el-input__wrapper{
								border: none;
								box-shadow: none;
								background: none;
								border-radius: 0;
								height: 100%;
								padding: 0;
							}
							.is-focus {
								box-shadow: none !important;
							}
						}
					}
				}
			}
		}
	}
	// 按钮盒子
	.formModel_btn_box {
		display: flex;
		width: 100%;
		justify-content: center;
		align-items: center;
		.formModel_cancel {
			border: 0;
			cursor: pointer;
			border-radius: 0px;
			padding: 0 24px;
			margin: 0 20px 0 0;
			outline: none;
			color: #fff;
			background: #999;
			width: auto;
			font-size: 14px;
			min-width: 100px;
			height: 36px;
		}
		.formModel_cancel:hover {
		}
		
		.formModel_confirm {
			border: 0;
			cursor: pointer;
			border-radius: 0px;
			padding: 0 24px;
			margin: 0 20px 0 0;
			outline: none;
			color: #fff;
			background: #139666;
			width: auto;
			font-size: 14px;
			min-width: 100px;
			height: 36px;
		}
		.formModel_confirm:hover {
		}
	}
</style>