/* 1. Показать всех покупателей (имя и баланс).*/
SELECT c.name, c.balance
from customer c;


/* 2. Показать все заказы и их статусы.*/
SELECT o.id, o.status
from orders o;


/* 3. Показать все товары и их цены.*/
SELECT i.name, i.amount
from items i;


/* 4. Показать все заказы конкретного покупателя*/
SELECT c.name, i.name
from customer c
         LEFT JOIN orders on c.id = orders.customer_id
         LEFT JOIN order_items oi on orders.id = oi.order_id
         LEFT JOIN items i on oi.items_id = i.id
WHERE c.name = 'Смирнова Анна Викторовна';


/* 5. Показать все товары в конкретном заказе (например, заказ с id=1). Вывести название товара и количество.*/
SELECT i.name, oi.quantity_reserve
from items i
         LEFT JOIN order_items oi on i.id = oi.items_id
WHERE oi.order_id = 1;


/* 6. Показать покупателей, у которых баланс больше 100 000.*/
SELECT c.name
from customer c
WHERE balance > 100000;


/* 7. Посчитать общее количество товаров на всех складах.*/
SELECT sum(si.quantity_items) as total_qantity
from storage_items si;


/* 8. Найти самый дорогой товар.*/
SELECT i.name, max(i.amount)
from items i
group by i.name
ORDER BY (max(i.amount)) DESC
    limit 1;

/* 9. Найти все товары определенной категории (например, 'Электроника').*/
SELECT i.name, c.name
from items i
         LEFT JOIN category c on i.category_id = c.id
WHERE c.name = 'Электроника';

/*10. Показать всех продавцов и названия компаний, в которых они работают.*/
SELECT s.name, c.name
from seller s
         LEFT JOIN company c on s.company_id = c.id;

/* 11. Посчитать количество заказов у каждого покупателя. Вывести имя покупателя и количество заказов.*/
SELECT c.name, count(o.id)
from customer c
         LEFT JOIN orders o on c.id = o.customer_id
GROUP BY c.name;


/* 12. Посчитать общую сумму каждого заказа. Вывести order_id и общую сумму.*/
SELECT o.id AS order_id, sum(i.amount * quantity_reserve)
from orders o
         LEFT JOIN order_items oi on o.id = oi.order_id
         LEFT JOIN items i on oi.items_id = i.id
group by o.id;


/* 13. Показать остаток определенного товара (например, 'Смартфон Samsung Galaxy S23') на всех складах.*/
SELECT i.name, s.name, si.quantity_items
from items i
         LEFT JOIN storage_items si on i.id = si.items_id
         LEFT JOIN storage s on si.storage_id = s.id
WHERE i.name = 'Смартфон Samsung Galaxy S23';

/* 14. Найти товары, которых на складе меньше 10 штук (суммарно по всем складам).*/
SELECT i.name, s.name, sum(quantity_items)
from items i
         LEFT JOIN storage_items si on i.id = si.items_id
         LEFT JOIN storage s on si.storage_id = s.id
GROUP BY i.name, s.name
HAVING sum(quantity_items) < 10;


/* 15. Показать все заказы со статусом 'обработка' и именами покупателей.*/
SELECT o.id, o.status, c.name
from customer c
         LEFT JOIN orders o on c.id = o.customer_id
WHERE o.status = 'обработка';

/* 16. Найти покупателей, которые ничего не заказывали.*/
SELECT c.name from customer c LEFT JOIN orders o on c.id = o.customer_id WHERE o.id is NULL;
