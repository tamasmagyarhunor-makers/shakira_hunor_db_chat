

_Copy this recipe template to design and create a database table from a specification._

## 1. Extract nouns from the user stories or specification

```
# EXAMPLE USER STORY:
# (analyse only the relevant part - here, the final line).


```
As a garage owner
So that I can see my cars
I want to be able to create new Cars

As a garage owner
So that I can see my cars data
I want my cars to have Make and Model

```
Nouns:

car, make, model
```

## 2. Infer the Table Name and Columns

Put the different nouns in this table. Replace the example with your own nouns.

| Record                | Properties          |
| --------------------- | ------------------- |
| car                   | make, model         |

Name of the table (always plural): `cars`

Column names: `make`, `model`

## 3. Decide the column types

[Here's a full documentation of PostgreSQL data types](https://www.postgresql.org/docs/current/datatype.html).

Most of the time, you'll need either `text`, `int`, `bigint`, `numeric`, or `boolean`. If you're in doubt, do some research or ask your peers.

Remember to **always** have the primary key `id` as a first column. Its type will always be `SERIAL`.

```
# EXAMPLE:

id: SERIAL
make: text
model: text
```

## 4. Write the SQL

```sql
-- EXAMPLE
-- file: cars_table.sql

-- Replace the table name, column names and types.

CREATE TABLE albums (
  id SERIAL PRIMARY KEY,
  make text,
  model text
);
```

## 5. Create the table

```bash
psql shakira_hunor_db_chat < cars_table.sql
```