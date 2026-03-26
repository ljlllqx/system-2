// 引入请求工具（路径必须是根目录utils，不是pages下！）
const request = require('../utils/request.js');

Page({
  data: {
    scaleId: '',
    scaleName: '',
    questionList: [],
    currentQIdx: 0,
    currentQ: {},
    selectedOpt: '',      // 单选题答案
    inputAnswer: '',      // 输入框答案（填空题、计算题、记忆题）
    isLast: false,
    answerMap: {},
    progressPercent: 0   // 进度条百分比 0–100，避免在 wxml 里写运算
  },

  onLoad(options) {
    // 接收从量表列表页传递的参数
    const { scaleId, scaleName } = options;
    // 强制转成Number（匹配后端Long类型，避免字符串传参导致查询失败）
    this.setData({
      scaleId: Number(scaleId),
      scaleName
    }, () => {
      wx.setNavigationBarTitle({ title: scaleName });
      this.loadQuestions(); // 加载题目
    });
  },

  // 加载题目（核心：对接后端 /api/assessment/questions/{scaleId}）
  async loadQuestions() {
    wx.showLoading({ title: '加载题目中...' });
    try {
      // 调用后端接口，scaleId转成Number避免类型问题
      const res = await request.get(`/api/assessment/questions/${this.data.scaleId}`);
      
      // 关键：后端返回Result格式，res.data才是题目数组！
      if (res.code !== 200 || !res.data || res.data.length === 0) {
        wx.showToast({ title: '该量表暂无题目', icon: 'none' });
        return;
      }

      // 赋值题目列表，标记最后一题
      const questionList = res.data;
      const total = questionList.length;
      this.setData({
        questionList,
        currentQ: questionList[0],
        isLast: total === 1,
        progressPercent: total > 0 ? Math.round((1 / total) * 100) : 0
      });
    } catch (err) {
      console.error('加载题目失败：', err);
      wx.showToast({ title: `加载失败：${err.msg}`, icon: 'none' });
    } finally {
      wx.hideLoading();
    }
  },

  // 选择选项（单选题）
  selectOption(e) {
    const optionValue = e.currentTarget.dataset.optionvalue;
    console.log('选择选项：', optionValue);
    this.setData({
      selectedOpt: optionValue
    });
  },

  // 输入框变化（填空题、计算题、记忆题）
  onInputChange(e) {
    this.setData({
      inputAnswer: e.detail.value
    });
  },

  // 上一题
  prevQuestion() {
    if (this.data.currentQIdx <= 0) return;
    const newIdx = this.data.currentQIdx - 1;
    const nextQ = this.data.questionList[newIdx];
    const total = this.data.questionList.length;
    
    // 恢复之前的答案
    const savedAnswer = this.data.answerMap[nextQ.questionId] || '';
    
    this.setData({
      currentQIdx: newIdx,
      currentQ: nextQ,
      isLast: newIdx === total - 1,
      selectedOpt: (nextQ.questionType == 1 || nextQ.questionType == 4) ? savedAnswer : '',
      inputAnswer: (nextQ.questionType == 2 || nextQ.questionType == 3) ? savedAnswer : '',
      progressPercent: total > 0 ? Math.round(((newIdx + 1) / total) * 100) : 0
    });
  },

  // 下一题/提交
  nextQuestion() {
    const { currentQ, selectedOpt, inputAnswer, questionList, answerMap } = this.data;
    
    // 获取当前题的答案
    let currentAnswer = '';
    if (currentQ.questionType == 1 || currentQ.questionType == 4) {
      // 单选题/动态单选题
      currentAnswer = selectedOpt;
    } else if (currentQ.questionType == 2 || currentQ.questionType == 3) {
      // 填空题/记忆题
      currentAnswer = inputAnswer;
    }
    
    // 验证是否已答题
    if (!currentAnswer || currentAnswer.trim() === '') {
      wx.showToast({ title: '请先回答问题', icon: 'none' });
      return;
    }
  
    // 保存当前题答案
    const newMap = { ...answerMap, [currentQ.questionId]: currentAnswer };
  
    // 如果是最后一题，提交
    if (this.data.isLast) {
      this.setData({ answerMap: newMap }, () => this.submitAnswer());
      return;
    }
  
    // 否则进入下一题
    const newIdx = this.data.currentQIdx + 1;
    const nextQ = questionList[newIdx];
    const total = questionList.length;
    const savedAnswer = newMap[nextQ.questionId] || '';
    
    this.setData({
      answerMap: newMap,
      currentQIdx: newIdx,
      currentQ: nextQ,
      isLast: newIdx === total - 1,
      selectedOpt: (nextQ.questionType == 1 || nextQ.questionType == 4) ? savedAnswer : '',
      inputAnswer: (nextQ.questionType == 2 || nextQ.questionType == 3) ? savedAnswer : '',
      progressPercent: total > 0 ? Math.round(((newIdx + 1) / total) * 100) : 0
    });
  },

  // 提交答案（对接后端 /api/assessment/submit）
  async submitAnswer() {
    wx.showLoading({ title: '提交中...' });
    try {
      const { questionList, answerMap, scaleId } = this.data;
      
      // 构建答题列表
      const answerList = questionList.map(q => ({
        questionId: q.questionId,
        userAnswer: String(answerMap[q.questionId] || '')
      }));

      // 获取 token
      const token = wx.getStorageSync('token');
      console.log('=== 提交测试 ===');
      console.log('token:', token);
      console.log('提交数据：', { scaleId, answerList });

      if (!token) {
        wx.showToast({ title: '请先登录', icon: 'none' });
        setTimeout(() => {
          wx.reLaunch({ url: '/pages/login/login' });
        }, 1500);
        return;
      }

      // 修复：使用正确的请求格式
      const res = await new Promise((resolve, reject) => {
        wx.request({
          url: `http://192.168.1.2:8081/api/assessment/submit`,
          method: 'POST',
          header: {
            'Content-Type': 'application/json',
            'token': token
          },
          data: {
            scaleId: scaleId,
            answerList: answerList
          },
          success: (res) => {
            console.log('提交响应：', res.data);
            if (res.statusCode === 200) {
              resolve(res.data);
            } else {
              reject(res.data);
            }
          },
          fail: (err) => {
            console.error('请求失败：', err);
            reject(err);
          }
        });
      });
  
      if (res.code === 200) {
        wx.showToast({ title: '提交成功！', icon: 'success' });
        setTimeout(() => wx.navigateBack(), 1500);
      } else {
        wx.showToast({ title: res.msg || '提交失败', icon: 'none' });
      }
    } catch (err) {
      console.error('提交失败：', err);
      wx.showToast({ title: err.msg || '提交失败', icon: 'none' });
    } finally {
      wx.hideLoading();
    }
  },
});