# Hotel Management Database

A MySQL project for tracking hotel guests, room and venue bookings, and staff cleaning assignments. The six tables contain 75 fictional records. The [22 reporting queries](Hotel_Queries.sql) cover room availability, repeat guests, booking fees and housekeeping.

## Run locally

Use MySQL 8.0.16 or later so the server enforces the CHECK constraints. Both scripts ran successfully on MySQL 8.0.46.

1. Connect to a development server in MySQL Workbench. Use a fresh instance where the Hotel schema does not already exist.
2. Run [Hotel_Create_and_Insert.sql](Hotel_Create_and_Insert.sql) once to create the schema, tables and sample rows.
3. Run [Hotel_Queries.sql](Hotel_Queries.sql) to see all 22 result sets. To run one query, select the Hotel schema first.

## Data model

~~~mermaid
erDiagram
    Guest ||--o{ Booking : makes
    Room |o--o{ Booking : hosts
    Event |o--o{ Booking : concerns
    Staff ||--o{ Clean : receives
    Room ||--o{ Clean : requires
~~~

Each booking belongs to one guest and references either a room or an event. A CHECK constraint rejects bookings with both references or neither. The Clean table uses a composite primary key so the same staff member cannot be assigned to the same room twice.

## Sample results

Query 10 summarises fees by booking type. Query 9 provides the counts.

| Booking type | Bookings | Total fees | Average fee |
| --- | ---: | ---: | ---: |
| Room | 13 | 1,855.00 | 142.69 |
| Venue | 7 | 12,400.00 | 1,771.43 |

Query 21 uses a LEFT JOIN to find guests without bookings. Query 22 includes staff without room assignments. Both cases occur in the sample data.

Room status represents a snapshot. The schema records the booking date and does not model check-in or check-out intervals.
