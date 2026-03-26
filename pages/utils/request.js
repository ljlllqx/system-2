// 小程序请求封装，适配后端接口
const baseUrl = 'http://192.168.56.1:8081'; // 局域网IP，支持真机调试

/**
 * GET请求封装
 * @param {String} url 接口路径（如 /api/assessment/questions/1）
 */
function get(url) {
  return new Promise((resolve, reject) => {
    // 获取 token
    const token = wx.getStorageSync('token');
    
    wx.request({
      url: baseUrl + url,
      method: 'GET',
      header: {
        'content-type': 'application/json',
        'token': token || '' // 添加 token
      },
      success: (res) => {
        // 后端返回Result格式，直接解析data
        if (res.statusCode === 200) {
          resolve(res.data); // res.data = {code:200, msg:"成功", data:[]}
        } else {
          reject({
            code: res.statusCode,
            msg: '接口请求失败'
          });
        }
      },
      fail: (err) => {
        reject({
          code: err.errno || 500,
          msg: '网络请求失败，请检查后端服务'
        });
      }
    });
  });
}

/**
 * POST请求封装（适配submit接口）
 * @param {String} url 接口路径
 * @param {Object} data 请求参数（含url参数+body参数）
 */
function post(url, data = {}) {
  // 获取 token
  const token = wx.getStorageSync('token');
  
  // 拆分url参数和body参数
  const { urlParams = {}, bodyParams = {} } = data;
  // 拼接url参数
  let queryStr = '';
  if (Object.keys(urlParams).length > 0) {
    queryStr = Object.keys(urlParams).map(key => {
      return `${key}=${urlParams[key]}`;
    }).join('&');
    url += `?${queryStr}`;
  }

  return new Promise((resolve, reject) => {
    wx.request({
      url: baseUrl + url,
      method: 'POST',
      header: {
        'content-type': 'application/json',
        'token': token || '' // 添加 token
      },
      data: bodyParams, // 请求体
      success: (res) => {
        if (res.statusCode === 200) {
          resolve(res.data);
        } else {
          reject({
            code: res.statusCode,
            msg: '提交失败'
          });
        }
      },
      fail: (err) => {
        reject({
          code: err.errno || 500,
          msg: '网络异常'
        });
      }
    });
  });
}

/**
 * PUT请求
 */
function put(url) {
  return new Promise((resolve, reject) => {
    // 获取 token
    const token = wx.getStorageSync('token');
    
    wx.request({
      url: baseUrl + url,
      method: 'PUT',
      header: { 
        'content-type': 'application/json',
        'token': token || '' // 添加 token
      },
      success: (res) => {
        if (res.statusCode === 200) resolve(res.data);
        else reject({ code: res.statusCode, msg: '请求失败' });
      },
      fail: (err) => reject({ code: err.errno || 500, msg: '网络异常' })
    });
  });
}

/**
 * DELETE请求
 */
function del(url) {
  return new Promise((resolve, reject) => {
    // 获取 token
    const token = wx.getStorageSync('token');
    
    wx.request({
      url: baseUrl + url,
      method: 'DELETE',
      header: {
        'token': token || '' // 添加 token
      },
      success: (res) => {
        if (res.statusCode === 200) resolve(res.data);
        else reject({ code: res.statusCode, msg: '请求失败' });
      },
      fail: (err) => reject({ code: err.errno || 500, msg: '网络异常' })
    });
  });
}

module.exports = {
  get,
  post,
  put,
  del
};