	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import fangwuxinxi from '@/views/fangwuxinxi/list'
	import zuhu from '@/views/zuhu/list'
	import zulinhetong from '@/views/zulinhetong/list'
	import fangwuhuxing from '@/views/fangwuhuxing/list'
	import kanfangshenqing from '@/views/kanfangshenqing/list'
	import shouzuxinxi from '@/views/shouzuxinxi/list'
	import fangdong from '@/views/fangdong/list'
	import config from '@/views/config/list'
	import users from '@/views/users/list'
	import fangdongRegister from '@/views/fangdong/register'
	import fangdongCenter from '@/views/fangdong/center'

export const routes = [{
		path: '/login',
		name: 'login',
		component: () => import('../views/login.vue')
	},{
		path: '/',
		name: '首页',
		component: () => import('../views/index'),
		children: [{
			path: '/',
			name: '首页',
			component: () => import('../views/HomeView.vue'),
			meta: {
				affix: true
			}
		}, {
			path: '/updatepassword',
			name: '修改密码',
			component: () => import('../views/updatepassword.vue')
		}
		
		,{
			path: '/fangdongCenter',
			name: '房东个人中心',
			component: fangdongCenter
		}
		,{
			path: '/fangwuxinxi',
			name: '房屋信息',
			component: fangwuxinxi
		}
		,{
			path: '/zuhu',
			name: '租户',
			component: zuhu
		}
		,{
			path: '/zulinhetong',
			name: '租赁合同',
			component: zulinhetong
		}
		,{
			path: '/fangwuhuxing',
			name: '房屋户型',
			component: fangwuhuxing
		}
		,{
			path: '/kanfangshenqing',
			name: '看房申请',
			component: kanfangshenqing
		}
		,{
			path: '/shouzuxinxi',
			name: '收租信息',
			component: shouzuxinxi
		}
		,{
			path: '/fangdong',
			name: '房东',
			component: fangdong
		}
		,{
			path: '/config',
			name: '轮播图',
			component: config
		}
		,{
			path: '/users',
			name: '管理员',
			component: users
		}
		]
	},
	{
		path: '/fangdongRegister',
		name: '房东注册',
		component: fangdongRegister
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
