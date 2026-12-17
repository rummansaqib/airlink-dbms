# AirLink DBMS — Airline Management System

**Live demo:** https://rummansaqib.github.io/airlink-dbms/  
**Tech:** SQL · MySQL · SQLite

A relational database for an airline: airports, aircraft, flights, passengers and bookings, with seat uniqueness per flight and a view of seats sold and remaining.

## Features

- Schema with foreign keys and CHECK constraints (no duplicate seats, origin ≠ destination)
- `flight_load` view for seats sold and remaining
- Queries for schedules, passenger manifests, revenue, frequent flyers and occupancy
- Live demo lets you book and cancel seats against the real schema

## Run it

```bash
sqlite3 airlink.db < sql/schema.sql
sqlite3 airlink.db < sql/seed.sql
sqlite3 airlink.db < sql/queries.sql
```
Or import the files into MySQL with phpMyAdmin.

## Files

- `sql/schema.sql`, `sql/seed.sql`, `sql/queries.sql`
- `index.html` — browser SQL playground

---

Built by **Rumman Saqib** — AI / ML & automation engineer · [rummansaqib.com](https://rummansaqib.com) · [LinkedIn](https://www.linkedin.com/in/rumman-saqib)
