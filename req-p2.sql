CREATE KEYSPACE ks1 WITH replication = { 'class': 'SimpleStrategy', 'replication_factor': 1};
CREATE KEYSPACE ks2 WITH replication = { 'class': 'SimpleStrategy', 'replication_factor': 2};
CREATE KEYSPACE ks3 WITH replication = { 'class': 'SimpleStrategy', 'replication_factor': 3};

DESCRIBE KEYSPACES;

CREATE TABLE ks1.users (id int PRIMARY KEY, name TEXT);
CREATE TABLE ks2.users (id int PRIMARY KEY, name TEXT);
CREATE TABLE ks3.users (id int PRIMARY KEY, name TEXT);

CONSISTENCY ONE;
INSERT INTO ks1.users (id, name) VALUES (1, 'Oleksii - KS1');    
INSERT INTO ks1.users (id, name) VALUES (2, 'Mykola - KS1');    
INSERT INTO ks1.users (id, name) VALUES (3, 'Ruslan - KS1');
INSERT INTO ks1.users (id, name) VALUES (4, 'Rustam - KS1');
INSERT INTO ks1.users (id, name) VALUES (5, 'Maksim - KS1');

INSERT INTO ks2.users (id, name) VALUES (1, 'Valerii - KS2');
INSERT INTO ks2.users (id, name) VALUES (2, 'Myroslav - KS2');    
INSERT INTO ks2.users (id, name) VALUES (3, 'Dmitro - KS2');    

INSERT INTO ks3.users (id, name) VALUES (1, 'Andrii - KS3');
INSERT INTO ks3.users (id, name) VALUES (2, 'Yurii - KS3');
INSERT INTO ks3.users (id, name) VALUES (3, 'Volodymyr - KS3');
INSERT INTO ks3.users (id, name) VALUES (4, 'Ihor - KS3');
INSERT INTO ks3.users (id, name) VALUES (5, 'For Node3 - from Node1');
INSERT INTO ks3.users (id, name) VALUES (6, 'For Node3 - from Node2');
INSERT INTO ks3.users (id, name) VALUES (7, 'For Node3 - from Node3');
