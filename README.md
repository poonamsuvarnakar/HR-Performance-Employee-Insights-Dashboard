# HR Performance & Employee Insights

An interactive Power BI project exploring workforce demographics, recruitment sources, employment status, employee exits and individual employee profiles to support data-driven HR decision-making.

## 📌 Project Overview

This project transforms an HR dataset containing **311 unique employees and 36 attributes** into a two-page interactive report. The project provides a consolidated view of workforce composition and a detailed employee-level view for HR analysis.

## 🎯 Business Objectives

- Understand workforce composition across departments and demographic groups.
- Identify the recruitment channels contributing the most employees.
- Analyse employment status and reasons for employee exits.
- Explore individual employee profiles, salaries and performance ratings.
- Enable department-level filtering and interactive HR reporting.

## 🛠️ Tools & Technologies

- **Microsoft Power BI Desktop:** Interactive reporting and visualisation
- **CSV:** Source dataset
- **Power BI filters and slicers:** Department and employee-level exploration
- **Custom dashboard backgrounds:** Consistent report layout and visual design

## 📂 Dataset

The `HRDataset.csv` file contains 311 employee records and 36 columns, including:

| Category | Attributes |
|---|---|
| Employee demographics | Employee ID, gender, marital status, race, date of birth |
| Employment | Department, position, manager, hire date, employment status |
| Compensation | Salary |
| Recruitment | Recruitment source |
| Performance | Performance score, engagement, satisfaction |
| Retention and attendance | Termination date, termination reason, absences, days late |

Some available dataset attributes, such as engagement and attendance, are not visualised in the current report.

## 📊 Dashboard Overview

### Page 1 – Workforce Overview

- Gender distribution
- Marital status distribution
- Recruitment source analysis
- Employee termination reasons
- Racial diversity distribution
- Employment status breakdown
- Interactive department slicer

### Page 2 – Employee Details

An employee-level profile displaying employee name, date of birth, gender, marital status, position, manager, hire date, salary and performance score. Department and employee-name slicers enable individual profile exploration. Select one employee to interpret the profile cards correctly.

## 🔍 Key Findings

The following figures are calculated from the supplied CSV dataset, without report filters.

| Metric | Result |
|---|---:|
| Total employees in dataset | 311 |
| Active employees | 207 |
| Voluntarily terminated | 88 |
| Terminated for cause | 16 |
| Share of records marked terminated | 33.44% |
| Female employees | 176 (56.59%) |
| Male employees | 135 (43.41%) |
| Largest department | Production (209 employees) |
| Leading recruitment source | Indeed (87 employees) |
| Second-largest recruitment source | LinkedIn (76 employees) |

- Production represents 67.20% of all employee records.
- Indeed and LinkedIn together account for 52.41% of employee records.
- Another position (20), dissatisfaction (14, recorded as `unhappy`) and more money (11) are the three most frequent recorded termination reasons among terminated employees.
- The terminated share is a dataset-level proportion, not an annual attrition rate. Recruitment counts indicate hiring volume, not cost-effectiveness or quality of hire.

## 💡 Business Recommendations

- Investigate exit patterns and compensation competitiveness to inform retention initiatives.
- Evaluate recruitment channels using hiring volume alongside cost, retention and performance data.
- Monitor department-level workforce composition and staffing needs.
- Extend the dashboard with time-based attrition, engagement, satisfaction and absenteeism metrics.

## 📁 Project Structure

```text
HR-Performance-Employee-Insights/
├── Hr_dashboard.pbix
├── HRDataset.csv
├── bg_image.webp
├── Employee Details.webp
└── README.md
```

## 🚀 How to Run This Project

1. Download or clone the repository.
2. Open `Hr_dashboard.pbix` in Microsoft Power BI Desktop.
3. If the data source path needs updating, open **Transform data > Data source settings** and point it to the downloaded `HRDataset.csv`.
4. Refresh the report if necessary.
5. Explore both report pages using the department and employee slicers.

## 🔒 Data Privacy

The source contains employee names, dates of birth and salaries. Confirm that the dataset is authorised for public distribution or anonymise personal information in both the CSV and Power BI model before publishing. This project is presented as an educational portfolio case study.

## 📈 Conclusion

HR Performance & Employee Insights demonstrates how interactive HR reporting can turn employee records into actionable workforce insights. The report supports demographic analysis, recruitment channel exploration, employee exit analysis and individual profile reporting through a unified Power BI interface.

## Author
Poonam Suvarnakar

