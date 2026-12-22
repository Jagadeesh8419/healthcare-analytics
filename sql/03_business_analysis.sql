USE healthcare_analytics;

-- Query 1: Overall appointment performance

SELECT
    COUNT(*) AS total_appointments,
    SUM(CASE WHEN no_show = 0 THEN 1 ELSE 0 END)
        AS attended_appointments,
    SUM(no_show) AS missed_appointments,
    ROUND(AVG(no_show) * 100, 2) AS no_show_rate,
    ROUND((1 - AVG(no_show)) * 100, 2) AS attendance_rate,
    ROUND(AVG(waiting_days), 2) AS avg_waiting_days
FROM appointments;

-- Query 2: No-show rate by waiting period

SELECT
    CASE
        WHEN waiting_days = 0 THEN 'Same Day'
        WHEN waiting_days <= 7 THEN '1-7 Days'
        WHEN waiting_days <= 14 THEN '8-14 Days'
        WHEN waiting_days <= 30 THEN '15-30 Days'
        ELSE '31+ Days'
    END AS waiting_period,

    COUNT(*) AS total_appointments,
    SUM(no_show) AS missed_appointments,
    ROUND(AVG(no_show) * 100, 2) AS no_show_rate

FROM appointments
GROUP BY waiting_period
ORDER BY MIN(waiting_days);

-- Query 3: SMS reminders and appointment attendance

SELECT
    CASE
        WHEN sms_received = 1 THEN 'SMS Received'
        ELSE 'No SMS Received'
    END AS sms_status,

    COUNT(*) AS total_appointments,
    SUM(no_show) AS missed_appointments,
    ROUND(AVG(no_show) * 100, 2) AS no_show_rate,
    ROUND((1 - AVG(no_show)) * 100, 2) AS attendance_rate

FROM appointments
GROUP BY sms_received;

-- Query 4: SMS analysis by waiting period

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
GROUP BY waiting_period, sms_status
ORDER BY MIN(waiting_days), sms_status;

-- Query 5: No-show rate by age group

SELECT
    CASE
        WHEN age < 18 THEN '0-17'
        WHEN age <= 30 THEN '18-30'
        WHEN age <= 45 THEN '31-45'
        WHEN age <= 60 THEN '46-60'
        ELSE '61+'
    END AS age_group,

    COUNT(*) AS total_appointments,
    SUM(no_show) AS missed_appointments,
    ROUND(AVG(no_show) * 100, 2) AS no_show_rate

FROM appointments
GROUP BY age_group
ORDER BY MIN(age);

-- Query 6: No-show rate by weekday

SELECT
    appointment_weekday AS weekday,
    COUNT(*) AS total_appointments,
    SUM(no_show) AS missed_appointments,
    ROUND(AVG(no_show) * 100, 2) AS no_show_rate

FROM appointments
GROUP BY appointment_weekday
ORDER BY FIELD(
    appointment_weekday,
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday'
);