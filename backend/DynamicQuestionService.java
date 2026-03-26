package com.example.demo.service;

import com.example.demo.entity.ScaleQuestion;
import com.example.demo.entity.QuestionOption;
import org.springframework.stereotype.Service;
import com.fasterxml.jackson.databind.ObjectMapper;

import java.time.LocalDate;
import java.time.format.TextStyle;
import java.util.*;

/**
 * 动态题目生成服务
 * 用于生成日期、时间等动态题目的选项
 */
@Service
public class DynamicQuestionService {

    private final ObjectMapper objectMapper = new ObjectMapper();

    /**
     * 为动态题目生成选项
     */
    public List<QuestionOption> generateDynamicOptions(ScaleQuestion question) {
        if (question.getIsDynamic() == null || question.getIsDynamic() == 0) {
            return Collections.emptyList();
        }

        try {
            Map<String, Object> validationRule = objectMapper.readValue(
                question.getValidationRule(), 
                Map.class
            );
            String type = (String) validationRule.get("type");

            switch (type) {
                case "current_year":
                    return generateYearOptions();
                case "current_season":
                    return generateSeasonOptions();
                case "current_month":
                    return generateMonthOptions();
                case "current_date":
                    return generateDateOptions();
                case "current_weekday":
                    return generateWeekdayOptions();
                default:
                    return Collections.emptyList();
            }
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }

    /**
     * 验证动态题目答案
     */
    public boolean validateDynamicAnswer(ScaleQuestion question, String userAnswer) {
        if (question.getIsDynamic() == null || question.getIsDynamic() == 0) {
            return false;
        }

        try {
            Map<String, Object> validationRule = objectMapper.readValue(
                question.getValidationRule(), 
                Map.class
            );
            String type = (String) validationRule.get("type");

            LocalDate now = LocalDate.now();
            
            switch (type) {
                case "current_year":
                    return String.valueOf(now.getYear()).equals(userAnswer);
                    
                case "current_season":
                    String season = getCurrentSeason(now.getMonthValue());
                    return season.equals(userAnswer);
                    
                case "current_month":
                    return String.valueOf(now.getMonthValue()).equals(userAnswer);
                    
                case "current_date":
                    return String.valueOf(now.getDayOfMonth()).equals(userAnswer);
                    
                case "current_weekday":
                    String weekday = now.getDayOfWeek().getDisplayName(TextStyle.FULL, Locale.CHINA);
                    return weekday.equals(userAnswer);
                    
                default:
                    return false;
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // ==================== 私有方法：生成选项 ====================

    /**
     * 生成年份选项（当前年份±2年）
     */
    private List<QuestionOption> generateYearOptions() {
        List<QuestionOption> options = new ArrayList<>();
        int currentYear = LocalDate.now().getYear();
        
        for (int i = -2; i <= 2; i++) {
            QuestionOption option = new QuestionOption();
            option.setOptionCode(String.valueOf((char)('A' + i + 2)));
            option.setOptionContent(String.valueOf(currentYear + i) + "年");
            option.setOptionValue(String.valueOf(currentYear + i));
            option.setIsCorrect(i == 0 ? 1 : 0);
            option.setSort(i + 2);
            options.add(option);
        }
        
        return options;
    }

    /**
     * 生成季节选项
     */
    private List<QuestionOption> generateSeasonOptions() {
        List<QuestionOption> options = new ArrayList<>();
        String[] seasons = {"春季", "夏季", "秋季", "冬季"};
        String currentSeason = getCurrentSeason(LocalDate.now().getMonthValue());
        
        for (int i = 0; i < seasons.length; i++) {
            QuestionOption option = new QuestionOption();
            option.setOptionCode(String.valueOf((char)('A' + i)));
            option.setOptionContent(seasons[i]);
            option.setOptionValue(seasons[i]);
            option.setIsCorrect(seasons[i].equals(currentSeason) ? 1 : 0);
            option.setSort(i);
            options.add(option);
        }
        
        return options;
    }

    /**
     * 生成月份选项（当前月份±2月）
     */
    private List<QuestionOption> generateMonthOptions() {
        List<QuestionOption> options = new ArrayList<>();
        int currentMonth = LocalDate.now().getMonthValue();
        
        for (int i = -2; i <= 2; i++) {
            int month = currentMonth + i;
            if (month < 1) month += 12;
            if (month > 12) month -= 12;
            
            QuestionOption option = new QuestionOption();
            option.setOptionCode(String.valueOf((char)('A' + i + 2)));
            option.setOptionContent(month + "月");
            option.setOptionValue(String.valueOf(month));
            option.setIsCorrect(month == currentMonth ? 1 : 0);
            option.setSort(i + 2);
            options.add(option);
        }
        
        return options;
    }

    /**
     * 生成日期选项（当前日期±2天）
     */
    private List<QuestionOption> generateDateOptions() {
        List<QuestionOption> options = new ArrayList<>();
        LocalDate now = LocalDate.now();
        int currentDate = now.getDayOfMonth();
        
        for (int i = -2; i <= 2; i++) {
            LocalDate date = now.plusDays(i);
            int day = date.getDayOfMonth();
            
            QuestionOption option = new QuestionOption();
            option.setOptionCode(String.valueOf((char)('A' + i + 2)));
            option.setOptionContent(day + "号");
            option.setOptionValue(String.valueOf(day));
            option.setIsCorrect(day == currentDate ? 1 : 0);
            option.setSort(i + 2);
            options.add(option);
        }
        
        return options;
    }

    /**
     * 生成星期选项
     */
    private List<QuestionOption> generateWeekdayOptions() {
        List<QuestionOption> options = new ArrayList<>();
        String[] weekdays = {"星期一", "星期二", "星期三", "星期四", "星期五", "星期六", "星期日"};
        String currentWeekday = LocalDate.now().getDayOfWeek().getDisplayName(TextStyle.FULL, Locale.CHINA);
        
        for (int i = 0; i < weekdays.length; i++) {
            QuestionOption option = new QuestionOption();
            option.setOptionCode(String.valueOf((char)('A' + i)));
            option.setOptionContent(weekdays[i]);
            option.setOptionValue(weekdays[i]);
            option.setIsCorrect(weekdays[i].equals(currentWeekday) ? 1 : 0);
            option.setSort(i);
            options.add(option);
        }
        
        return options;
    }

    /**
     * 根据月份获取季节
     */
    private String getCurrentSeason(int month) {
        if (month >= 3 && month <= 5) return "春季";
        if (month >= 6 && month <= 8) return "夏季";
        if (month >= 9 && month <= 11) return "秋季";
        return "冬季";
    }
}

