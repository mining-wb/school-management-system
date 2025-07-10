<template>
	<el-container>
		<index-header></index-header>
		<el-container>
			<el-aside width="auto">
				<index-aside></index-aside>
			</el-aside>
			<index-main></index-main>
		</el-container>
	</el-container>
</template>
<script>
	import IndexHeader from '@/components/index/IndexHeader'
	import IndexAside from '@/components/index/IndexAsideStatic'
	import IndexMain from '@/components/index/IndexMain'
	export default {
		components: {
			IndexHeader,
			IndexAside,
			IndexMain
		}
	}
</script>

<style lang="scss" scoped>
	// 铺满全屏
	.el-container {
		position: absolute;
		width: 100%;
		height: 100vh;
		top: 0;
		left: 0;
		display: flex;
		flex-direction: column;
		overflow: hidden;
	}
	
	// 水平布局容器
	.el-container:last-child {
		flex: 1;
		display: flex;
		flex-direction: row;
		overflow: hidden;
	}
</style>
