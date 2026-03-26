// pages/user/user.js
const app = getApp();
Page({
  data: {
    avatarUrl: '',
    nickName: '',
    age: '',
    phone: '',
    genderList: ['请选择', '男', '女'],
    genderIndex: 0,
    gender: ''
  },

  onShow() {
    // 加载已有用户信息
    this.getUserInfo();
  },

  // 获取用户当前信息
  getUserInfo() {
    const token = wx.getStorageSync('token');
    if (!token) {
      wx.showToast({ title: '请先登录', icon: 'none' });
      setTimeout(() => {
        wx.redirectTo({ url: '/pages/login/login' });
      }, 1500);
      return;
    }

    wx.request({
      url: `${app.globalData.baseUrl}/user/info`,
      method: "GET",
      header: {
        'token': token
      },
      success: (res) => {
        if (res.data.code === 200) {
          const userInfo = res.data.data;
          console.log('获取到的用户信息：', userInfo);
          // gender: 0-未知 1-男 2-女
          let genderIndex = 0;
          if (userInfo.gender === 1) genderIndex = 1;
          else if (userInfo.gender === 2) genderIndex = 2;
          
          this.setData({
            avatarUrl: userInfo.avatarUrl || '/pages/images/default-avatar.png',
            nickName: userInfo.nickName || '',
            age: userInfo.age || '',
            phone: userInfo.phone || '',
            genderIndex: genderIndex
          });
        } else {
          wx.showToast({ title: res.data.msg || '获取信息失败', icon: 'none' });
        }
      },
      fail: () => {
        wx.showToast({ title: '网络错误', icon: 'none' });
      }
    });
  },

  // 选择头像
  onChooseAvatar(e) {
    this.setData({ avatarUrl: e.detail.avatarUrl });
  },

  // 绑定昵称
  bindNickName(e) {
    this.setData({ nickName: e.detail.value });
  },

  // 绑定年龄
  bindAge(e) {
    this.setData({ age: e.detail.value });
  },

  // 选择性别
  bindGender(e) {
    const index = parseInt(e.detail.value);
    this.setData({
      genderIndex: index
    });
  },

  // 绑定手机号
  bindPhone(e) {
    this.setData({ phone: e.detail.value });
  },

  // 保存用户信息
  saveUserInfo() {
    console.log('=== 开始保存用户信息 ===');
    
    if (!this.data.nickName) {
      wx.showToast({ title: '请输入昵称', icon: 'none' });
      return;
    }
    if (!this.data.age) {
      wx.showToast({ title: '请输入年龄', icon: 'none' });
      return;
    }
    if (this.data.genderIndex === 0) {
      wx.showToast({ title: '请选择性别', icon: 'none' });
      return;
    }
    if (this.data.phone && !/^1[3-9]\d{9}$/.test(this.data.phone)) {
      wx.showToast({ title: '请输入正确的手机号', icon: 'none' });
      return;
    }

    const token = wx.getStorageSync('token');
    console.log('获取到的 token：', token);
    console.log('token 类型：', typeof token);
    console.log('token 长度：', token ? token.length : 0);
    
    if (!token) {
      wx.showToast({ title: '请先登录', icon: 'none' });
      return;
    }

    console.log('准备发送更新请求');
    console.log('请求数据：', {
      nickName: this.data.nickName,
      avatarUrl: this.data.avatarUrl,
      age: parseInt(this.data.age),
      gender: this.data.genderIndex
    });

    wx.showLoading({ title: '保存中...' });
    wx.request({
      url: `${app.globalData.baseUrl}/user/update`,
      method: "POST",
      header: {
        'token': token,
        'Content-Type': 'application/json'
      },
      data: {
        nickName: this.data.nickName,
        avatarUrl: this.data.avatarUrl,
        age: parseInt(this.data.age),
        gender: this.data.genderIndex, // 0-未知 1-男 2-女
        phone: this.data.phone || null
      },
      success: (res) => {
        wx.hideLoading();
        console.log('更新用户信息响应：', res.data);
        if (res.data.code === 200) {
          wx.showToast({ title: '保存成功', icon: 'success' });
          setTimeout(() => {
            wx.reLaunch({ url: '/pages/index/index' });
          }, 1500);
        } else {
          console.error('保存失败，code:', res.data.code, 'msg:', res.data.msg);
          wx.showToast({ title: res.data.msg || '保存失败', icon: 'none' });
        }
      },
      fail: (err) => {
        wx.hideLoading();
        console.error('更新用户信息请求失败：', err);
        wx.showToast({ title: '网络错误', icon: 'none' });
      }
    });
  }
});