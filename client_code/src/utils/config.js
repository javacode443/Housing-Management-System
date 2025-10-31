const config = {
    get() {
        return {
            url : process.env.VUE_APP_BASE_API_URL + process.env.VUE_APP_BASE_API + '/',
            name: process.env.VUE_APP_BASE_API,
			menuList:[
				{
					name: '房屋信息',
					icon: 'icon-common1',
					child:[
						{
							name:'房屋信息',
							url:'/index/fangwuxinxiList'
						},
					]
				},
			]
        }
    },
    getProjectName(){
        return {
            projectName: "房屋系统"
        } 
    }
}
export default config
