# Music Festival Management Database

This project was done by students of Cyprus International University (CIU) as a group project for our database course. It is a MySQL database for organising music festivals and concerts: venues and their stages, events, artists and their time slots, customers and tickets, staff, and sponsors. There are 12 tables in total.

## Folders

| Folder | What is inside | Member |
|---|---|---|
| `01_ER_Diagram` | ER diagram (PNG), the original `.erd` design file, screenshots from the ERD tool, table documentation | Member 1 |
| `02_DDL` | `ddl_music_festival.sql`: creates the database and all 12 tables with keys and constraints | Member 2 |
| `03_DML` | `dml_music_festival.sql`: sample data plus the UPDATE and DELETE tests, `view_sample_records.sql`, screenshots | Member 3 |
| `04_Queries` | `queries.sql` with 43 queries, and a PowerPoint with the result of each one | Member 4 |
| `05_Report` | Final report (PDF) and the presentation | Member 5 |

## How to run it

You need MySQL 8 (we used MySQL Workbench).

1. Run `02_DDL/ddl_music_festival.sql`. It drops and recreates `music_festival_db`.
2. Run `03_DML/dml_music_festival.sql` to insert the sample data and run the tests.
3. Run `03_DML/view_sample_records.sql` to see every table, or any query from `04_Queries/queries.sql`.

## Tables

`venues`, `stages`, `events`, `artists`, `performances`, `customers`, `ticket_types`, `tickets`, `staff`, `event_staff`, `sponsors`, `event_sponsors`

`event_staff` and `event_sponsors` are junction tables for the many-to-many links between events and staff, and between events and sponsors.

## Team

This work was done by the following students of Cyprus International University:


| Member | Name | Student ID | Part |
|---|---|---|---|
| 1 | Joud Mohmoud | 22417211 | Database Design & ER Diagram |
| 2 | Tayea Ba Wazir | 22320883 | SQL Table Creation (DDL) |
| 3 | Muqaddis Atau Kolawole | 22201628 | Data Population (DML) |
| 4 | Zhanelya Aubakirova | 22408348 | SQL Queries |
| 5 | Mohammad Alabdullah Ljfae | 22320640 | GitHub, Documentation & Final Report |

All names, emails and companies in the sample data are made up.
