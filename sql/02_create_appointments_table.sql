USE healthcare_analytics;

CREATE TABLE IF NOT EXISTS appointments (
    record_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    gender CHAR(1),
    scheduled_date DATE,
    appointment_date DATE,
    age SMALLINT UNSIGNED,
    neighbourhood VARCHAR(100),
    scholarship TINYINT UNSIGNED,
    hypertension TINYINT UNSIGNED,
    diabetes TINYINT UNSIGNED,
    alcoholism TINYINT UNSIGNED,
    disability TINYINT UNSIGNED,
    sms_received TINYINT UNSIGNED,
    no_show TINYINT UNSIGNED,
    waiting_days INT UNSIGNED,
    appointment_weekday VARCHAR(10)
);

SHOW TABLES;

DESCRIBE appointments;