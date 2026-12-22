# Healthcare Appointment Intelligence

An end-to-end AI-assisted healthcare analytics project for
understanding appointment no-shows and supporting operational
decision-making.

## Business Objective

Identify patterns associated with missed appointments and
explore opportunities to improve patient attendance.

## Tech Stack

- Python & Pandas
- MySQL
- SQL
- Power BI & DAX
- Claude AI & Model Context Protocol (MCP)
- Git & GitHub

## Project Architecture

Raw CSV → Python Cleaning → MySQL → SQL Reporting Views
→ Power BI Dashboard → AI-Assisted Validation & Insights

## Dataset

- Source: Kaggle Medical Appointment No-Show Dataset
- Location: Brazil, 2016
- Original records: 110,527
- Cleaned records: 110,521
- Invalid records removed: 6

[Dataset Source](https://www.kaggle.com/datasets/joniarroba/noshowappointments)

## Dashboard

![Healthcare Dashboard](dashboards/dashboard.png)

## Key Performance Indicators

| Metric | Value |
|---|---:|
| Total Appointments | 110,521 |
| Attended Appointments | 88,207 |
| Missed Appointments | 22,314 |
| No-Show Rate | 20.19% |
| Attendance Rate | 79.81% |
| Average Waiting Days | 10.18 |

## Key Findings

- Same-day appointments had a 4.65% no-show rate.
- Appointments with 31+ waiting days had a 33% no-show rate.
- Patients aged 18–30 had the highest no-show rate.
- SMS analysis revealed an aggregate reversal across
  comparable waiting-period groups.
- Appointments with waits of 8+ days accounted for
  approximately 57.1% of missed appointments.

## AI Integration

Claude was connected to the Power BI semantic model
through a local, read-only MCP server.

AI was used for:

- DAX query execution
- KPI validation
- Cross-checking reporting tables
- Business insight generation
- Hypothetical impact analysis

All 27 breakdown rows passed consistency checks.
These checks do not independently establish source accuracy.

## Business Impact Scenario

Reducing the no-show rate to 15% could result in
approximately 5,736 additional attended appointments,
assuming constant appointment volume.

This is a hypothetical scenario, not a prediction.

## Data Privacy and Limitations

- Direct patient identifiers were removed.
- Raw and processed datasets are excluded from Git.
- AI access was restricted to aggregate reporting data.
- Findings are observational and do not establish causation.
- Separate aggregate tables limit cross-category filtering.

## Author

Jagadeesh Kumar Malladi

## Dataset Attribution and License

Dataset: Medical Appointment No Shows

Creator: Joni Hoppen / Aquarela Analytics

Source: https://www.kaggle.com/datasets/joniarroba/noshowappointments

License: [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/)

The original dataset was cleaned, anonymized by removing
direct identifiers, transformed, and aggregated for analysis.

Dataset-derived materials are shared under CC BY-NC-SA 4.0.
This project is intended for non-commercial educational
and learning purposes.

The original dataset is not redistributed in this repository.