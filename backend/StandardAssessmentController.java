package com.example.demo.controller;

import com.example.demo.common.Result;
import com.example.demo.entity.ScaleQuestion;
import com.example.demo.entity.TestRecord;
import com.example.demo.entity.TestScale;
import com.example.demo.entity.UserAnswerRecord;
import com.example.demo.mapper.TestScaleMapper;
import com.example.demo.service.StandardAssessmentService;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 标准认知评估控制器
 * 支持MMSE、MoCA、AD8等标准量表
 */
@RestController
@RequestMapping("/api/assessment")
@CrossOrigin
public class StandardAssessmentController {

    @Autowired
    private TestScaleMapper testScaleMapper;

    @Autowired
    private StandardAssessmentService assessmentService;

    /**
     * 1. 查询所有量表列表
     */
    @GetMapping("/scales")
    public Result<List<TestScale>> listScales() {
        List<TestScale> scales = testScaleMapper.selectList(null);
        return Result.success(scales);
    }

    /**
     * 2. 根据量表ID查询题目（含选项，支持动态题目）
     */
    @GetMapping("/questions/{scaleId}")
    public Result<List<ScaleQuestion>> getQuestions(@PathVariable Long scaleId) {
        try {
            List<ScaleQuestion> questions = assessmentService.getQuestionsWithOptions(scaleId);
            return Result.success(questions);
        } catch (Exception e) {
            e.printStackTrace();
            return Result.error("获取题目失败：" + e.getMessage());
        }
    }

    /**
     * 3. 提交测试答案（标准评分）
     */
    @PostMapping("/submit")
    public Result<TestRecord> submitAnswer(
            HttpServletRequest request,
            @RequestBody SubmitAnswerDTO dto) {
        try {
            // 1. 获取登录用户ID
            Long userId = (Long) request.getAttribute("userId");
            if (userId == null) {
                return Result.fail("未登录，请先登录");
            }

            // 2. 校验参数
            if (dto.getScaleId() == null || dto.getAnswerList() == null || dto.getAnswerList().isEmpty()) {
                return Result.fail("量表ID和答题数据不能为空");
            }

            // 3. 提交答题并生成评估报告
            TestRecord record = assessmentService.submitAnswer(userId, dto.getScaleId(), dto.getAnswerList());
            
            return Result.success(record);
        } catch (Exception e) {
            e.printStackTrace();
            return Result.error("提交答题失败：" + e.getMessage());
        }
    }

    /**
     * 4. 查询用户测试记录列表
     */
    @GetMapping("/records")
    public Result<List<TestRecord>> getUserRecords(HttpServletRequest request) {
        try {
            Long userId = (Long) request.getAttribute("userId");
            if (userId == null) {
                return Result.fail("未登录，请先登录");
            }

            List<TestRecord> records = assessmentService.getUserRecords(userId);
            return Result.success(records);
        } catch (Exception e) {
            e.printStackTrace();
            return Result.error("查询测试记录失败：" + e.getMessage());
        }
    }

    /**
     * 5. 查询测试记录详情
     */
    @GetMapping("/record/{recordId}")
    public Result<TestRecord> getRecordDetail(@PathVariable Long recordId) {
        try {
            TestRecord record = assessmentService.getRecordDetail(recordId);
            if (record == null) {
                return Result.fail("测试记录不存在");
            }
            return Result.success(record);
        } catch (Exception e) {
            e.printStackTrace();
            return Result.error("查询记录详情失败：" + e.getMessage());
        }
    }

    // ==================== 内部DTO ====================

    /**
     * 提交答题DTO
     */
    @lombok.Data
    public static class SubmitAnswerDTO {
        private Long scaleId; // 量表ID
        private List<UserAnswerRecord> answerList; // 答题列表
    }
}

