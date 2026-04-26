--2. Нормалізуйте таблицю infectious_cases до 3ї нормальної форми. Збережіть у цій же схемі дві таблиці з нормалізованими даними.

-- By changing the data type to proper values:
CREATE TABLE countries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    entity VARCHAR(255) UNIQUE NOT NULL,
    code VARCHAR(10)
);


CREATE TABLE cases_data (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_id INT,
    year INT DEFAULT NULL,
    number_yaws TEXT,
    polio_cases INT DEFAULT NULL,
    cases_guinea_worm INT,
    number_rabies DECIMAL(15,4),
    number_malaria DECIMAL(15,4),
    number_hiv DECIMAL(15,4),
    number_tuberculosis DECIMAL(15,4),
    number_smallpox DECIMAL(15,4),
    number_cholera_cases INT,
    FOREIGN KEY (country_id) REFERENCES countries(id)
);

-- Without changing the data type
CREATE TABLE countries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    entity TEXT,
    code TEXT
);

CREATE TABLE cases_data (
    id INT AUTO_INCREMENT PRIMARY KEY,
    country_id INT,
    year INT DEFAULT NULL,
    number_yaws TEXT,
    polio_cases INT DEFAULT NULL,
    cases_guinea_worm INT DEFAULT NULL,
    number_rabies TEXT,
    number_malaria TEXT,
    number_hiv TEXT,
    number_tuberculosis TEXT,
    number_smallpox TEXT,
    number_cholera_cases TEXT,
    FOREIGN KEY (country_id) REFERENCES countries(id)
);