package com.example.demo.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

/**
 * 题目选项实体（增强版）
 */
@Data
@TableName("question_option")
public class QuestionOption {
    
    @TableId(type = IdType.AUTO)
    private Long optionId;
    
    private Long questionId;
    
    /**
     * 选项代码(A/B/C/D)
     */
    private String optionCode;
    
    /**
     * 选项内容
     */
    private String optionContent;
    
    /**
     * 选项值(用于动态题目)
     */
    private String optionValue;
    
    /**
     * 是否正确答案
     */
    private Integer isCorrect;
    
    private Integer sort;
}

