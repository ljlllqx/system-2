package com.example.demo.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 测试记录实体（增强版）
 */
@Data
@TableName("test_record")
public class TestRecord {
    
    @TableId(type = IdType.AUTO)
    private Long recordId;
    
    private Long userId;
    
    private Long scaleId;
    
    /**
     * 总分
     */
    private Integer totalScore;
    
    /**
     * 各维度得分(JSON格式)
     * 例如: {"定向力":8,"记忆力":5,"注意力":4}
     */
    private String dimensionScores;
    
    /**
     * 评估等级(正常/轻度/中度/重度)
     */
    private String assessmentLevel;
    
    /**
     * 评估报告
     */
    private String assessmentResult;
    
    /**
     * 建议
     */
    private String suggestion;
    
    /**
     * 测试时间
     */
    private LocalDateTime testTime;
    
    /**
     * 测试时长(秒)
     */
    private Integer testDuration;
}

