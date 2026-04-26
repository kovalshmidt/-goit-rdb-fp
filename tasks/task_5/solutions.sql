--Побудуйте власну функцію.
--Створіть і використайте функцію, що будує такий же атрибут, як і в попередньому завданні: функція має приймати на вхід значення року,
--а повертати різницю в роках між поточною датою та датою, створеною з атрибута року (1996 рік → ‘1996-01-01’).


DROP FUNCTION IF EXISTS YearsDifference;

DELIMITER //

CREATE FUNCTION YearsDifference(input_year INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE date_val DATE;
    DECLARE year_diff INT;
    SET date_val = STR_TO_DATE(CONCAT(input_year, '-01-01'), '%Y-%m-%d');
    SET year_diff = TIMESTAMPDIFF(YEAR, date_val, CURDATE());

    RETURN year_diff;
END //

DELIMITER ;

SELECT Entity, Year, YearsDifference(Year)
FROM infectious_cases;