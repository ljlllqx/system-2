// pages/scale-select/scale-select.js
Page({
    // 点击量表跳转到答题页
    gotoTest(e) {
      const scaleId = e.currentTarget.dataset.scaleid;
      wx.navigateTo({
        url: `/pages/test/test?scaleId=${scaleId}`
      });
    }
  });