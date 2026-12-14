# House Rental Agency Database


## About this project

This is a small database for a house rental agency. It keeps track of the owners, the agents, the houses, the tenants, the leases and the rent payments.

I made it for my DBMS project. I drew the ER diagram first. Then I built the tables in MySQL and wrote 15 queries to test it.

## Files

| File | What is inside |
|---|---|
| house_rental_er_final.drawio | The ER diagram. Open it at app.diagrams.net |
| 01_house_rental_schema.sql | Creates the database, the 7 tables and the sample data |
| 02_house_rental_15_questions.sql | 15 questions with their SQL answers |

## How to run it

1. Open MySQL Workbench.
2. Open and run `01_house_rental_schema.sql`. This builds the database.
3. Open `02_house_rental_15_questions.sql`.
4. Run one query at a time. Select it and press Ctrl+Enter.

## The 7 tables

| Table | What it stores |
|---|---|
| owner | The people who own the houses |
| agent | The agents who look after the houses |
| address | Street, city and zip code of a house |
| house | Bedrooms, type and rent price |
| tenant | The people who rent a house |
| lease | One rental deal: which tenant, which house, rent, start and end date |
| payment | Each rent payment that a tenant makes |

## How the tables connect

| Link | Type | Meaning |
|---|---|---|
| Owner to House | 1:N | One owner can have many houses |
| Agent to House | 1:N | One agent looks after many houses |
| House to Address | 1:1 | One house has exactly one address |
| House to Lease | 1:N | One house can have many leases over time |
| Tenant to Lease | 1:N | One tenant can sign many leases |
| Lease to Payment | 1:N | One lease has many payments |

The lease table sits between tenant and house. So a tenant can rent many houses, and a house can have many tenants over time.

## Some Selected Queries topic's for this project

- Simple SELECT with WHERE, ORDER BY and GROUP BY
- INNER JOIN, LEFT JOIN and RIGHT JOIN
- Subqueries
- Two views
- Two simple procedures
- One index
- One trigger

## Sample data notes

I added a few special rows on purpose, so the joins show something useful:

- One owner has no house.
- Two houses have no lease. They are vacant.
- Two tenants have no lease.
- One lease has no payment yet.

