const request = require('../utils/request.js');

Page({
  data: {
    userId: 1, // 替换成真实用户ID（如wx.getStorageSync('userId')）
    recordList: [],
    isEmpty: false
  },

  onShow() {
    this.loadUserRecords();
  },

  async loadUserRecords() {
    wx.showLoading({ title: '加载报告中...' });
    try {
      // 修复：后端接口是 /api/assessment/records，不需要传 userId
      const res = await request.get('/api/assessment/records');
      console.log('后端原始数据：', res);

      if (res.code !== 200) {
        wx.showToast({ title: res.msg || '加载失败', icon: 'none' });
        this.setData({ recordList: [], isEmpty: true });
        return;
      }

      // 关键：字段名匹配后端TestRecord
      const recordList = (res.data || []).map(record => {
        return {
          ...record,
          // 量表名称：用后端的scaleName，兜底用scaleId
          scaleName: record.scaleName || `未命名量表(${record.scaleId})`,
          // 测试时间：用后端的testTime，格式化（适配LocalDateTime）
          testTime: record.testTime ? this.formatTime(record.testTime) : '暂无时间',
          // 得分兜底
          totalScore: record.totalScore || 0
        };
      });

      console.log('处理后的记录列表：', recordList);

      this.setData({
        recordList,
        isEmpty: recordList.length === 0
      });
    } catch (err) {
      console.error('加载失败：', err);
      wx.showToast({ title: '网络错误', icon: 'none' });
      this.setData({ recordList: [], isEmpty: true });
    } finally {
      wx.hideLoading();
    }
  },

  // 适配后端LocalDateTime格式（如2026-02-04T16:30:00）
  formatTime(timeStr) {
    if (!timeStr) return '暂无时间';
    // 替换T为空格，截取到分钟
    return timeStr.replace('T', ' ').substring(0, 16);
  },

  goRecordDetail(e) {
    const { recordId, scaleName } = e.currentTarget.dataset;
    wx.navigateTo({
      url: `/pages/record-detail/record-detail?recordId=${recordId}&scaleName=${scaleName}`
    });
  },

  // 去测试按钮
  goTest() {
    wx.navigateTo({ url: '/pages/scale-select/scale-select' });
  }
});