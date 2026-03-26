# MMSE 题目图片说明

## 需要的图片

请在此文件夹中添加以下图片：

### 1. watch.jpg（手表图片）
- 用途：MMSE Q18 - "（出示手表图片）这是什么？"
- 要求：清晰的手表图片，最好是简单的指针式手表
- 尺寸建议：500x500px 左右

### 2. pencil.jpg（铅笔图片）
- 用途：MMSE Q19 - "（出示铅笔图片）这是什么？"
- 要求：清晰的铅笔图片，普通的木质铅笔
- 尺寸建议：500x500px 左右

## 临时方案

如果暂时没有图片，可以使用在线图片：

1. 手表图片示例：
   - https://img.icons8.com/color/480/watch.png
   - https://cdn-icons-png.flaticon.com/512/2972/2972185.png

2. 铅笔图片示例：
   - https://img.icons8.com/color/480/pencil.png
   - https://cdn-icons-png.flaticon.com/512/2541/2541988.png

## 使用方法

1. 将图片放入此文件夹
2. 在数据库中执行 `add_question_images.sql` 更新图片路径
3. 或者直接在数据库中更新：

```sql
UPDATE `scale_question` 
SET `validation_rule` = '{"imageUrl":"/images/questions/watch.jpg"}' 
WHERE `question_id` = 18;

UPDATE `scale_question` 
SET `validation_rule` = '{"imageUrl":"/images/questions/pencil.jpg"}' 
WHERE `question_id` = 19;
```

