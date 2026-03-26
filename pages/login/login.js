// pages/login/login.js
const app = getApp()
Page({
  data: {
    avatarUrl: '',   // 头像
    nickName: '',    // 昵称
    phone: '',       // 手机号
    pwd: ''          // 密码
  },

  // 选择头像（官方原生回调）
  onChooseAvatar(e) {
    console.log('选择的头像：', e.detail.avatarUrl);
    this.setData({ 
      avatarUrl: e.detail.avatarUrl 
    });
  },

  // 获取昵称输入
  onNicknameInput(e) {
    console.log('输入的昵称（input事件）：', e.detail.value);
    this.setData({ 
      nickName: e.detail.value 
    });
  },

  // 昵称输入框失去焦点（重要：捕获微信昵称填充）
  onNicknameBlur(e) {
    console.log('昵称失去焦点（blur事件）：', e.detail.value);
    // 当用户点击"使用微信昵称"时，bindinput 不会触发，但 bindblur 会触发
    if (e.detail.value && e.detail.value.trim() !== '') {
      this.setData({ 
        nickName: e.detail.value.trim()
      });
      console.log('昵称已更新为：', e.detail.value.trim());
    }
  },

  // 绑定手机号
  bindPhone(e) {
    this.setData({ phone: e.detail.value })
  },

  // 绑定密码
  bindPwd(e) {
    this.setData({ pwd: e.detail.value })
  },

  // 微信登录核心逻辑
  wxLogin() {
    console.log('=== 开始微信登录 ===');
    console.log('当前头像：', this.data.avatarUrl);
    console.log('当前昵称：', this.data.nickName);
    console.log('昵称类型：', typeof this.data.nickName);
    console.log('昵称是否为空：', this.data.nickName === '');
    console.log('昵称 trim 后：', this.data.nickName ? this.data.nickName.trim() : '空');
    
    // 1. 校验头像（必须）
    if (!this.data.avatarUrl) {
      wx.showToast({ title: '请选择头像', icon: 'none' })
      return
    }
    
    // 2. 获取昵称（优先使用输入的昵称）
    let nickName = this.data.nickName && this.data.nickName.trim() !== '' 
      ? this.data.nickName.trim() 
      : '微信用户' + Math.floor(Math.random() * 10000);
    
    console.log('最终使用的昵称：', nickName);

    wx.showLoading({ title: '登录中...' });

    // 3. 获取微信登录code
    wx.login({
      success: (res) => {
        console.log('微信登录code：', res.code);
        // 4. 调用后端登录接口
        wx.request({
          url: app.globalData.baseUrl + '/user/wxLogin',
          method: 'POST',
          header: {
            'Content-Type': 'application/json'
          },
          data: {
            code: res.code,
            nickName: nickName,
            avatarUrl: this.data.avatarUrl,
            gender: 0
          },
          success: (res) => {
            wx.hideLoading();
            console.log('登录响应：', res.data);
            
            if (res.data.code === 200) {
              const token = res.data.data || res.data.msg;
              console.log('获取到 token：', token);
              
              if (!token) {
                wx.showToast({ title: '登录失败：未获取到token', icon: 'none' });
                return;
              }
              
              // 登录成功：存token+跳首页
              wx.setStorageSync('token', token);
              app.globalData.token = token;
              
              wx.showToast({ title: '登录成功', icon: 'success' });
              setTimeout(() => {
                wx.reLaunch({ url: '/pages/index/index' });
              }, 1500);
            } else {
              wx.showToast({ title: res.data.msg || '登录失败', icon: 'none' });
            }
          },
          fail: (err) => {
            wx.hideLoading();
            console.error('登录请求失败：', err);
            wx.showToast({ title: '网络错误，请检查后端接口', icon: 'none' })
          }
        })
      },
      fail: () => {
        wx.hideLoading();
        wx.showToast({ title: '获取微信登录凭证失败', icon: 'none' })
      }
    })
  },

  // 账号密码登录
  accountLogin() {
    if (!this.data.phone || !this.data.pwd) {
      wx.showToast({ title: '手机号/密码不能为空', icon: 'none' })
      return
    }

    wx.showLoading({ title: '登录中...' });

    wx.request({
      url: app.globalData.baseUrl + '/user/login',
      method: 'POST',
      header: {
        'Content-Type': 'application/json'
      },
      data: {
        phone: this.data.phone,
        password: this.data.pwd
      },
      success: (res) => {
        wx.hideLoading();
        console.log('账号登录响应：', res.data);
        if (res.data.code === 200) {
          // 兼容处理：token 可能在 data 或 msg 字段
          const token = res.data.data || res.data.msg;
          
          if (!token) {
            wx.showToast({ title: '登录失败：未获取到token', icon: 'none' });
            return;
          }
          
          wx.setStorageSync('token', token);
          app.globalData.token = token;
          wx.showToast({ title: '登录成功', icon: 'success' });
          setTimeout(() => {
            wx.reLaunch({ url: '/pages/index/index' });
          }, 1500);
        } else {
          wx.showToast({ title: res.data.msg || '登录失败', icon: 'none' });
        }
      },
      fail: () => {
        wx.hideLoading();
        wx.showToast({ title: '网络错误，请检查后端接口', icon: 'none' })
      }
    })
  }
})