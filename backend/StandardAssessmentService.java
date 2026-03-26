package com.example.demo.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.example.demo.entity.*;
import com.example.demo.mapper.*;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.*;
import java.util.stream.Collectors;

/**
 * 认知评估服务（标准版）
 * 支持MMSE、MoCA、AD8等标准量表
 */
@Service
public class StandardAssessmentService {

    @Autowired
    private TestScaleMapper testScaleMapper;

    @Autowired
    private ScaleQuestionMapper scaleQuestionMapper;

    @Autowired
    private QuestionOptionMapper questionOptionMapper;

    @Autowired
    private TestRecordMapper testRecordMapper;

    @Autowired
    private UserAnswerRecordMapper userAnswerRecordMapper;

    @Autowired
    private ScaleAssessmentRuleMapper scaleAssessmentRuleMapper;

    @Autowired
    private DynamicQuestionService dynamicQuestionService;

    private final ObjectMapper objectMapper = new ObjectMapper();

    /**
     * 获取量表题目（含动态生成的选项）
     */
    public List<ScaleQuestion> getQuestionsWithOptions(Long scaleId) {
        // 1. 查询所有题目
        LambdaQueryWrapper<ScaleQuestion> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(ScaleQuestion::getScaleId, scaleId)
               .orderByAsc(ScaleQuestion::getSort);
        List<ScaleQuestion> questions = scaleQuestionMapper.selectList(wrapper);

        // 2. 为每个题目加载选项
        for (ScaleQuestion question : questions) {
            if (question.getIsDynamic() != null && question.getIsDynamic() == 1) {
                // 动态题目：生成选项
                List<QuestionOption> options = dynamicQuestionService.generateDynamicOptions(question);
                question.setOptions(options);
            } else if (question.getQuestionType() == 1 || question.getQuestionType() == 2) {
                // 单选/多选题：从数据库加载选项
                LambdaQueryWrapper<QuestionOption> optWrapper = new LambdaQueryWrapper<>();
                optWrapper.eq(QuestionOption::getQuestionId, question.getQuestionId())
                          .orderByAsc(QuestionOption::getSort);
                List<QuestionOption> options = questionOptionMapper.selectList(optWrapper);
                question.setOptions(options);
            }
        }

        return questions;
    }

    /**
     * 提交答题并生成评估报告
     */
    @Transactional(rollbackFor = Exception.class)
    public TestRecord submitAnswer(Long userId, Long scaleId, List<UserAnswerRecord> answerList) {
        // 1. 创建测试记录
        TestRecord record = new TestRecord();
        record.setUserId(userId);
        record.setScaleId(scaleId);
        record.setTestTime(LocalDateTime.now());
        testRecordMapper.insert(record);
        Long recordId = record.getRecordId();

        // 2. 查询所有题目
        LambdaQueryWrapper<ScaleQuestion> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(ScaleQuestion::getScaleId, scaleId);
        List<ScaleQuestion> questions = scaleQuestionMapper.selectList(wrapper);
        Map<Long, ScaleQuestion> questionMap = questions.stream()
            .collect(Collectors.toMap(ScaleQuestion::getQuestionId, q -> q));

        // 3. 计算总分和各维度得分
        int totalScore = 0;
        Map<String, Integer> dimensionScores = new HashMap<>();

        for (UserAnswerRecord answer : answerList) {
            Long questionId = answer.getQuestionId();
            ScaleQuestion question = questionMap.get(questionId);
            
            if (question == null) {
                continue;
            }

            // 判分
            int score = calculateQuestionScore(question, answer.getUserAnswer());
            
            // 保存答题记录
            answer.setRecordId(recordId);
            answer.setGetScore(score);
            answer.setIsCorrect(score > 0 ? 1 : 0);
            answer.setAnswerTime(LocalDateTime.now());
            userAnswerRecordMapper.insert(answer);

            // 累加总分
            totalScore += score;

            // 累加维度得分
            String dimension = question.getDimension();
            if (dimension != null && !dimension.isEmpty()) {
                dimensionScores.put(dimension, dimensionScores.getOrDefault(dimension, 0) + score);
            }
        }

        // 4. 匹配评估规则
        LambdaQueryWrapper<ScaleAssessmentRule> ruleWrapper = new LambdaQueryWrapper<>();
        ruleWrapper.eq(ScaleAssessmentRule::getScaleId, scaleId)
                   .le(ScaleAssessmentRule::getScoreMin, totalScore)
                   .ge(ScaleAssessmentRule::getScoreMax, totalScore);
        ScaleAssessmentRule rule = scaleAssessmentRuleMapper.selectOne(ruleWrapper);

        // 5. 更新测试记录
        record.setTotalScore(totalScore);
        record.setAssessmentLevel(rule != null ? rule.getLevel() : "未知");
        record.setAssessmentResult(rule != null ? rule.getAssessmentContent() : "暂无评估结论");
        record.setSuggestion(rule != null ? rule.getSuggestion() : "");
        
        try {
            record.setDimensionScores(objectMapper.writeValueAsString(dimensionScores));
        } catch (Exception e) {
            e.printStackTrace();
        }
        
        testRecordMapper.updateById(record);

        return record;
    }

