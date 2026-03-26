# 认知测试系统重构说明

## 📋 概述

本次重构完全按照**标准神经心理学量表**设计，支持：
- ✅ **MMSE**（简易精神状态检查）- 30题，30分
- ✅ **MoCA**（蒙特利尔认知评估）- 待完善
- ✅ **AD8**（阿尔茨海默病8题筛查）- 8题，8分

## 🎯 核心特性

### 1. 动态题目支持
解决了"今天几号"选项固定的问题：
- **动态生成选项**：根据当前日期/时间自动生成选项
- **自动验证答案**：后端自动判断答案是否正确

支持的动态题目类型：
- `current_year` - 当前年份（±2年）
- `current_season` - 当前季节
- `current_month` - 当前月份（±2月）
- `current_date` - 当前日期（±2天）
- `current_weekday` - 当前星期

### 2. 标准评分规则
严格按照医学标准：

**MMSE评分标准：**
- 27-30分：认知功能正常
- 21-26分：轻度认知障碍
- 10-20分：中度认知障碍
- 0-9分：重度认知障碍

**AD8评分标准：**
- 0-1分：正常
- 2-8分：异常，需进一步评估

### 3. 多种题型支持
- **单选题**（type=1）：如"这是什么？"
- **多选题**（type=2）：如记忆力测试"回忆三个词"
- **填空题**（type=3）：如"我们在哪个城市？"
- **动态单选题**（type=4）：如"今天几号？"
- **操作题**（type=5）：如"画图"、"折纸"（需人工评分）

### 4. 认知维度分析
自动统计各维度得分：
- 定向力（时间、地点）
- 记忆力（即刻记忆、延迟回忆）
- 注意力和计算力
- 语言能力
- 视空间能力

## 📊 数据库设计

### 核心表结构

#### 1. test_scale（量表表）
```sql
- scale_id: 量表ID
- scale_name: 量表名称
- scale_code: 量表代码（MMSE/MOCA/AD8）
- scale_desc: 量表描述
- total_score: 总分
- pass_score: 及格分
```

#### 2. scale_question（题目表）
```sql
- question_id: 题目ID
- scale_id: 关联量表ID
- question_code: 题目代码（如MMSE_Q1）
- question_content: 题目内容
- question_type: 题型（1-单选 2-多选 3-填空 4-动态单选 5-操作题）
- answer_type: 答案类型（date/time/number/text/option）
- correct_answer: 正确答案（JSON格式）
- score: 题目分值
- dimension: 认知维度
- is_dynamic: 是否动态题目
- validation_rule: 验证规则（JSON格式）
```

#### 3. question_option（选项表）
```sql
- option_id: 选项ID
- question_id: 关联题目ID
- option_code: 选项代码（A/B/C/D）
- option_content: 选项内容
- option_value: 选项值（用于动态题目）
- is_correct: 是否正确答案
```

#### 4. test_record（测试记录表）
```sql
- record_id: 记录ID
- user_id: 用户ID
- scale_id: 量表ID
- total_score: 总分
- dimension_scores: 各维度得分（JSON格式）
- assessment_level: 评估等级
- assessment_result: 评估报告
- suggestion: 建议
- test_time: 测试时间
```

## 🔧 后端实现

### 核心服务

#### 1. DynamicQuestionService（动态题目服务）
```java
// 生成动态选项
List<QuestionOption> generateDynamicOptions(ScaleQuestion question)

// 验证动态答案
boolean validateDynamicAnswer(ScaleQuestion question, String userAnswer)
```

#### 2. StandardAssessmentService（标准评估服务）
```java
// 获取题目（含动态选项）
List<ScaleQuestion> getQuestionsWithOptions(Long scaleId)

// 提交答题并生成报告
TestRecord submitAnswer(Long userId, Long scaleId, List<UserAnswerRecord> answerList)

// 计算单题得分
int calculateQuestionScore(ScaleQuestion question, String userAnswer)
```

