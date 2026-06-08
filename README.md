# Driving School Reservation System

Relational database project for managing driving lesson bookings, instructors, students, and vehicles. Designed in 3NF (Third Normal Form).

## 📅 Database Schema

![Schema](docs/schema.png)

## 🗂️ Tables
| Table | Description |
|---|---|
| `INSTRUCTOR` | Instructor personal data and contact info |
| `SCHEDULE` | Available time slots per instructor |
| `STUDENT` | Student data including PKK number and hours limit |
| `VEHICLE` | Fleet information including inspection dates |
| `BOOKING` | Lesson reservations linking student, slot, and vehicle |

## 💾 Files

| File | Description |
|---|---|
| `01_schema.sql` | Table definitions (DDL) |
| `02_seed_data.sql` | Sample data |
| `03_views.sql` | Analytical views |
| `04_queries.sql` | Query examples: projection, selection, aggregation, subqueries |

## 💻 How to Run

Run scripts in order: `01` → `02` → `03` → `04`.

## 🔨 Tools

Oracle SQL · dbdiagram.io
