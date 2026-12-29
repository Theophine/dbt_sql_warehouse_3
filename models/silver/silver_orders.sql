select 
id, 
cast(format(created_at, 'yyyy-MM-dd') as date) as order_date, 
user_id, 
product_id, 
quantity, 
unit_price, 
order_amount = quantity * unit_price
from 
{{ ref("bronze_orders")}}