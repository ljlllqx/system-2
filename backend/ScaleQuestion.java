package com.example.demo.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;
import java.util.List;

/**
 * 量表题目实体（增强版）
 */
@Data
@TableName("scale_question")
public class ScaleQuestion {
    
    @TableId(type = IdType.AUTO)
    private Long questionId;
    
    private Long scaleId;
    
    private String questionCode;
    
    private String questionContent;
    
    /**
     * 题型: 
     * 1-单选 
     * 2-多选 
     * 3-填空 
     * 4-动态单选（日期、时间等）
     * 5-操作题
     */
    private Integer questionType;
    
    /**
     * 答案类型: date/time/number/text/option
     */
    private String answerType;
    
    /**
     * 正确答案(JSON格式)
     */
    private String correctAnswer;
    
    private Integer score;
    
    /**
     * 认知维度(定向力/记忆力/注意力等)
     */
    private String dimension;
    
    private Integer sort;
    
    /**
     * 是否动态题目(0-否 1-是)
     */
    private Integer isDynamic;
    
    /**
     * 验证规则(JSON格式)
     */
    private String validationRule;
    
    /**
     * 题目选项（不存数据库，查询时动态加载）
     */
    @TableField(exist = false)
    private List<QuestionOption> options;
}

