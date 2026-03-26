const request = require('../utils/request.js');

Page({
  data: {
    userInfo: {
      realName: '',
      age: '',
      gender: 0,
      birthDate: '',
      educationLevel: 0,
      hasFamilyHistory: 0,
      symptoms: [],
      emergencyContact: '',
      emergencyPhone: '',
      chronicDiseases: [],
      currentMedication: ''
    },
    
    // 选项数据
    genderOptions: ['未知', '男', '女'],
    educationOptions: ['请选择', '小学', '初中', '高中', '大专', '本科', '研究生'],
    symptomOptions: ['记忆力下降', '定向障碍', '语言障碍', '情绪变化', '无'],
    diseaseOptions: ['高血压', '糖尿病', '心脏病', '脑血管疾病', '无']
  },

  onLoad() {
    this.loadUserProfile();
  },

  // 加载用户信息
  async loadUserProfile() {
    wx.showLoading({ title: '加载中...' });
    try {
      const res = await request.get('/api/user/profile');
      if (res.code === 200 && res.data) {
        const user = res.data;
        
        // 处理症状和疾病（逗号分隔字符串转数组）
        const symptoms = user.symptoms ? user.symptoms.split(',') : [];
        const chronicDiseases = user.chronicDiseases ? user.chronicDiseases.split(',') : [];
        
        this.setData({
          userInfo: {
            realName: user.realName || '',
            age: user.age || '',
            gender: user.gender || 0,
            birthDate: user.birthDate || '',
            educationLevel: user.educationLevel || 0,
            hasFamilyHistory: user.hasFamilyHistory || 0,
            symptoms: symptoms,
            emergencyContact: user.emergencyContact || '',
            emergencyPhone: user.emergencyPhone || '',
            chronicDiseases: chronicDiseases,
            currentMedication: user.currentMedication || ''
          }
        });
      }
    } catch (err) {
      console.error('加载失败：', err);
      wx.showToast({ title: '加载失败', icon: 'none' });
    } finally {
      wx.hideLoading();
    }
  },

  // 输入框变化
  onInputChange(e) {
    const field = e.currentTarget.dataset.field;
    this.setData({
      [`userInfo.${field}`]: e.detail.value
    });
  },

  // 性别选择
  onGenderChange(e) {
    this.setData({
      'userInfo.gender': parseInt(e.detail.value)
    });
  },

  // 教育程度选择
  onEducationChange(e) {
    this.setData({
      'userInfo.educationLevel': parseInt(e.detail.value)
    });
  },

  // 家族病史选择
  onFamilyHistoryChange(e) {
    this.setData({
      'userInfo.hasFamilyHistory': parseInt(e.detail.value)
    });
  },

  // 出生日期选择
  onBirthDateChange(e) {
    this.setData({
      'userInfo.birthDate': e.detail.value
    });
  },

  // 症状多选
  onSymptomChange(e) {
    const values = e.detail.value; // 这是选中的 checkbox 的 value 数组
    this.setData({
      'userInfo.symptoms': values
    });
  },

  // 慢性疾病多选
  onDiseaseChange(e) {
    const values = e.detail.value; // 这是选中的 checkbox 的 value 数组
    this.setData({
      'userInfo.chronicDiseases': values
    });
  },

  // 保存信息
  async saveProfile() {
    const { userInfo } = this.data;

    // 验证必填项
    if (!userInfo.realName) {
      wx.showToast({ title: '请输入真实姓名', icon: 'none' });
      return;
    }

    if (!userInfo.age || userInfo.age < 1 || userInfo.age > 120) {
      wx.showToast({ title: '请输入正确的年龄', icon: 'none' });
      return;
    }

    if (userInfo.educationLevel === 0) {
      wx.showToast({ title: '请选择教育程度', icon: 'none' });
      return;
    }

    wx.showLoading({ title: '保存中...' });
    try {
      // 将数组转为逗号分隔字符串
      const submitData = {
        ...userInfo,
        symptoms: userInfo.symptoms.join(','),
        chronicDiseases: userInfo.chronicDiseases.join(',')
      };

      const res = await request.post('/api/user/profile', { bodyParams: submitData });
      
      if (res.code === 200) {
        wx.showToast({ title: '保存成功', icon: 'success' });
        setTimeout(() => {
          wx.navigateBack();
        }, 1500);
      } else {
        wx.showToast({ title: res.msg || '保存失败', icon: 'none' });
      }
    } catch (err) {
      console.error('保存失败：', err);
      wx.showToast({ title: '保存失败', icon: 'none' });
    } finally {
      wx.hideLoading();
    }
  }
});
