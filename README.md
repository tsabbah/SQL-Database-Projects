# SQL Server Database Projects

A collection of relational database designs built with **SQL Server (T-SQL)**. Each project models a real business case with its own tables, primary keys, foreign keys and constraints.

## Projects

| Project | Tables | What it models |
|---|---:|---|
| [DVLD](DVLD) | Full backup | Driver & Vehicle Licensing Department: people, users, licence applications, tests, licences, detained and international licences (full database backup used by the [DVLD desktop app](https://github.com/tsabbah/DVLD-Project)) |
| [Library](Library) | 11 + 1 view | Books, copies, authors, borrowing, returns, reservations, fines and notifications; a view flags late returns that need a fine |
| [Clinic](Clinic) | 10 | People, patients, doctors, appointments with statuses, medical records, prescriptions, medications and payments |
| [Karate Club](KarateClub) | 10 | Members, coaches, belt ranks, subscriptions, rank tests and payments |
| [Online Store](OnlineStore) | 8 | Products, customers, orders and order items, payments, shipping companies, shipping, reviews and ratings |
| [Car Rental](CarRental) | 5 | Cars, customers, bookings, returns and payments |

## Database design concepts used

- **Normalization:** data split into separate related tables instead of repeating it
- **Primary keys** and **composite primary keys** for many-to-many link tables (for example `AuthorsBook`, `MembersCoach`)
- **Foreign keys** for one-to-many and many-to-many relationships
- **Constraints:** `UNIQUE`, `NOT NULL` and `CHECK` (for example allowed values for a copy's availability status)
- **Views:** `ReturnBooksWithFine` in the library database

## How to run

**Scripts (Library, Clinic, Karate Club, Online Store, Car Rental):** open the `.sql` file in SQL Server Management Studio and run it. Each script creates its database if it does not exist, then creates the tables.

**DVLD:** restore `DVLD/DVLD.bak` in SSMS (*Databases → Restore Database → Device*). The database is named `DVLD`.

## Technologies

SQL Server · T-SQL · SQL Server Management Studio (SSMS)
