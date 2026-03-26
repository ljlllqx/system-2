const request = require('../utils/request.js');

Page({
  data: {
    caregiverList: []
  },

  onLoad() {
    this.loadCaregivers();
  },

  onShow() {
    this.loadCaregivers();
  },

  // 加载家属列表
  async loadCaregivers() {
    wx.showLoading({ title: '加载中...' });
    try {
      const res = await request.get('/api/user/patient/caregivers');
      if (res.code === 200) {
        this.setData({ caregiverList: res.data || [] });
      } else {
        wx.showToast({ title: res.msg || '加载失败', icon: 'none' });
      }
    } catch (err) {
      console.error('加载家属列表失败：', err);
      wx.showToast({ title: '加载失败', icon: 'none' });
    } finally {
      wx.hideLoading();
    }
  },

  // 解除绑定
  unbindCaregiver(e) {
    const caregiverId = e.currentTarget.dataset.id;
    const caregiverName = e.currentTarget.dataset.name;

    wx.showModal({
      title: '确认解除绑定',
      content: `确定要解除与 ${caregiverName} 的绑定关系吗？解除后对方将无法查看您的测试记录。`,
      confirmColor: '#f56c6c',
      success: async (res) => {
        if (res.confirm) {
          wx.showLoading({ title: '处理中...' });
          try {
            const result = await request.post(`/api/user/patient/unbind/${caregiverId}`);
            if (result.code === 200) {
              wx.showToast({ title: '已解除绑定', icon: 'success' });
              this.loadCaregivers();
            } else {
              wx.showToast({ title: result.msg || '操作失败', icon: 'none' });
            }
          } catch (err) {
            console.error('解除绑定失败：', err);
            wx.showToast({ title: '操作失败', icon: 'none' });
          } finally {
            wx.hideLoading();
          }
        }
      }
    });
  }
});

