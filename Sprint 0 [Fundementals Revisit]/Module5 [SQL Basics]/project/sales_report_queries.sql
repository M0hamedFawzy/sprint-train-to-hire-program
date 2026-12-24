-- setup is complete

-- display high value customers
select c.first_name || ' ' || c.last_name as customer_name, '$' || sum(p.price) as total_sales
from customers c
inner join orders o on c.id = o.customer_id 
inner join products p on p.id = o.product_id
where o.status = 'Completed'
group by c.first_name, c.last_name
having sum(p.price) > 50
order by sum(p.price) desc


-- data quality check for missing/orphan orders
SELECT 
    O.id AS order_id, 
    O.order_date,
    O.customer_id,
	O.status,
	'$' || p.price as "price that will be cut out of revenue sales"
FROM orders O
LEFT JOIN customers C 
    ON O.customer_id = C.id
left join products p on p.id = O.product_id
WHERE C.id IS NULL;

