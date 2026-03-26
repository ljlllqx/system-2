// 科普列表页 - 对接后端 /api/science/list 接口
Page({
    data: {
      scienceList: [],    // 科普列表数据
      categoryList: [     // 分类（和后端数据库category字段对应）
        { name: "全部", value: "" },
        { name: "健康", value: "health" },
        { name: "科技", value: "tech" },
        { name: "自然", value: "nature" }
      ],
      selectedCategory: "", // 当前选中分类
      page: 1,            // 分页页码
      size: 10,           // 每页条数
      loading: false,     // 加载状态
      hasMore: true       // 是否有更多数据
    },
  
    // 页面加载初始化
    onLoad() {
      this.getScienceList();
    },
  
    // 下拉刷新
    onPullDownRefresh() {
      this.setData({
        page: 1,
        scienceList: [],
        hasMore: true
      });
      this.getScienceList(() => {
        wx.stopPullDownRefresh();
      });
    },
  
    // 上拉加载更多
    onReachBottom() {
      if (this.data.hasMore && !this.data.loading) {
        this.setData({ page: this.data.page + 1 });
        this.getScienceList();
      }
    },
  
    // 选择分类
    selectCategory(e) {
      const value = e.currentTarget.dataset.value;
      this.setData({
        selectedCategory: value,
        page: 1,
        scienceList: [],
        hasMore: true
      });
      this.getScienceList();
    },
  
    // 核心：请求后端科普列表接口（修复后）
    getScienceList(callback) {
      if (this.data.loading) return;
      this.setData({ loading: true });
  
      // 替换为你的后端实际域名（如 http://xxx.xxx.xxx:8080）
      const baseUrl = "http://192.168.56.1:8081";
  
      wx.request({
        url: `${baseUrl}/api/science/list`,
        method: "GET",
        data: {
          page: this.data.page,
          size: this.data.size,
          category: this.data.selectedCategory // 分类筛选
        },
        success: (res) => {
          // 修复1：多层级判空，避免res.data/data/list不存在导致undefined
          const responseCode = res.data?.code || -1;
          const responseData = res.data?.data || {};
          const newList = responseData.list || []; // 兜底为空数组
  
          if (responseCode === 200) {
            this.setData({
              // 分页拼接数据
              scienceList: this.data.page === 1 ? newList : [...this.data.scienceList, ...newList],
              // 修复2：判断是否有更多数据（空数组也不会报错）
              hasMore: newList.length === this.data.size
            });
          } else {
            wx.showToast({ title: res.data?.msg || "获取失败", icon: "none" });
          }
        },
        fail: () => {
          wx.showToast({ title: "网络错误，请重试", icon: "none" });
        },
        complete: () => {
          this.setData({ loading: false });
          callback && callback();
        }
      });
    },
 
    goScienceDetail(e) {
        // 1. 获取点击项的ID（和WXML中data-id="{{item.scienceId}}"对应）
        const scienceId = e.currentTarget.dataset.id;
        if (!scienceId) {
          wx.showToast({ title: '数据异常，无ID', icon: 'none' });
          return;
        }
    
        // 2. 跳转详情页（关键：路径必须和app.json中注册的一致！）
        wx.navigateTo({
          url: `/pages/science-detail/science-detail?id=${scienceId}`,
          // 跳转失败时的兜底提示（方便排查）
          fail: (err) => {
            console.error('跳转详情页失败：', err);
            wx.showToast({ 
              title: '跳转失败，请检查路径', 
              icon: 'none',
              duration: 2000
            });
          }
        });
      }
    });