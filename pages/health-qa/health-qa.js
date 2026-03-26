// pages/health-qa/health-qa.js
const app = getApp();

function parseMarkdown(text) {
  if (!text) return [];
  const segments = [];
  const lines = text.split('\n');
  for (let i = 0; i < lines.length; i++) {
    const line = lines[i];
    if (!line.trim()) { segments.push({ type: 'br' }); continue; }
    if (/^#{1,3}\s/.test(line)) {
      segments.push({ type: 'heading', content: line.replace(/^#{1,3}\s+/, '').replace(/\*\*/g, '') });
      continue;
    }
    if (/^[\-\*]\s/.test(line)) {
      segments.push({ type: 'list', content: line.replace(/^[\-\*]\s+/, '').replace(/\*\*(.+?)\*\*/g, '$1') });
      continue;
    }
    if (/^\d+\.\s/.test(line)) {
      const num = line.match(/^(\d+)\./)[1];
      segments.push({ type: 'ordered', num, content: line.replace(/^\d+\.\s+/, '').replace(/\*\*(.+?)\*\*/g, '$1') });
      continue;
    }
    const parts = [];
    const re = /\*\*(.+?)\*\*/g;
    let last = 0, m;
    while ((m = re.exec(line)) !== null) {
      if (m.index > last) parts.push({ bold: false, text: line.slice(last, m.index) });
      parts.push({ bold: true, text: m[1] });
      last = m.index + m[0].length;
    }
    if (last < line.length) parts.push({ bold: false, text: line.slice(last) });
    segments.push({ type: 'paragraph', parts });
  }
  return segments;
}

Page({
  _inputText: '',

  data: {
    messages: [],
    loading: false,
    scrollToId: '',
    msgIdCounter: 0,
    inputValue: '',
    chatHeight: 0,   // 对话区高度 px，JS 计算
    quickQuestions: [
      '阿尔茨海默症早期有哪些症状？',
      '如何预防认知功能下降？',
      '患者饮食上需要注意什么？',
      '怎样进行日常认知训练？',
      '家属如何缓解照护压力？',
      '药物治疗有哪些选择？'
    ]
  },

  onLoad() {
    const token = wx.getStorageSync('token');
    if (!token) {
      wx.redirectTo({ url: '/pages/login/login' });
      return;
    }
  },

  onReady() {
    // 获取屏幕信息
    const sys = wx.getSystemInfoSync();
    const screenHeight = sys.windowHeight; // px，不含导航栏

    // 用 SelectorQuery 测量顶部固定区域高度，计算对话区剩余高度
    const query = wx.createSelectorQuery();
    query.select('.hero-section').boundingClientRect();
    query.select('.quick-section').boundingClientRect();
    query.select('.input-bar').boundingClientRect();
    query.exec((res) => {
      const heroH   = res[0] ? res[0].height : 90;
      const quickH  = res[1] ? res[1].height : 70;
      const inputH  = res[2] ? res[2].height : 90;
      const chatHeight = screenHeight - heroH - quickH - inputH;
      this.setData({ chatHeight: Math.max(chatHeight, 200) });
    });
  },

  onInput(e) {
    this._inputText = e.detail.value;
  },

  useQuickQuestion(e) {
    const question = e.currentTarget.dataset.question;
    this._inputText = question;
    this.setData({ inputValue: question });
    setTimeout(() => this.sendMessage(), 300);
  },

  sendMessage() {
    const text = this._inputText.trim();
    if (!text) { wx.showToast({ title: '请输入问题', icon: 'none' }); return; }
    if (this.data.loading) return;

    this._inputText = '';
    this.setData({ inputValue: '' });

    const token = wx.getStorageSync('token');
    let counter = this.data.msgIdCounter;
    const userMsgId = ++counter;
    const aiMsgId = ++counter;

    this.setData({
      messages: [...this.data.messages,
        { id: userMsgId, role: 'user', content: text, segments: [] },
        { id: aiMsgId,   role: 'ai',   content: '', segments: [], loading: true }
      ],
      loading: true,
      msgIdCounter: counter,
      scrollToId: 'chat-bottom'
    });

    wx.request({
      url: `${app.globalData.baseUrl}/api/ai/chat`,
      method: 'POST',
      header: { 'Content-Type': 'application/json', 'token': token },
      data: { question: text },
      success: (res) => {
        const answer = (res.data.code === 200 && res.data.data)
          ? (res.data.data.answer || '抱歉，暂时无法获取回答。')
          : `⚠️ ${res.data.msg || '服务暂时不可用'}`;
        this._done(aiMsgId, answer);
      },
      fail: () => this._done(aiMsgId, '⚠️ 网络异常，请检查网络后重试'),
      complete: () => this.setData({ loading: false })
    });
  },

  _done(msgId, content) {
    const segments = parseMarkdown(content);
    this.setData({
      messages: this.data.messages.map(m =>
        m.id === msgId ? { ...m, content, segments, loading: false } : m
      ),
      scrollToId: 'chat-bottom'
    });
  }
});
