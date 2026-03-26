// pages/science-detail/science-detail.js
Page({
    data: {
      detail: {}
    },
  
    onLoad(options) {
      console.log('=== 科普详情页加载 ===');
      console.log('接收到的 ID：', options.id);
      
      if (!options.id) {
        wx.showToast({ title: '缺少文章ID', icon: 'none' });
        return;
      }
      
      this.getScienceDetail(options.id);
    },
  
    getScienceDetail(scienceId) {
      wx.showLoading({ title: '加载中...' });
      
      wx.request({
        url: `http://192.168.56.1:8081/api/science/detail/${scienceId}`,
        method: 'GET',
        success: (res) => {
          console.log('详情接口响应：', res.data);
          
          if (res.data.code === 200) {
            const detail = res.data.data;
            console.log('文章详情：', detail);
            console.log('视频 URL：', detail.videoUrl);
            
            this.setData({ detail: detail });
            
            if (detail.videoUrl) {
              console.log('该文章有视频链接，将使用 web-view 显示');
            } else {
              console.log('该文章没有视频，显示文章内容');
            }
          } else {
            wx.showToast({ 
              title: res.data.msg || '加载失败', 
              icon: 'none' 
            });
          }
        },
        fail: (err) => {
          console.error('请求失败：', err);
          wx.showToast({ 
            title: '网络错误，请检查后端', 
            icon: 'none' 
          });
        },
        complete: () => {
          wx.hideLoading();
        }
      });
    }
  });