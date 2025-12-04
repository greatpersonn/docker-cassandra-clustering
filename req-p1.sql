CREATE KEYSPACE shop WITH replication = { 'class': 'SimpleStrategy', 'replication_factor': 1 };

USE shop;

CREATE TABLE items (category text, price decimal, id uuid, name text, producer text, attrs map<text, text>, PRIMARY KEY (category, price, id)) WITH CLUSTERING ORDER BY (price ASC);

CREATE INDEX attrs_values_idx ON items (values(attrs));

DESCRIBE TABLE items;

INSERT INTO items (category, id, name, price, producer, attrs) VALUES ('Phones', uuid(), 'IPhone 15', 42000, 'Apple Cor.', {'color':'White','memory':'256Gb'});

INSERT INTO items (category, id, name, price, producer, attrs) VALUES ('Phones', uuid(), 'IPhone 14', 38000, 'Apple Cor.', {'color':'Black','memory':'256Gb'});

INSERT INTO items (category, id, name, price, producer, attrs) VALUES ('Phones', uuid(), 'Samsung S25', 58000, 'Samsung Kor.', {'color':'White','memory':'256Gb'});

INSERT INTO items (category, id, name, price, producer, attrs) VALUES ('Phones', uuid(), 'IPhone 17 Pro', 60000, 'Apple Cor.', {'color':'Black','memory':'512Gb'});

CREATE MATERIALIZED VIEW items_by_name AS SELECT category, name, price, id, producer, attrs FROM items WHERE category IS NOT NULL AND name IS NOT NULL AND price IS NOT NULL AND id IS NOT NULL PRIMARY KEY (category, name, price, id);

SELECT * FROM items WHERE category='Phones' AND price >= 30000 AND price <= 50000;

SELECT * FROM items WHERE category='Phones' AND price >= 45000 AND price <= 80000;

CREATE MATERIALIZED VIEW items_by_producer_price AS SELECT category, producer, price, id, name, attrs FROM items WHERE category IS NOT NULL AND producer IS NOT NULL AND price IS NOT NULL AND id IS NOT NULL PRIMARY KEY (category, producer, price, id);

SELECT * FROM items_by_producer_price WHERE category='Phones' AND producer='Apple Cor.';

CREATE TABLE orders (customer text, order_time timestamp, order_id uuid, items list<uuid>, total decimal, PRIMARY KEY (customer, order_time, order_id)) WITH CLUSTERING ORDER BY (order_time DESC);

INSERT INTO orders (customer, order_time, order_id, items, total) VALUES ('Sofia', toTimestamp(now()), uuid(), [uuid()], 54000);

INSERT INTO orders (customer, order_time, order_id, items, total) VALUES ('Sofia', toTimestamp(now()), uuid(), [uuid(), uuid(), uuid()], 29000);

INSERT INTO orders (customer, order_time, order_id, items, total) VALUES ('Sofia', toTimestamp(now()), uuid(), [uuid()], 38000);

INSERT INTO orders (customer, order_time, order_id, items, total) VALUES ('Sofia', toTimestamp(now()), uuid(), [uuid(), uuid()], 3500);

SELECT * FROM orders WHERE customer='Sofia';

SELECT total, WRITETIME(total) FROM orders WHERE customer='Sofia' LIMIT 1;