    /**
     * 计算单题得分
     */
    private int calculateQuestionScore(ScaleQuestion question, String userAnswer) {
        if (userAnswer == null || userAnswer.trim().isEmpty()) {
            return 0;
        }

        Integer questionType = question.getQuestionType();
        Integer isDynamic = question.getIsDynamic();

        // 1. 动态题目
        if (isDynamic != null && isDynamic == 1) {
            return dynamicQuestionService.validateDynamicAnswer(question, userAnswer) 
                ? question.getScore() : 0;
        }

        // 2. 单选题
        if (questionType == 1) {
            return validateSingleChoice(question.getQuestionId(), userAnswer) 
                ? question.getScore() : 0;
        }

        // 3. 多选题（记忆力题目）
        if (questionType == 2) {
            return validateMultipleChoice(question, userAnswer);
        }

        // 4. 填空题
        if (questionType == 3) {
            return validateFillBlank(question, userAnswer) 
                ? question.getScore() : 0;
        }

        // 5. 操作题（默认需要人工评分，这里暂时返回0）
        if (questionType == 5) {
            return 0; // 需要人工评分
        }

        return 0;
    }

    /**
     * 验证单选题答案
     */
    private boolean validateSingleChoice(Long questionId, String userAnswer) {
        LambdaQueryWrapper<QuestionOption> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(QuestionOption::getQuestionId, questionId)
               .eq(QuestionOption::getIsCorrect, 1);
        QuestionOption correctOption = questionOptionMapper.selectOne(wrapper);
        
        if (correctOption == null) {
            return false;
        }

        // 支持通过 option_id 或 option_value 匹配
        return userAnswer.equals(String.valueOf(correctOption.getOptionId())) ||
               userAnswer.equals(correctOption.getOptionValue());
    }

    /**
     * 验证多选题答案（记忆力题目）
     */
    private int validateMultipleChoice(ScaleQuestion question, String userAnswer) {
        try {
            // 解析正确答案
            List<String> correctAnswers = objectMapper.readValue(
                question.getCorrectAnswer(), 
                List.class
            );

            // 解析用户答案（逗号分隔或JSON数组）
            List<String> userAnswers;
            if (userAnswer.startsWith("[")) {
                userAnswers = objectMapper.readValue(userAnswer, List.class);
            } else {
                userAnswers = Arrays.asList(userAnswer.split(","));
            }

            // 计算得分：每答对一个得1分
            int score = 0;
            for (String answer : userAnswers) {
                if (correctAnswers.contains(answer.trim())) {
                    score++;
                }
            }

            return score;
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    /**
     * 验证填空题答案
     */
    private boolean validateFillBlank(ScaleQuestion question, String userAnswer) {
        try {
            String correctAnswer = question.getCorrectAnswer();
            
            // 如果有验证规则，使用验证规则
            if (question.getValidationRule() != null && !question.getValidationRule().isEmpty()) {
                Map<String, Object> rule = objectMapper.readValue(
                    question.getValidationRule(), 
                    Map.class
                );
                
                List<String> acceptAnswers = (List<String>) rule.get("accept");
                if (acceptAnswers != null) {
                    return acceptAnswers.stream()
                        .anyMatch(ans -> ans.equalsIgnoreCase(userAnswer.trim()));
                }
            }

            // 否则直接比较
            return correctAnswer != null && correctAnswer.equalsIgnoreCase(userAnswer.trim());
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    /**
     * 查询用户测试记录
     */
    public List<TestRecord> getUserRecords(Long userId) {
        LambdaQueryWrapper<TestRecord> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(TestRecord::getUserId, userId)
               .orderByDesc(TestRecord::getTestTime);
        return testRecordMapper.selectList(wrapper);
    }

    /**
     * 查询测试记录详情
     */
    public TestRecord getRecordDetail(Long recordId) {
        TestRecord record = testRecordMapper.selectById(recordId);
        if (record == null) {
            return null;
        }

        // 查询答题详情
        LambdaQueryWrapper<UserAnswerRecord> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(UserAnswerRecord::getRecordId, recordId);
        List<UserAnswerRecord> answers = userAnswerRecordMapper.selectList(wrapper);
        
        // 这里可以扩展：为每个答案加载题目信息
        
        return record;
    }
}

