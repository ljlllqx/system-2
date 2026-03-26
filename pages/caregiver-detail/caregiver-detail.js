const request = require('../utils/request.js');

Page({
  data: {
    patientId: null,
    patientInfo: {},
    recordList: [],
    latestScore: null,
    latestLevel: ''
  },

  onLoad(options) {
    if (options.patientId) {
      this.setData({ patientId: options.patientId });
      this.loadPatientInfo();
      this.loadRecords();
    }
  },

  // 加载患者信息（从列表传递）
  async loadPatientInfo() {
    // 从家属患者列表获取信息
    try {
      const res = await request.get('/api/user/caregiver/patients');
      if (res.code === 200 && res.data) {
        const patient = res.data.find(p => p.patientId == this.data.patientId);
        if (patient) {
          this.setData({
            patientInfo: patient,
            latestScore: patient.lastTestScore,
            latestLevel: patient.assessmentLevel
          });
        }
      }
    } catch (err) {
      console.error('加载患者信息失败：', err);
    }
  },

  // 加载测试记录
  async loadRecords() {
    wx.showLoading({ title: '加载中...' });
    try {
      const res = await request.get(`/api/user/caregiver/patient/${this.data.patientId}/records`);
      if (res.code === 200) {
        this.setData({ recordList: res.data || [] });
      } else {
        wx.showToast({ title: res.msg || '加载失败', icon: 'none' });
      }
    } catch (err) {
      console.error('加载记录失败：', err);
      wx.showToast({ title: '加载失败', icon: 'none' });
    } finally {
      wx.hideLoading();
    }
  },

  // 查看记录详情
  viewRecordDetail(e) {
    const recordId = e.currentTarget.dataset.id;
    wx.navigateTo({
      url: `/pages/record-detail/record-detail?recordId=${recordId}`
    });
  }
});

