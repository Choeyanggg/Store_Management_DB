--Which book_id values in ratings don't exist in book, and how many rows does each have?
select 
    r.book_id, 
    count(*) as total_rows
from stg_ratings r 
left join book b 
on r.book_id=b.book_id 
where b.book_id is NULL 
group by r.book_id;

--Which books have no editions, no ratings, or no sales at all?
select DISTINCT title from
book b left join stg_ratings r
on b.book_id=r.book_id
left join stg_edition e
on b.book_id=e.book_id
left join sales s
on e.isbn=s.isbn
where r.book_id is NULL
OR e.book_id is NULL
OR s.isbn is NULL;

--Are any item_id values duplicated in sales?
SELECT item_id ,count(*) as total from sales
group by item_id
having total>1; 

--What is the total revenue, and how much was given away in discounts?
select sum(e.price*(1-COALESCE(s.discount,0))) as revenue, sum(e.price*COALESCE(s.discount,0)) as discount
from stg_edition e join sales s on e.isbn=s.isbn; 

--What is the revenue per quarter?
SELECT SUM(e.price*(1-COALESCE(s.discount,0))) as revenue from stg_edition e join sales s on e.isbn=s.isbn group by s.quarter;

--What is the revenue per month? Which month is the peak?
SELECT MONTH(s.sale_date) as 'month', SUM(e.price*(1-COALESCE(s.discount,0))) as revenue from stg_edition e join sales s on e.isbn=s.isbn group by MONTH(s.sale_date);

WITH monthly as (SELECT MONTH(s.sale_date) as 'month', SUM(e.price*(1-COALESCE(s.discount,0))) as revenue from stg_edition e join sales s on e.isbn=s.isbn group by MONTH(s.sale_date)) 
select * from monthly where revenue=(select max(revenue) from monthly);

--Which 5 books earned the most revenue? Show title and author name.
select title, name from (select b.title,concat(a.first_name,' ',a.last_name) as 'name', sum(e.price*(1-COALESCE(s.discount,0))) as revenue from book b join stg_author a on b.auth_id=a.auth_id join stg_edition e on b.book_id=e.book_id join sales s on e.isbn=s.isbn
group by b.book_id, b.title, a.auth_id, a.first_name, a.last_name order by revenue DESC limit 5) as temp;

--What is each publisher's revenue and percentage of total revenue?
with total_revenue as (
    select sum(e.price*1-COALESCE(s.discount,0)) as total 
    from stg_publisher p 
    join stg_edition e on p.pub_id=e.pub_id 
    join sales s on e.isbn=s.isbn
)
select 
    p.pub_id, 
    (sum(e.price*(1-COALESCE(s.discount,0)))/ t.total)*100 as revenue_percentage 
    from stg_publisher p 
    cross join total_revenue t 
    join stg_edition e on p.pub_id=e.pub_id 
    join sales s on e.isbn=s.isbn 
    group by p.pub_id,t.total;

--What is the average rating per genre? Then redo it counting only books with at least 100 ratings. Does the order change?
select 
    b.genre, 
    avg(r.rating) as average 
from book b join stg_ratings r on b.book_id=r.book_id
group by b.genre
having average>100;