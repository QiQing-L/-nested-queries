-- 1. What is the product name(s) of the most expensive products?  HINT:  Find the max price in a subquery and then use that value to find products whose price equals that value.  

select ProductName AS expensive_product
from products
where UnitPrice = (select max(UnitPrice)
					from products);

-- 2. What is the order id, shipping name and shipping address of all orders shipped via "Federal Shipping"?  HINT:  Find the shipper id of "Federal Shipping" in a subquery and then use that value to find the orders that used that shipper. 

select OrderID Order_ID, ShipName Ship_Name, ShipAddress Ship_Address
from orders
where ShipVia = (select shipperid
				from shippers
                where CompanyName = "Federal Shipping"); 

-- 3. What are the order ids of the orders that ordered "Sasquatch Ale"?  HINT:   Find the product id of "Sasquatch Ale" in a subquery and then use that value to find the matching orders from the `order details` table.  Because the `order details` table has a space in its name, you will need to surround it with back ticks in the FROM clause. 

select OrderID
from `order details`
where ProductID = ( select ProductID
					from products
					where ProductName = "Sasquatch Ale");

-- 4. What is the name of the employee that sold order 10266? 

select firstname, lastname 
from employees
where EmployeeID = (select EmployeeID
					from orders
					where orderid = 10266);

-- 5. What is the name of the customer that bought order 10266?

select companyname
from customers
where CustomerID = (select CustomerID
					from orders 
					where OrderID = 10266);