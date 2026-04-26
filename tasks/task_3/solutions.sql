--3. Проаналізуйте дані:
--Для кожної унікальної комбінації Entity та Code або їх id порахуйте середнє, мінімальне, максимальне значення та суму для атрибута Number_rabies.
--💡 Врахуйте, що атрибут Number_rabies може містити порожні значення ‘’ — вам попередньо необхідно їх відфільтрувати.
--Результат відсортуйте за порахованим середнім значенням у порядку спадання.
--Оберіть тільки 10 рядків для виведення на екран.

SELECT
    Entity,
    Code,
    AVG(CAST(Number_rabies AS DOUBLE)) AS avg_rabies,
    MIN(CAST(Number_rabies AS DOUBLE)) AS min_rabies,
    MAX(CAST(Number_rabies AS DOUBLE)) AS max_rabies,
    SUM(CAST(Number_rabies AS DOUBLE)) AS sum_rabies
FROM infectious_cases
WHERE Number_rabies IS NOT NULL AND Number_rabies <> ''
GROUP BY Entity, Code
ORDER BY avg_rabies DESC
LIMIT 10;