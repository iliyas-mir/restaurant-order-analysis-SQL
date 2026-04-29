USE restaurant_db;

/** View the menu_items table.**/
SELECT * from menu_items;
/** 2. Find the number of items on the menu**/
select COUNT(*) from menu_items;

/* 3. What are the least and most expensive items on the menu*/

select * from menu_items
order by price;/*least item*/

select * from menu_items
order by price DESC;/*expensive*/

/* 4. How many Italian dishes are on the menu*/
SELECT COUNT(*) FROM menu_items
WHERE category = 'Italian';

/* 5. What are the least and most expensive Italian dishes on the menu?*/
select * from menu_items
 where category='Italian' order by price;/*least item*/
 
 select * from menu_items
 where category='Italian' order by price DESC /*least item*/
 
 /* 6. how many dishes are in each category*/
SELECT category, COUNT(menu_item_id) as num_dishes FROM menu_items
GROUP BY category;

/* What is the average dish price within each category*/
SELECT category, AVG(price) as avg_price FROM menu_items
group by category;