### API接口

#### 1. 获取量表列表
```
GET /api/assessment/scales
```

#### 2. 获取题目（含动态选项）
```
GET /api/assessment/questions/{scaleId}
```

#### 3. 提交答题
```
POST /api/assessment/submit
Header: token
Body: {
  "scaleId": 1,
  "answerList": [
    {
      "questionId": 1,
      "userAnswer": "2026"
    }
  ]
}
```

#### 4. 查询测试记录
```
GET /api/assessment/records
Header: token
```

## 📱 前端对接

### 1. 获取题目示例
```javascript
wx.request({
  url: 'http://192.168.1.3:8081/api/assessment/questions/1',
  method: 'GET',
  success: (res) => {
    // res.data.data 包含题目列表
    // 每个题目的 options 字段包含选项（动态生成）
    console.log(res.data.data);
  }
});
```

### 2. 提交答题示例
```javascript
wx.request({
  url: 'http://192.168.1.3:8081/api/assessment/submit',
  method: 'POST',
  header: {
    'token': wx.getStorageSync('token')
  },
  data: {
    scaleId: 1,
    answerList: [
      { questionId: 1, userAnswer: '2026' },
      { questionId: 2, userAnswer: '春季' },
      { questionId: 3, userAnswer: '2' }
    ]
  },
  success: (res) => {
    // res.data.data 包含测试记录
    console.log('总分：', res.data.data.totalScore);
    console.log('评估结果：', res.data.data.assessmentResult);
  }
});
```

## 🚀 部署步骤

### 1. 导入数据库
```bash
mysql -u root -p ad_assessment < ad_assessment_v2.sql
```

### 2. 添加后端文件
将以下文件添加到后端项目：
- `DynamicQuestionService.java` → `service/`
- `StandardAssessmentService.java` → `service/`
- `StandardAssessmentController.java` → `controller/`
- `ScaleQuestion.java` → `entity/`
- `QuestionOption.java` → `entity/`
- `TestRecord.java` → `entity/`

### 3. 添加依赖（如果没有）
```xml
<!-- Jackson for JSON -->
<dependency>
    <groupId>com.fasterxml.jackson.core</groupId>
    <artifactId>jackson-databind</artifactId>
</dependency>
```

### 4. 重启后端
```bash
mvn spring-boot:run
```

### 5. 测试接口
```bash
# 测试获取题目
curl http://localhost:8081/api/assessment/questions/1

# 查看动态选项是否正确生成
```

## ✅ 优势对比

| 功能 | 旧版本 | 新版本 |
|------|--------|--------|
| 日期题目 | ❌ 选项固定（1-4号） | ✅ 动态生成（当前日期±2天） |
| 评分标准 | ❌ 不符合医学标准 | ✅ 严格按照MMSE/AD8标准 |
| 题目类型 | ❌ 只支持单选 | ✅ 支持5种题型 |
| 维度分析 | ❌ 无 | ✅ 自动统计各维度得分 |
| 答案验证 | ❌ 简单匹配 | ✅ 多种验证方式 |

## 📝 注意事项

1. **操作题评分**：画图、折纸等操作题需要人工评分，目前默认为0分
2. **多选题答案格式**：支持逗号分隔或JSON数组
3. **填空题验证**：支持多个可接受答案（如"广州"、"广州市"）
4. **动态题目缓存**：选项每次请求时动态生成，确保时效性

## 🎓 扩展建议

1. **添加MoCA完整题目**：参考MMSE模式添加30题
2. **支持图片题目**：添加 `image_url` 字段
3. **支持语音题目**：添加 `audio_url` 字段
4. **人工评分功能**：为操作题添加管理员评分接口
5. **历史对比分析**：对比用户多次测试结果，生成趋势图

## 📞 技术支持

如有问题，请检查：
1. 数据库是否正确导入
2. 后端服务是否正常启动
3. 接口返回的数据格式是否正确
4. 前端token是否正确传递

