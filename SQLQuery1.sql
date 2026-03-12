create database library_db

use library_db

create table library_books(
id int identity(1,1)primary key, 
title varchar (150) not null,
author varchar (100),
published_year int,
status varchar(20) check(status in( 'available' ,'borrowed', 'lost'))  DEFAULT 'available',
price decimal( 5 ,2)
);

insert into library_books (title,author,published_year,status,price)
values ('mastering php', 'ahmed mansouri', 2024,'available',110),
       ('le petite prince', 'antoin', 1950 , 'lost' , 85),
	   ('avocad', 'jamal', 1999, 'lost' , 185),
	   ('lla vie', 'antoin', 1989, 'borrowed' , 300),
	   ('brain', 'younes', 2015, 'lost' , null),
	   ('dicipline', 'meriem', 2003, 'available' , 90);

	   /*drop table library_books;*/

	   /*select title,author,price
	   from library_books;*/

	   /*select * 
	   from library_books
	   where price between 100 and 300*/

      /*select * 
	   from library_books
	   where published_year > 2020*/

	   /*select *
	   from library_books
	   where title like '%php%'*/

	   /*select id,title,author,published_year,status
	   from library_books
	   where  status <> 'Lost'
	   order by published_year*/

	   /*SELECT 
    UPPER(title) AS book_title_uppercase,
    ROUND(price, 0) AS rounded_price
FROM library_books;*/

  /*select distinct author
  from library_books*/

  create table catigories (
  id_cat int identity(1,1) primary key,
  username varchar (100)not null,
  foreign key (id_cat) references library_books(id)
);
 /*drop table catigories;*/

 /*select *
 from library_books,catigories
 where library_books.id = catigories.id_cat*/
  

/*select sum(price) as total_inventory_value
from library_books;*/


/*select count(*) as available_book
from library_books
where status = 'available';*/

/*select title,price
from library_books
where price =( select min(price)from library_books)
or    price =( select max(price)from library_books);*/

/*select (price) as averageprice
from library_books;*/


/*select status, count(*) as total_books
from library_books
group by status;*/
/*SELECT 
    author,
    SUM(price) AS total_value
FROM library_books
GROUP BY author
HAVING SUM(price) > 500;*/




















 




