# OJT Batch 1: KIESER MySQL Store Database Activity 2

## The Purpose of the Database
The `ojt_store` is a database that is designed to model a simple e-commerce retail store application. It stores the store's details about customers, product inventory, customer purchase orders, and individual items within each order to accurately track sales transactions and inventory levels of the store.

## The Database Relationships
* **`customers` to `orders`**: One-to-Many relationship (a single customer can place multiple orders, but each order belongs to one customer).

* **`orders` to `order_items`**: One-to-Many relationship (a single order can contain multiple item entries).

* **`products` to `order_items`**: One-to-Many relationship (a single product can be included in many order items across different orders).


## INNER JOIN vs. LEFT JOIN

* **`INNER JOIN`**: Returns only records that have matching values in both joined tables. If a customer has no orders, they will not appear in an `INNER JOIN` query.

* **`LEFT JOIN`**: Returns all records from the left table regardless of whether a matching record exists in the right table. 

If there is no match, `NULL` values are returned for the columns of the right table. This is ideal for finding entities without transactions (e.g., finding customers who have never placed an order).


## How to Execute/Import the SQL File
1. Open the MySQL terminal inside the Docker container:
   ```bash
   docker exec -it local-mysql mysql -u root -p