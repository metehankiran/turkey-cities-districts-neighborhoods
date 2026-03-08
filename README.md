# Turkey Cities / Districts / Neighborhoods Exports

This repository contains MySQL exports for the `turkey_cities_districts_neighborhoods` database.

## Folder Structure

- `dataset/sql/`: Per-table SQL exports (`cities.sql`, `districts.sql`, `neighborhoods.sql`)
- `dataset/csv/`: Per-table CSV exports (`cities.csv`, `districts.csv`, `neighborhoods.csv`)
- `dataset/dump/`: Full database dump (`turkey_cities_districts_neighborhoods_full_dump.sql`)

## Database Structure

- Database name: `turkey_cities_districts_neighborhoods`
- Tables: `cities`, `districts`, `neighborhoods`
- Storage engine: `InnoDB` (all tables)
- Table default charset/collation: `utf8mb4` / `utf8mb4_unicode_ci`

### Relationships

- `districts.city_id` -> `cities.id` (`ON DELETE RESTRICT`, `ON UPDATE CASCADE`)
- `neighborhoods.city_id` -> `cities.id` (`ON DELETE SET NULL`, `ON UPDATE CASCADE`)
- `neighborhoods.district_id` -> `districts.id` (`ON DELETE SET NULL`, `ON UPDATE CASCADE`)

## Table Structures

### `cities`

| Column | Type | Null | Key | Extra |
|---|---|---|---|---|
| `id` | `int unsigned` | NO | PRIMARY | `auto_increment` |
| `city_name` | `varchar(20)` | NO | - | - |

Indexes and constraints:
- `PRIMARY KEY` (`id`)

### `districts`

| Column | Type | Null | Key | Extra |
|---|---|---|---|---|
| `id` | `int unsigned` | NO | PRIMARY | `auto_increment` |
| `city_id` | `int unsigned` | NO | INDEX | - |
| `district_name` | `varchar(20)` | NO | - | - |

Indexes and constraints:
- `PRIMARY KEY` (`id`)
- `KEY districts_city_id_index` (`city_id`)
- `FOREIGN KEY districts_city_id_fk` (`city_id`) references `cities(id)`

### `neighborhoods`

| Column | Type | Null | Key | Extra |
|---|---|---|---|---|
| `id` | `int unsigned` | NO | PRIMARY | `auto_increment` |
| `city_id` | `int unsigned` | YES | INDEX | - |
| `district_id` | `int unsigned` | YES | INDEX | - |
| `neighborhood_name` | `varchar(90)` | NO | - | - |
| `postal_code` | `varchar(5)` | NO | INDEX | - |

Indexes and constraints:
- `PRIMARY KEY` (`id`)
- `KEY neighborhoods_postal_code_index` (`postal_code`)
- `KEY neighborhoods_district_id_index` (`district_id`)
- `KEY neighborhoods_city_id_district_id_index` (`city_id`, `district_id`)
- `FOREIGN KEY neighborhoods_city_id_fk` (`city_id`) references `cities(id)`
- `FOREIGN KEY neighborhoods_district_id_fk` (`district_id`) references `districts(id)`

## Encoding

- All exports were generated with `utf8mb4`.
- Database and tables are defined with `utf8mb4` / `utf8mb4_unicode_ci`.

## Restore Examples

Use your own database credentials.

Restore full dump:

```bash
mysql -u <username> -p < dataset/dump/turkey_cities_districts_neighborhoods_full_dump.sql
```

Restore per-table SQL files:

```bash
mysql -u <username> -p turkey_cities_districts_neighborhoods < dataset/sql/cities.sql
mysql -u <username> -p turkey_cities_districts_neighborhoods < dataset/sql/districts.sql
mysql -u <username> -p turkey_cities_districts_neighborhoods < dataset/sql/neighborhoods.sql
```
