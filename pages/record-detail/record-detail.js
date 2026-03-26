const request = require('../utils/request.js');

Page({
  data: {
    recordId: '',
    scaleName: '',
    recordDetail: {},
    dimensionList: [], // 各维度得分列表
    scaleConfig: {
      'MMSE': { totalScore: 24, passScore: 21 },
      'MOCA': { totalScore: 30, passScore: 26 },
      'AD8': { totalScore: 8, passScore: 2 }
    }
  },

  onLoad(options) {
    const { recordId, scaleName } = options;
    this.setData({
      recordId: Number(recordId),
      scaleName: scaleName || '认知评估报告'
    }, () => {
      wx.setNavigationBarTitle({ title: this.data.scaleName });
      this.loadRecordDetail();
    });
  },

  async loadRecordDetail() {
    wx.showLoading({ title: '加载详情中...' });
    try {
      const res = await request.get(`/api/assessment/record/${this.data.recordId}`);
      if (res.code === 200 && res.data) {
        // 适配后端字段
        const recordDetail = {
          ...res.data,
          // 格式化测试时间
          testTime: res.data.testTime ? this.formatTime(res.data.testTime) : '暂无时间',
          // 得分兜底
          totalScore: res.data.totalScore || 0,
          // 评估等级样式类
          levelClass: this.getLevelClass(res.data.assessmentLevel),
          // 量表配置
          totalScoreMax: this.getScaleMaxScore(res.data.scaleId),
          passScore: this.getScalePassScore(res.data.scaleId)
        };

        // 解析各维度得分
        const dimensionList = this.parseDimensionScores(res.data.dimensionScores, recordDetail.totalScoreMax);

        this.setData({ 
          recordDetail,
          dimensionList
        });
      } else {
        wx.showToast({ title: '报告详情不存在', icon: 'none' });
        setTimeout(() => wx.navigateBack(), 1500);
      }
    } catch (err) {
      console.error('加载详情失败：', err);
      wx.showToast({ title: '网络错误', icon: 'none' });
    } finally {
      wx.hideLoading();
    }
  },

  // 获取量表最高分
  getScaleMaxScore(scaleId) {
    const map = { 1: 24, 2: 30, 3: 8 };
    return map[scaleId] || 30;
  },

  // 获取量表及格分
  getScalePassScore(scaleId) {
    const map = { 1: 21, 2: 26, 3: 2 };
    return map[scaleId] || 0;
  },

  // 获取等级样式类
  getLevelClass(level) {
    const map = {
      '正常': 'normal',
      '轻度': 'mild',
      '轻度MCI': 'mild',
      '中度': 'moderate',
      '重度': 'severe',
      '异常': 'abnormal'
    };
    return map[level] || 'normal';
  },

  // 解析各维度得分
  parseDimensionScores(dimensionScoresJson, maxScore) {
    if (!dimensionScoresJson) return [];
    
    try {
      const dimensionScores = JSON.parse(dimensionScoresJson);
      const list = [];
      
      for (let name in dimensionScores) {
        const score = dimensionScores[name];
        list.push({
          name: name,
          score: score,
          percent: Math.round((score / maxScore) * 100)
        });
      }
      
      return list;
    } catch (e) {
      console.error('解析维度得分失败：', e);
      return [];
    }
  },

  // 适配LocalDateTime格式
  formatTime(timeStr) {
    if (!timeStr) return '暂无时间';
    return timeStr.replace('T', ' ').substring(0, 16);
  },

  // 分享报告
  shareReport() {
    wx.showToast({ title: '分享功能开发中', icon: 'none' });
  },

  // 返回
  goBack() {
    wx.navigateBack();
  }
});