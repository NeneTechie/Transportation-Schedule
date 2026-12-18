# Intercity Bus Transportation Schedule Analysis

An exploratory SQL and Power BI project examining trip frequency, operator activity, route usage and bus-stop patterns across a sample intercity transportation schedule.

![Transportation schedule Power BI dashboard](Power%20Bi%20Picture%20%20and%20File/Power%20BI.png)

## Project Overview

Transportation operators need clear information about how trips are distributed across operators, routes and stops. This project uses a 200-record schedule dataset to explore those patterns and demonstrate how SQL queries can support an interactive Power BI report.

The analysis focuses on descriptive operational questions. The dataset does not contain passenger counts, fares, vehicle capacity, service delays or verified journey durations, so the project does not claim to measure profitability, demand or punctuality.

## Business Questions

- How many trips are recorded for each operator?
- Which route labels have the highest trip frequency?
- Which origin–destination pairs occur most often?
- How are trips distributed across dates and bus stops?
- What are the average departure clock times by operator?
- How many distinct route labels does each operator serve?

## Tools and Technologies

- **MySQL** – querying, grouping, aggregation and ranking.
- **Power BI** – dashboard development and visual exploration.
- **CSV / Excel** – dataset storage and preparation.

## Dataset Overview

The supplied CSV contains **200 trip records** and the following fields:

| Field | Description |
|---|---|
| `trip_id` | Unique trip identifier |
| `route` | Route label |
| `operator` | Bus operator |
| `origin`, `destination` | Trip origin and destination |
| `bus_stop` | Recorded stop or terminal |
| `departure_time`, `arrival_time` | Scheduled clock times |
| `trip_date` | Recorded trip date |

The records cover **1 June to 1 July 2024**. The dataset contains four operators, four route labels and six bus-stop/terminal labels.

## Findings from the Supplied Dataset

The following figures were calculated directly from the CSV file:

| Measure | Finding |
|---|---:|
| Total trips | 200 |
| Operators | 4 |
| Route labels | 4 |
| Bus-stop / terminal labels | 6 |
| Highest-frequency route label | Route D — 57 trips |
| Highest operator trip count | CityRide and QuickMove — 54 each |
| MetroTrans trips | 45 |
| Most frequent origin–destination pair | Port Harcourt → Kano — 16 trips |

### Operator trip distribution

- CityRide: 54 trips
- QuickMove: 54 trips
- GreenLine: 47 trips
- MetroTrans: 45 trips

CityRide and QuickMove have the highest trip counts in this sample. This is a measure of recorded trip frequency only; it does not establish that either operator has better service quality or operational performance.

### Route usage

Route D has the highest recorded frequency, with 57 trips. Route B has 50, Route C has 48 and Route A has 45.

### Origin–destination patterns

Port Harcourt to Kano is the most frequently recorded origin–destination pair, appearing 16 times. This may be useful for further route-level scheduling review, but the dataset does not include passenger demand or seat occupancy.

## SQL Analysis

The SQL script is available in [SQL Queries/Project.sql](SQL%20Queries/Project.sql). It includes queries for:

1. Inspecting the imported schedule table.
2. Filtering trips by operator.
3. Counting trips by operator.
4. Comparing trip frequency by route.
5. Identifying frequent origin–destination pairs.
6. Filtering trips from Abuja to Lagos.
7. Comparing earliest departure and latest arrival clock times by route.
8. Counting trips by date.
9. Calculating average departure clock time by operator.
10. Ranking operators by trip count.
11. Counting distinct route labels served by each operator.
12. Comparing bus-stop and terminal usage.

The queries use aggregation, filtering, sorting, distinct counts and the `RANK()` window function.

## Power BI Dashboard

The Power BI report provides a visual view of the transportation schedule. The dashboard image above is the screenshot stored in this repository.

- [View or download the Power BI report (.pbix)](Power%20Bi%20Picture%20%20and%20File/Transportation_sch.%20Power%20BI.pbix)
- [View the dashboard screenshot](Power%20Bi%20Picture%20%20and%20File/Power%20BI.png)

## Recommendations and Further Analysis

Based on the descriptive results in the dataset:

- **Review operator allocation:** CityRide and QuickMove have the highest trip counts. An operator-level review could assess whether schedules and resources are distributed appropriately.
- **Review Route D frequency:** Route D records the most trips. Additional operational context would be needed before changing its schedule.
- **Investigate frequently recorded corridors:** Port Harcourt–Kano appears most often in the sample. Passenger volumes and seat occupancy would help determine whether this reflects actual demand.
- **Improve scheduling data:** Store full departure and arrival timestamps, including dates, to support reliable journey-duration and overnight-trip analysis.
- **Add operational measures:** Passenger counts, cancellations, delays, fares, vehicle capacity and actual arrival times would enable deeper service-performance analysis.

## Data Limitations

- The dataset contains 200 records and should be treated as a sample for analysis, not as a complete representation of a real transport network.
- Departure and arrival fields contain clock times without a separate arrival date. Journey duration, overnight travel and punctuality cannot therefore be established reliably from these fields alone.
- The dataset has no state or region field. The earlier SQL approach that added a `destination_2` column and assigned the same value to every row was removed because it did not support a valid same-state journey analysis.
- Trip counts do not measure passenger demand, service quality, profitability or operator efficiency.
- The CSV dates are written in M/D/YYYY format. When importing into MySQL, ensure `trip_date` is converted to a DATE column before running date-based queries. The SQL file includes a commented conversion example for a text-import scenario.

## Project Files

| File | Description |
|---|---|
| [Dataset](transportation_schedule.csv) | Source transportation schedule data |
| [SQL analysis](SQL%20Queries/Project.sql) | MySQL analysis queries |
| [Power BI report](Power%20Bi%20Picture%20%20and%20File/Transportation_sch.%20Power%20BI.pbix) | Editable Power BI report |
| [Dashboard image](Power%20Bi%20Picture%20%20and%20File/Power%20BI.png) | Existing dashboard screenshot |
| [PowerPoint presentation](Intercity%20Bus%20Transportation%20Schedule%20Analysis.pptx) | Project presentation |
| [Project document](Transportation_Project.docx) | Supporting project document |

## How to Reproduce the Analysis

1. Download the CSV dataset from this repository.
2. Import it into MySQL Workbench as `transportation_schedule`.
3. Confirm that the column names and data types match the SQL script. In particular, set `trip_date` to DATE and the time fields to TIME.
4. Open and run the queries in [Project.sql](SQL%20Queries/Project.sql).
5. Open the Power BI report to explore the dashboard.

## Skills Demonstrated

SQL querying • Data aggregation • Data validation • Exploratory data analysis • Power BI reporting • Data visualization • Business interpretation

## Author

**Nene Perpetual Okogo**  
Data Analyst | Analytics Trainer | Data Consultant  
Abuja, Nigeria  
[GitHub Profile](https://github.com/NeneTechie)
