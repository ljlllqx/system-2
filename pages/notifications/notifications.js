const request = require('../utils/request.js');

Page({
  data: {
    notificationList: []
  },

  onLoad() {
    this.loadNotifications();
  },

  onShow() {
    this.loadNotifications();
  },

  // 加载通知列表
  async loadNotifications() {
    wx.showLoading({ title: '加载中...' });
    try {
      const res = await request.get('/api/user/notifications');
      if (res.code === 200) {
        // 获取每个通知对应的绑定请求状态
        const notifications = res.data || [];
        for (let notification of notifications) {
          if (notification.type === 1 && notification.relatedId) {
            // 查询绑定请求状态
            try {
              const bindRes = await request.get(`/api/user/patient/bind-status/${notification.relatedId}`);
              if (bindRes.code === 200 && bindRes.data) {
                notification.status = bindRes.data.status; // 0-待处理, 1-已同意, 2-已拒绝
              }
            } catch (err) {
              console.error('查询绑定状态失败：', err);
            }
          }
        }
        this.setData({ notificationList: notifications });
      } else {
        wx.showToast({ title: res.msg || '加载失败', icon: 'none' });
      }
    } catch (err) {
      console.error('加载通知失败：', err);
      wx.showToast({ title: '加载失败', icon: 'none' });
    } finally {
      wx.hideLoading();
    }
  },

  // 处理绑定请求
  async handleBind(e) {
    const relationId = e.currentTarget.dataset.id;
    const accept = e.currentTarget.dataset.accept;

    wx.showLoading({ title: '处理中...' });
    try {
      const res = await request.post('/api/user/patient/confirm-bind', {
        bodyParams: {
          relationId: relationId,
          accept: accept
        }
      });

      if (res.code === 200) {
        wx.showToast({ 
          title: accept ? '已同意绑定' : '已拒绝绑定', 
          icon: 'success' 
        });
        setTimeout(() => {
          this.loadNotifications();
        }, 1500);
      } else {
        wx.showToast({ title: res.msg || '操作失败', icon: 'none' });
      }
    } catch (err) {
      console.error('处理绑定请求失败：', err);
      wx.showToast({ title: '操作失败', icon: 'none' });
    } finally {
      wx.hideLoading();
    }
  },

  // 标记为已读
  async markAsRead(e) {
    const notificationId = e.currentTarget.dataset.id;

    try {
      const res = await request.post(`/api/user/notifications/${notificationId}/read`);
      if (res.code === 200) {
        wx.showToast({ title: '已标记为已读', icon: 'success' });
        this.loadNotifications();
      }
    } catch (err) {
      console.error('标记已读失败：', err);
    }
  }
});
