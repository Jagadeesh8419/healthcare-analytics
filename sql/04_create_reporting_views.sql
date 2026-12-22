USE healthcare_analytics;

CREATE OR REPLACE VIEW vw_overall_kpis AS

SELECT
    COUNT(*) AS total_appointments,
    SUM(CASE WHEN no_show = 0 THEN 1 ELSE 0 END)
        AS attended_appointments,
    SUM(no_show) AS missed_appointments,
    ROUND(AVG(no_show) * 100, 2) AS no_show_rate,
    ROUND((1 - AVG(no_show)) * 100, 2) AS attendance_rate,
    ROUND(AVG(waiting_days), 2) AS avg_waiting_days
FROM appointments;

SELECT * FROM vw_overall_kpis;

-- View 2: Waiting period analysis

CREATE OR REPLACE VIEW vw_waiting_period AS
SELECT
    CASE
        WHEN waiting_days = 0 THEN 'Same Day'
        WHEN waiting_days <= 7 THEN '1-7 Days'
        WHEN waiting_days <= 14 THEN '8-14 Days'
        WHEN waiting_days <= 30 THEN '15-30 Days'
        ELSE '31+ Days'
    END AS waiting_period,
    MIN(waiting_days) AS sort_order,
    COUNT(*) AS total_appointments,
    SUM(no_show) AS missed_appointments,
    ROUND(AVG(no_show) * 100, 2) AS no_show_rate
FROM appointments
GROUP BY waiting_period;


-- View 3: SMS analysis

CREATE OR REPLACE VIEW vw_sms_analysis AS
SELECT
    CASE
        WHEN sms_received = 1 THEN 'SMS Received'
        ELSE 'No SMS Received'
    END AS sms_status,
    COUNT(*) AS total_appointments,
    SUM(no_show) AS missed_appointments,
    ROUND(AVG(no_show) * 100, 2) AS no_show_rate
FROM appointments
GROUP BY sms_received;


-- View 4: SMS and waiting period analysis

CREATE OR REPLACE VIEW vw_sms_waiting AS
SELECT
    CASE
        WHEN waiting_days = 0 THEN 'Same Day'
        WHEN waiting_days <= 7 THEN '1-7 Days'
        WHEN waiting_days <= 14 THEN '8-14 Days'
        WHEN waiting_days <= 30 THEN '15-30 Days'
        ELSE '31+ Days'
    END AS waiting_period,
    CASE
        WHEN sms_received = 1 THEN 'SMS Received'
        ELSE 'No SMS Received'
    END AS sms_status,
    COUNT(*) AS total_appointments,
    SUM(no_show) AS missed_appointments,
    ROUND(AVG(no_show) * 100, 2) AS no_show_rate
FROM appointments
GROUP BY waiting_period, sms_status;


-- View 5: Age group analysis

CREATE OR REPLACE VIEW vw_age_analysis AS
SELECT
    CASE
        WHEN age < 18 THEN '0-17'
        WHEN age <= 30 THEN '18-30'
        WHEN age <= 45 THEN '31-45'
        WHEN age <= 60 THEN '46-60'
        ELSE '61+'
    END AS age_group,
    MIN(age) AS sort_order,
    COUNT(*) AS total_appointments,
    SUM(no_show) AS missed_appointments,
    ROUND(AVG(no_show) * 100, 2) AS no_show_rate
FROM appointments
GROUP BY age_group;


-- View 6: Weekday analysis

CREATE OR REPLACE VIEW vw_weekday_analysis AS
SELECT
    appointment_weekday AS weekday,
    FIELD(
        appointment_weekday,
        'Monday', 'Tuesday', 'Wednesday',
        'Thursday', 'Friday', 'Saturday', 'Sunday'
    ) AS sort_order,
    COUNT(*) AS total_appointments,
    SUM(no_show) AS missed_appointments,
    ROUND(AVG(no_show) * 100, 2) AS no_show_rate
FROM appointments
GROUP BY appointment_weekday;


-- Verify all reporting views

SHOW FULL TABLES
WHERE Table_type = 'VIEW';
