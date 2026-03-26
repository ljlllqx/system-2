App({
    globalData: {
      baseUrl: "http://192.168.56.1:8081", // 后端地址（局域网IP，支持真机调试）
      token: "",
      userInfo: null
    },
    onLaunch() {
      // 读取本地token
      const token = wx.getStorageSync('token');
      if (token) {
        this.globalData.token = token;
        this.globalData.userInfo = wx.getStorageSync('userInfo');
      }
    },
    // 封装请求方法（自动带token）
    request(url, data = {}, method = "GET") {
      return new Promise((resolve, reject) => {
        wx.request({
          url: this.globalData.baseUrl + url,
          data,
          method,
          header: {
            "token": this.globalData.token
          },
          success: (res) => {
            if (res.data.code === 200) {
              resolve(res.data);
            } else {
              wx.showToast({ title: res.data.msg, icon: "none" });
              reject(res.data);
            }
          },
          fail: (err) => {
            wx.showToast({ title: "网络错误", icon: "none" });
            reject(err);
          }
        });
      });
    }
  });