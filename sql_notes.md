# My SQL class notes

## basics

- db = collection of related data (eg sakila)
- dbms = s/w that manages db -> mysql, postgres
- workbench NOT dbms, just a tool to see mysql
- go inside db -> eg USE sakila;
- other db w/o switching -> eg SELECT \* FROM sakila.film;
- see whats there -> eg SHOW TABLES; DESCRIBE film;
- table names singular!! (film not films)
- ddl -> structure eg CREATE TABLE ..., DROP TABLE t;
- dml -> data eg INSERT, UPDATE, DELETE
- dql -> eg SELECT \* FROM film;
- dcl -> grant/revoke, tcl -> commit/rollback

## create table + constraints

- each col -> name, type, rule. no comma after last col!!
- eg CREATE TABLE IF NOT EXISTS student (id INT PRIMARY KEY, name VARCHAR(50) NOT NULL);
- int = numbers, varchar(50) = text max 50
- pk -> unique + not null, 1 per table
- not null -> cant be empty eg name VARCHAR(50) NOT NULL
- unique -> no dupes eg email VARCHAR(100) UNIQUE
- check -> condition eg age INT CHECK (age >= 18)
- default -> auto value eg city VARCHAR(30) DEFAULT ‘USA’
- alter -> eg ALTER TABLE student ADD email VARCHAR(100);
- insert -> eg INSERT INTO student (id, name) VALUES (1,’ravi’), (2,’anu’);
- update -> eg UPDATE student SET name = ‘ravi k’ WHERE id = 1;
- delete -> eg DELETE FROM student WHERE id = 1;
- imp -> always WHERE in update/delete!! use pk

## foreign key + deleting

- fk -> eg FOREIGN KEY (teacher\_id) REFERENCES teacher(teacher\_id)
- parent = has pk, child = points to it
- cant insert child w/o parent, cant delete parent if child there
- reassign child -> eg UPDATE class SET teacher\_id = 4 WHERE teacher\_id = 3;
- delete child first -> eg DELETE FROM class WHERE teacher\_id = 2; then delete teacher
- cascade -> eg ... REFERENCES author(author\_id) ON DELETE CASCADE (child auto deleted)
- set null -> eg ... REFERENCES customer2(customer\_id) ON DELETE SET NULL (child stays)
- soft delete -> eg UPDATE customer2 SET is\_active = FALSE WHERE customer\_id = 2;
- delete -> some rows eg DELETE FROM t WHERE id = 1;
- truncate -> all rows, table stays eg TRUNCATE TABLE t;
- drop -> table gone eg DROP TABLE t;
- atomicity -> 1 stmt all or nothing

## filtering (where)

- where -> col + operator + value eg SELECT \* FROM film WHERE rating = ‘PG’;
- % = any chars, \_ = 1 char
  - starts -> eg WHERE title LIKE ‘A%’
  - ends -> eg WHERE title LIKE ‘%man’
  - contains -> eg WHERE title LIKE ‘%love%’
  - 2nd letter -> eg WHERE first\_name LIKE ‘\_a%’
- or -> full condition both sides eg WHERE rating = ‘PG’ OR rating = ‘G’ (not = ‘PG’ OR ‘G’ !!)
- in -> eg WHERE rating IN (‘PG’,’G’)
- and runs first -> brackets eg WHERE (rating='PG' OR rating='G') AND length > 120
- not -> eg WHERE rating != ‘R’
- between -> both ends in eg WHERE amount BETWEEN 5 AND 7
- null -> eg WHERE return\_date IS NULL (never = null)
- distinct -> eg SELECT DISTINCT rating FROM film;
- sort + top -> eg ORDER BY rental\_rate DESC, length DESC LIMIT 5; (2 cols = comma)

## group by + having

- aggregate -> count, sum, avg, max, min eg SELECT COUNT(\*) FROM film;
- count(\*) all rows, count(col) skips null eg SELECT COUNT(\*), COUNT(return\_date) FROM rental;
- group by -> per / each eg SELECT rating, COUNT(\*) FROM film GROUP BY rating;
- select -> group col + aggregate only
- where -> rows, before group, no count/sum
- having -> groups, after group eg ... GROUP BY rating HAVING COUNT(\*) > 200;
- full eg -> SELECT customer\_id, COUNT(\*) AS total FROM rental WHERE return\_date IS NULL GROUP BY customer\_id HAVING COUNT(\*) >= 2 ORDER BY total DESC;
- order it runs -> from -> where -> group by -> having -> select -> order by -> limit
- alias -> eg COUNT(\*) AS total -> ok in order by, NOT in where
- 2 or more = >=, more than = >

## joins

- join -> combine tables on common col (on)
- customer\_id -> pk in customer, fk in payment. fk = rule, join = combines
- inner -> only matches eg SELECT c.first\_name, p.amount FROM payment p INNER JOIN customer c ON p.customer\_id = c.customer\_id;
- left -> all left + matches eg SELECT c.first\_name, r.rental\_id FROM customer c LEFT JOIN rental r ON c.customer\_id = r.customer\_id;
- right -> flipped left (rare) eg FROM rental r RIGHT JOIN customer c ON r.customer\_id = c.customer\_id
- full outer -> all both eg FROM customer c FULL OUTER JOIN rental r ON ... (mysql no -> left join UNION right join)
- cross -> every combo, no on eg SELECT \* FROM colors CROSS JOIN sizes;
- self -> eg SELECT e.name, m.name FROM employee e JOIN employee m ON e.manager\_id = m.employee\_id;
- find missing -> eg SELECT f.title FROM film f LEFT JOIN inventory i ON f.film\_id = i.film\_id WHERE i.inventory\_id IS NULL; (check RIGHT side!!)
- 1 to many -> fk on many side, many to many -> middle table (film\_actor)

## dates + remember

- date(), year(), month() eg SELECT YEAR(payment\_date) FROM payment;
- per day -> eg SELECT DATE(payment\_date), SUM(amount) FROM payment GROUP BY DATE(payment\_date);
- desc when q says highest / most
- empty result doesnt mean query wrong -> check data
