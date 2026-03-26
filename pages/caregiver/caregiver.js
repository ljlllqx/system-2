const request = require('../utils/request.js');

Page({
  data: {
    activeTab: 'patients', // patients | bind
    patientList: [],
    
    // 绑定表单
    bindForm: {
      patientPhone: '',
      relationType: '子女'
    },
    relationTypes: ['子女', '配偶', '父母', '其他']
  },

  onLoad() {
    this.loadPatients();
  },

  onShow() {
    // 每次显示页面时刷新数据
    if (this.data.activeTab === 'patients') {
      this.loadPatients();
    }
  },

  // 切换标签
  switchTab(e) {
    const tab = e.currentTarget.dataset.tab;
    this.setData({ activeTab: tab });
  },

  // 加载患者列表
  async loadPatients() {
    wx.showLoading({ title: '加载中...' });
    try {
      const res = await request.get('/api/user/caregiver/patients');
      if (res.code === 200) {
        this.setData({ patientList: res.data || [] });
      } else {
        wx.showToast({ title: res.msg || '加载失败', icon: 'none' });
      }
    } catch (err) {
      console.error('加载患者列表失败：', err);
      wx.showToast({ title: '加载失败', icon: 'none' });
    } finally {
      wx.hideLoading();
    }
  },

  // 查看患者详情
  viewPatientDetail(e) {
    const patientId = e.currentTarget.dataset.id;
    wx.navigateTo({
      url: `/pages/caregiver-detail/caregiver-detail?patientId=${patientId}`
    });
  },

  // 输入框变化
  onInputChange(e) {
    const field = e.currentTarget.dataset.field;
    this.setData({
      [`bindForm.${field}`]: e.detail.value
    });
  },

  // 关系类型选择
  onRelationChange(e) {
    this.setData({
      'bindForm.relationType': this.data.relationTypes[e.detail.value]
    });
  },

  // 申请绑定患者
  async bindPatient() {
    const { patientPhone, relationType } = this.data.bindForm;

    if (!patientPhone) {
      wx.showToast({ title: '请输入患者手机号', icon: 'none' });
      return;
    }

    if (!/^1[3-9]\d{9}$/.test(patientPhone)) {
      wx.showToast({ title: '请输入正确的手机号', icon: 'none' });
      return;
    }

    wx.showLoading({ title: '提交中...' });
    try {
      const res = await request.post('/api/user/caregiver/bind', {
        bodyParams: { patientPhone, relationType }
      });

      if (res.code === 200) {
        wx.showToast({ title: '绑定请求已发送', icon: 'success' });
        this.setData({
          'bindForm.patientPhone': '',
          activeTab: 'patients'
        });
        setTimeout(() => {
          this.loadPatients();
        }, 1500);
      } else {
        wx.showToast({ title: res.msg || '绑定失败', icon: 'none' });
      }
    } catch (err) {
      console.error('绑定失败：', err);
      wx.showToast({ title: '绑定失败', icon: 'none' });
    } finally {
      wx.hideLoading();
    }
  },

  // 解除绑定
  unbindPatient(e) {
    const patientId = e.currentTarget.dataset.id;
    const patientName = e.currentTarget.dataset.name;

    wx.showModal({
      title: '确认解除绑定',
      content: `确定要解除与 ${patientName} 的绑定关系吗？`,
      confirmColor: '#f56c6c',
      success: async (res) => {
        if (res.confirm) {
          wx.showLoading({ title: '处理中...' });
          try {
            const result = await request.post(`/api/user/caregiver/unbind/${patientId}`);
            if (result.code === 200) {
              wx.showToast({ title: '已解除绑定', icon: 'success' });
              this.loadPatients();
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
