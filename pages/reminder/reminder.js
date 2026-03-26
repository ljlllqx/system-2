// pages/reminder/reminder.js
const request = require('../utils/request.js');

Page({
  data: {
    userId: 1,
    reminderList: [],
    showModal: false,
    title: '',
    content: '',
    reminderTime: '',
    reminderDate: '', // 选择的日期
    reminderTimeOnly: '', // 选择的时间
    type: 1,
    today: '',
    todayDate: '', // 今天的日期
    todayTime: '', // 当前时间
    timeSelected: false, // 标记用户是否选择了时间
    typeOptions: [
      { value: 1, label: '用药提醒' },
      { value: 2, label: '测试提醒' }
    ]
  },

  onLoad() {
    const uid = wx.getStorageSync('userId') || 1;
    const date = new Date();
    // 格式化为 YYYY-MM-DD HH:mm（datetime picker 要求的格式）
    const today = `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}-${String(date.getDate()).padStart(2, '0')} ${String(date.getHours()).padStart(2, '0')}:${String(date.getMinutes()).padStart(2, '0')}`;
    const todayDate = `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}-${String(date.getDate()).padStart(2, '0')}`;
    const todayTime = `${String(date.getHours()).padStart(2, '0')}:${String(date.getMinutes()).padStart(2, '0')}`;
    this.setData({ userId: uid, today, todayDate, todayTime });
    this.loadReminderList();
  },

  onShow() {
    this.loadReminderList();
  },

  async loadReminderList() {
    try {
      const res = await request.get(`/api/reminder/list?userId=${this.data.userId}`);
      if (res.code !== 200) {
        wx.showToast({ title: res.msg || '加载失败', icon: 'none' });
        this.setData({ reminderList: [] });
        return;
      }
      // 按提醒时间倒序排序（最新的在最上面）
      const sortedList = (res.data || []).map(item => ({
        ...item,
        reminderTimeStr: this.formatTime(item.reminderTime),
        typeStr: item.type === 1 ? '用药' : '测试'
      })).sort((a, b) => new Date(b.reminderTime) - new Date(a.reminderTime));
      
      this.setData({ reminderList: sortedList });
    } catch (err) {
      console.error('加载提醒失败：', err);
      wx.showToast({ title: '网络错误', icon: 'none' });
      this.setData({ reminderList: [] });
    }
  },

  formatTime(timeStr) {
    if (!timeStr) return '--';
    return String(timeStr).replace('T', ' ').substring(0, 16);
  },

  showAddReminder() {
    // 初始化时清空时间，让用户自己选择
    this.setData({
      showModal: true,
      title: '',
      content: '',
      reminderTime: '',
      reminderDate: '',
      reminderTimeOnly: '',
      timeSelected: false, // 重置选择状态
      type: 1
    });
  },

  hideModal() {
    this.setData({ showModal: false });
  },

  bindTitle(e) {
    this.setData({ title: e.detail.value });
  },

  bindContent(e) {
    this.setData({ content: e.detail.value });
  },

  // 点击 picker 时触发（用于调试）
  onPickerTap() {
    console.log('picker 被点击了');
  },

  // 选择日期
  bindReminderDate(e) {
    console.log('选择的日期：', e.detail.value);
    const date = e.detail.value;
    this.setData({ reminderDate: date });
    this.updateReminderTime();
  },

  // 选择时间
  bindReminderTimeOnly(e) {
    console.log('选择的时间：', e.detail.value);
    const time = e.detail.value;
    this.setData({ reminderTimeOnly: time });
    this.updateReminderTime();
  },

  // 合并日期和时间
  updateReminderTime() {
    const { reminderDate, reminderTimeOnly } = this.data;
    if (reminderDate && reminderTimeOnly) {
      const fullTime = `${reminderDate} ${reminderTimeOnly}`;
      this.setData({ 
        reminderTime: fullTime,
        timeSelected: true 
      });
      console.log('完整时间：', fullTime);
    }
  },

  bindReminderTime(e) {
    console.log('选择的时间：', e.detail.value);
    this.setData({ 
      reminderTime: e.detail.value,
      timeSelected: true // 标记用户已选择时间
    });
  },

  bindType(e) {
    const idx = parseInt(e.detail.value, 10);
    const type = (this.data.typeOptions[idx] || {}).value || 1;
    this.setData({ type });
  },

  async addReminder() {
    const { title, content, reminderTime, type, userId, timeSelected } = this.data;
    if (!content || !content.trim()) {
      wx.showToast({ title: '请输入提醒内容', icon: 'none' });
      return;
    }
    if (!timeSelected || !reminderTime) {
      wx.showToast({ title: '请选择提醒时间', icon: 'none' });
      return;
    }
    wx.showLoading({ title: '添加中...' });
    try {
      const res = await request.post('/api/reminder/add', {
        urlParams: { userId },
        bodyParams: {
          title: title || (type === 1 ? '用药提醒' : '测试提醒'),
          content: content.trim(),
          reminderTime: reminderTime.replace(' ', 'T') + ':00',
          type
        }
      });
      wx.hideLoading();
      if (res.code === 200) {
        wx.showToast({ title: '添加成功', icon: 'success' });
        this.hideModal();
        this.loadReminderList();
      } else {
        wx.showToast({ title: res.msg || '添加失败', icon: 'none' });
      }
    } catch (err) {
      wx.hideLoading();
      wx.showToast({ title: err.msg || '网络错误', icon: 'none' });
    }
  },

  async markAsRead(e) {
    const id = e.currentTarget.dataset.id;
    try {
      const res = await request.put(`/api/reminder/read/${id}`);
      if (res.code === 200) {
        wx.showToast({ title: '已标记已读', icon: 'success' });
        this.loadReminderList();
      } else {
        wx.showToast({ title: res.msg || '操作失败', icon: 'none' });
      }
    } catch (err) {
      wx.showToast({ title: '网络错误', icon: 'none' });
    }
  },

  deleteReminder(e) {
    const id = e.currentTarget.dataset.id;
    wx.showModal({
      title: '确认删除',
      content: '是否删除该提醒？',
      success: async (res) => {
        if (res.confirm) {
          try {
            const result = await request.del(`/api/reminder/delete/${id}`);
            if (result.code === 200) {
              wx.showToast({ title: '删除成功', icon: 'success' });
              this.loadReminderList();
            } else {
              wx.showToast({ title: result.msg || '删除失败', icon: 'none' });
            }
          } catch (err) {
            wx.showToast({ title: '网络错误', icon: 'none' });
          }
        }
      }
    });
  }
});
