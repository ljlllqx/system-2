// pages/index/index.js
const app = getApp();
Page({
  data: {
    userInfo: null,
    hasUserInfo: false,
    unreadCount: 0 // 未读通知数量
  },

  onShow() {
    // 先检查是否有 token
    const token = wx.getStorageSync('token');
    if (!token) {
      // 没有 token，跳转到登录页
      wx.redirectTo({ url: "/pages/login/login" });
      return;
    }
    this.getUserInfo();
    this.getUnreadCount();
  },

  // 从后端获取用户信息
  getUserInfo() {
    const token = wx.getStorageSync('token');
    console.log('=== 首页获取用户信息 ===');
    console.log('token:', token);
    
    wx.request({
      url: `${app.globalData.baseUrl}/user/info`,
      method: "GET",
      header: {
        'token': token
      },
      success: (res) => {
        console.log('用户信息响应：', res.data);
        if (res.data.code === 200) {
          this.setData({
            userInfo: res.data.data,
            hasUserInfo: !!res.data.data
          });
        } else {
          console.error('获取用户信息失败，code:', res.data.code, 'msg:', res.data.msg);
          // 400 或 401 都表示需要重新登录
          if (res.data.code === 400 || res.data.code === 401) {
            wx.showToast({ 
              title: '登录已过期', 
              icon: 'none',
              duration: 2000
            });
            wx.removeStorageSync('token');
            setTimeout(() => {
              wx.reLaunch({ url: "/pages/login/login" });
            }, 2000);
          } else {
            // 其他错误只提示，不跳转
            wx.showToast({ title: res.data.msg || '获取信息失败', icon: 'none' });
          }
        }
      },
      fail: (err) => {
        console.error('获取用户信息请求失败：', err);
        wx.showToast({ title: "网络异常", icon: "none" });
      }
    });
  },

  // 退出登录
  logout() {
    wx.showModal({
      title: '确认退出',
      content: '是否退出登录？',
      success: (res) => {
        if (res.confirm) {
          wx.removeStorageSync("token");
          app.globalData.token = "";
          wx.redirectTo({ url: "/pages/login/login" });
        }
      }
    });
  },

  // 完善用户信息
  goEditUserInfo() {
    wx.navigateTo({ url: "/pages/user/user" });
  },

  // 跳转到测试页面
  goTest() {
    // 点击按钮跳转到量表选择页
    wx.navigateTo({
      url: '/pages/scale-select/scale-select',
    })
  },

  // 跳转到报告页面（需补充：若有最新报告可直接传recordId，否则提示先测试）
  goReport() {
    wx.showToast({ title: '请先完成测试', icon: 'none' })
    // 可扩展：获取最新报告ID并跳转
    wx.navigateTo({ url: "/pages/report/report" });
  },

  // 跳转到科普页面
  goScience() {
    wx.navigateTo({ url: "/pages/science/science" });
  },

  // 跳转到健康知识问答页面
  goHealthQA() {
    wx.navigateTo({ url: "/pages/health-qa/health-qa" });
  },

  // 跳转到提醒页面
  goReminder() {
    wx.navigateTo({ url: "/pages/reminder/reminder" });
  },

  // 跳转到个人信息完善页面
  goProfile() {
    wx.navigateTo({ url: "/pages/profile/profile" });
  },

  // 跳转到家属监护页面（家属绑定患者）
  goCaregiver() {
    wx.navigateTo({ url: "/pages/caregiver/caregiver" });
  },

  // 跳转到我的家属页面（患者查看家属）
  goMyCaregiver() {
    wx.navigateTo({ url: "/pages/my-caregiver/my-caregiver" });
  },

  // 跳转到通知页面
  goNotifications() {
    wx.navigateTo({ url: "/pages/notifications/notifications" });
  },

  // 获取未读通知数量
  getUnreadCount() {
    const token = wx.getStorageSync('token');
    wx.request({
      url: `${app.globalData.baseUrl}/api/user/notifications`,
      method: "GET",
      header: { 'token': token },
      success: (res) => {
        if (res.data.code === 200 && res.data.data) {
          const unreadCount = res.data.data.filter(n => n.isRead === 0).length;
          this.setData({ unreadCount });
        }
      },
      fail: (err) => {
        console.error('获取通知失败：', err);
      }
    });
  }
})