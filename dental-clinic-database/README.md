# Dental Clinic – Relational Database (Oracle SQL)

The Databases course project (Year 1, University of Bucharest, 2025–2026): the design, implementation and querying of a relational database for a dental clinic in **Oracle SQL**.

The database covers patients, staff (doctors, assistants, receptionists), departments and treatment rooms, appointments and treatments, invoices, and the supply chain for medical products.

## Schema
- **20 tables**: 11 of them get their IDs from sequences.
- **Subtype hierarchies (ISA)**:
  - `ANGAJAT` → `MEDIC`, `ASISTENT`, `RECEPTIONER`
  - `FACTURA` → `FACTURA_CONSULTATIE`, `FACTURA_APROVIZIONARE`
- **Associative tables**:
  - `ARE`: doctor ↔ specialization, with the date it was obtained
  - `INCLUDE`: appointment ↔ treatment
  - `UTILIZEAZA`: treatment ↔ product, with quantity
  - `APROVIZIONEAZA`: a ternary relationship between product, order and supplier
- Primary and foreign keys and `NOT NULL` / `UNIQUE` constraints, normalized to **3NF**. The documentation also covers BCNF, 4NF and 5NF, plus a denormalization example.

| ER diagram | Conceptual diagram |
|---|---|
| ![ER diagram](diagrams/er_diagram.png) | ![Conceptual diagram](diagrams/conceptual_diagram.png) |

## SQL highlights (`sql/02_queries.sql`)
- Correlated subqueries across 3 tables (`EXISTS`)
- `WITH` blocks that compare each department's revenue with the clinic average
- `GROUP BY` / `HAVING` with non-correlated subqueries and subqueries in `FROM`
- `CASE`, `DECODE`, `NVL`, and string and date functions (`INITCAP`, `SUBSTR`, `INSTR`, `MONTHS_BETWEEN`, `NEXT_DAY`, `TO_CHAR`)
- `UPDATE` / `DELETE` statements driven by subqueries
- A complex view, with an example of a DML operation it allows and one it doesn't
- An outer join across 6 tables, relational **division** (`NOT EXISTS` / `NOT EXISTS`) and a **top-N** query
- Query optimization using the rules of relational algebra (before and after)

## Structure
```
sql/01_create_and_insert.sql   sequences, tables, sample data
sql/02_queries.sql             queries, DML, view, optimization
diagrams/                      ER and conceptual diagrams
docs/documentatie.pdf          full documentation (Romanian)
```

## Running it
Run `sql/01_create_and_insert.sql` and then `sql/02_queries.sql` in Oracle Database, for example with SQL Developer.
