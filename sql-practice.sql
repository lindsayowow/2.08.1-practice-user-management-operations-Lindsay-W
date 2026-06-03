-- Adding users into the table:    
INSERT INTO users (username, firstName, lastName, age) VALUES ('jdoe', 'John', 'Doe', 35);

-- adding multiple users at once:
INSERT INTO users (username, firstName, lastName, age) VALUES ('jdoe', 'John', 'Doe', 30), ('asmith', 'Alice', 'Smith', 44);
INSERT INTO users (username, firstName, lastName, age)
VALUES
 ('asmith', 'Alice', 'Smith', 20),
 ('bdoe', 'Bob', 'Doe', 33),
 ('cjohnson', 'Charlie', 'Johnson', 41),
 ('dlee', 'David', 'Lee', 19),
 ('ejones', 'Eve', 'Jones', 30),
 ('fkim', 'Frank', 'Kim', 15),
 ('gwhite', 'Grace', 'White', 22),
 ('hwang', 'Henry', 'Wang', 19),
 ('ijones', 'Ivy', 'Jones', 50),
 ('jdoe', 'John', 'Doe', 65),
 ('klee', 'Kevin', 'Lee', 62),
 ('lchen', 'Linda', 'Chen', 24),
 ('mlee', 'Michael', 'Lee', 29),
 ('nkim', 'Nancy', 'Kim', 18),
 ('ojohnson', 'Oscar', 'Johnson', 40),
 ('pchen', 'Peter', 'Chen', 55),
 ('qwang', 'Quincy', 'Wang', 28),
 ('rjones', 'Rachel', 'Jones', 37),
 ('slee', 'Sam', 'Lee', 21),
 ('tkim', 'Tina', 'Kim', 26);
 
-- checking what current table looks like, all columns: 
SELECT * FROM users;

-- updating data in a table:
UPDATE users SET firstName = 'Jane', lastName = 'Doe' WHERE username = 'jdoe';

-- updating multiple rows in a table: 
UPDATE users SET firstName = 'Jane' WHERE lastName = 'Doe';

-- checking what current table looks like, all columns: 
SELECT * FROM users;

-- removing users from a table: 
DELETE FROM users WHERE username = 'jdoe';

-- checking what current table looks like, all columns: 
SELECT * FROM users;

-- querying data using SELECT:
SELECT firstName, lastName FROM users WHERE lastName = 'Doe';

-- querying data using SELECT and wildcard: 
SELECT * FROM users;

-- querying data using SELECT and compound conditions: 
SELECT * FROM users WHERE lastName = 'Doe' AND firstName = 'John';

-- querying data using select and OR keyword:
SELECT * FROM users WHERE lastName = 'Doe' OR firstName = 'John';

-- querying data using select and NOT keyword:
SELECT * FROM users WHERE lastName = 'Doe' AND NOT firstName = 'John';

-- using parenthesis to group conditions together:
SELECT * FROM users WHERE lastName = 'Doe' AND (firstName = 'John' OR firstName = 'Jane');

-- using aliases:
SELECT firstName AS First, lastName AS Last FROM users;

-- using calculated fields:
SELECT username, age + 10 AS ageIn10Years FROM users;

-- using string operators:
SELECT concat(firstName, ' ', lastName) AS fullName FROM users;

-- using Order By:
SELECT * FROM users ORDER BY age DESC;

-- sorting using Order By and multiple columns:
SELECT * FROM users ORDER BY lastName ASC, firstName ASC;

-- limiting number of rows returned:
SELECT * FROM users LIMIT 5;

-- using offset:
SELECT * FROM users LIMIT 5 OFFSET 5;

-- paging with limit, offset and order by:
SELECT * FROM users ORDER BY lastName ASC LIMIT 10 OFFSET 20;
