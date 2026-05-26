# OLIST E-Commerce SQL Analysis

The goal of this project is to get refresh my SQL skills and get better at it. The OLIST dataset is a Brazilian marketplace (similar to Amazon or Ebay) that is publicly available on Kaggle, and it has enough tables and relationships to make the queries genuinely interesting, and enough rows that performance starts to matter. The goal wasn't just to get answers from the data. It was to work through increasingly complex SQL patterns, understand why they work and then build up a set of techniques I would actually use again.

---

## What is the project for 

The analytical questions here are the kind you'd actually ask about an e-commerce business like revenue trends, geographic performance, customer behaviour, product categories and delivery quality. Each section follows a similar pattern of writing a query, visualising the result and then working out what it means.

---

## What's in the project

**[`sql_practice_notebook.ipynb`](sql_practice_notebook.ipynb)** is the main analysis. It covers revenue growth, geographic performance, customer behaviour, product categories, delivery vs satisfaction, seller performance, RFM segmentation, and cohort retention.

**[`practice_queries.sql`](practice_queries.sql)** is the rough full SQL working file. Includes the things that didn't make it into the notebook and first attempts that were wrong before I figured out what the problem was.

**[`scripts/`](scripts/)** contains the schema (`init.sql`) and data loader (`load_data.sql`). The loader uses `COPY` from the CSV files in `Data/`.

---

## Schema

11 tables. `customers`, `sellers`, and `products` are the core entities. `orders` is the central fact table. `order_items`, `order_payments`, and `order_reviews` carry the transaction detail. `marketing_qualified_leads` and `closed_deals` cover the upstream sales funnel.

![Schema diagram](schema_diagram.png)

---

## How to run it

This is a dev setup containing hardcoded credentials, single node Postgres and no production hardening.

**Prerequisites:** Docker Desktop. Python 3.10+ if you want the notebook or charts.

### Makefile shortcuts

```bash
make start    # docker-compose up -d
make stop     # docker-compose down
make psql     # interactive psql
make logs     # tail container logs
make clean    # remove containers and volume (deletes data)
```

### Run the notebook

```bash
pip install -r notebook_requirements.txt
jupyter lab sql_practice_notebook.ipynb
```

### Connection details

| Field    | Value     |
|----------|-----------|
| Host     | localhost |
| Port     | 5432      |
| User     | postgres  |
| Password | postgres  |
| Database | olist_db  |

If port 5432 is taken locally, change the host port in `docker-compose.yml` to `5433:5432`.

---

## Repository layout

```
project_04/
├── README.md
├── practice_queries.sql           <- full working area for SQL queries
├── sql_practice_notebook.ipynb    <- analysis + charts
├── schema_diagram.png
├── docker-compose.yml
├── Makefile
├── notebook_requirements.txt
├── scripts/
│   ├── init.sql                   <- schema + indexes
│   └── load_data.sql              <- COPY commands
└── data/                          <- OLIST CSVs (downloaded separately)
```

---

## Data source

The OLIST dataset is published under the [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/) licence on Kaggle. The CSVs are not included in this repository. See the [Kaggle page](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) to download them.
