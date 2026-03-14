-- Active: 1773409272276@@127.0.0.1@3306@lchalleng_db
USE challenge1 ;

CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(20) 
);

INSERT INTO categories (id , name) 
VALUES 
(1 , "name A"),
(2 , "name B"),
(3 , "name C"),
(4 , "name D");


ALTER TABLE library_books ADD COLUMN category_id INT ;

ALTER TABLE library_books ADD FOREIGN KEY (category_id) REFERENCES categories(id) ;

UPDATE library_books
SET category_id = 1 
WHERE id IN (1, 5) ;
UPDATE library_books
SET category_id = 2 
WHERE id IN (2, 6) ;

UPDATE library_books
SET category_id = 3 
WHERE id IN (3, 7) ;

UPDATE library_books
SET category_id = 4 
WHERE id IN (4, 8) ;

SELECT categories.name , library_books.title 
FROM library_books INNER JOIN categories ON library_books.category_id = categories.id ;