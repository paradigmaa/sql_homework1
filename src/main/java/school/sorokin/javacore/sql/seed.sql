INSERT INTO category(name)
Values ('Электроника');
INSERT INTO category(name)
Values ('Декор');
INSERT INTO category(name)
Values ('Сад');
INSERT INTO category(name)
Values ('Одежда и обувь');
INSERT INTO category(name)
Values ('Книги');
INSERT INTO category(name)
Values ('Часы');
INSERT INTO category(name)
Values ('Наушники');


INSERT INTO company(name, address)
VALUES ('Ozon', 'Москва, ул. Кулагина 3');
INSERT INTO company(name, address)
VALUES ('Wildberries', 'Тюмень, улица Кулакова 2');
INSERT INTO company(name, address)
VALUES ('Авито', 'Москва, улица Сержантова 4');
INSERT INTO company(name, address)
VALUES ('Юла', 'Санкт-Петербург, улица Ушакова 8');
INSERT INTO company(name, address)
VALUES ('Aliexpress', 'Филиал в г. Владивосток, улица Еременко 22');

INSERT INTO seller(name, company_id)
VALUES ('DNS', 1);
INSERT INTO company(name, address)
VALUES ('Ситилинк', 1);
INSERT INTO company(name, address)
VALUES ('Связной', 4);
INSERT INTO company(name, address)
VALUES ('Мвидео', 2);
INSERT INTO company(name, address)
VALUES ('Xiaomi', 5);
INSERT INTO company(name, address)
VALUES ('Связной', 3);
INSERT INTO seller(name, company_id)
VALUES ('Ситилинк', 1);
INSERT INTO seller(name, company_id)
VALUES ('Связной', 4);
INSERT INTO seller(name, company_id)
VALUES ('Мвидео', 2);
INSERT INTO seller(name, company_id)
VALUES ('Xiaomi', 5);
INSERT INTO seller(name, company_id)
VALUES ('Связной', 3);
INSERT INTO seller(name, company_id)
VALUES ('Reebok', 2);
INSERT INTO seller(name, company_id)
VALUES ('Nike', 4);
INSERT INTO seller(name, company_id)
VALUES ('Литрес', 1);
INSERT INTO seller(name, company_id)
VALUES ('Читай-город', 3);

INSERT INTO storage(name, address)
VALUES ('Псковский распределительный склад', 'Россия, г.Псков, ул Перова 12');
INSERT INTO storage(name, address)
VALUES ('Пермский распределительный склад', 'Россия, г.Пермь, ул Кузнечная 10');
INSERT INTO storage(name, address)
VALUES ('Московский распределительный склад', 'Россия, г.Москва, ул Мостовая 8');
INSERT INTO storage(name, address)
VALUES ('Ставропольский распределительный склад', 'Россия, г.Ставрополь, ул Кузнечная 5');
INSERT INTO storage(name, address)
VALUES ('Краснодарский распределительный склад', 'Россия, г.Краснодар, ул Дегнева 22');
INSERT INTO storage(name, address)
VALUES ('Уральский распределительный склад', 'Россия, г Челябинск., ул Портовая 22');

INSERT INTO items(name, category_id, saller_id, amount)
VALUES ('Смартфон Samsung Galaxy S23', 1, 1, 79999.99);
INSERT INTO items(name, category_id, saller_id, amount)
VALUES ('Наушники Sony WH-1000XM4', 7, 2, 24999.99);
INSERT INTO items(name, category_id, saller_id, amount)
VALUES ('Настенные часы Casio', 6, 3, 4599.99);
INSERT INTO items(name, category_id, saller_id, amount)
VALUES ('Кроссовки Nike Air Max', 4, 7, 12999.99);
INSERT INTO items(name, category_id, saller_id, amount)
VALUES ('Книга "Мастер и Маргарита"', 5, 8, 899.99);
INSERT INTO items(name, category_id, saller_id, amount)
VALUES ('Смарт-часы Apple Watch', 6, 4, 35999.99);
INSERT INTO items(name, category_id, saller_id, amount)
VALUES ('Садовый гриль', 3, 5, 15999.99);
INSERT INTO items(name, category_id, saller_id, amount)
VALUES ('Декоративная ваза', 2, 6, 2999.99);
INSERT INTO items(name, category_id, saller_id, amount)
VALUES ('Футболка Reebok', 4, 6, 3499.99);
INSERT INTO items(name, category_id, saller_id, amount)
VALUES ('Наушники Apple AirPods', 7, 4, 14999.99);


INSERT INTO customer(name, balance)
VALUES ('Иванов Петр Сергеевич', 150000.00);
INSERT INTO customer(name, balance)
VALUES ('Смирнова Анна Викторовна', 75000.00);
INSERT INTO customer(name, balance)
VALUES ('Кузнецов Дмитрий Иванович', 250000.00);
INSERT INTO customer(name, balance)
VALUES ('Попова Елена Александровна', 50000.00);
INSERT INTO customer(name, balance)
VALUES ('Васильев Михаил Олегович', 120000.00);



INSERT INTO orders(customer_id, status)
VALUES (1, 'обработка');
INSERT INTO orders(customer_id, status)
VALUES (2, 'доставка');
INSERT INTO orders(customer_id, status)
VALUES (3, 'выполнен');
INSERT INTO orders(customer_id, status)
VALUES (4, 'отменен');
INSERT INTO orders(customer_id, status)
VALUES (5, 'обработка');
INSERT INTO orders(customer_id, status)
VALUES (1, 'доставка');
INSERT INTO orders(customer_id, status)
VALUES (2, 'обработка');



INSERT INTO storage_items(storage_id, items_id, quantity_items)
VALUES (1, 1, 15);
INSERT INTO storage_items(storage_id, items_id, quantity_items)
VALUES (2, 2, 8);
INSERT INTO storage_items(storage_id, items_id, quantity_items)
VALUES (3, 3, 20);
INSERT INTO storage_items(storage_id, items_id, quantity_items)
VALUES (4, 4, 12);
INSERT INTO storage_items(storage_id, items_id, quantity_items)
VALUES (5, 5, 30);
INSERT INTO storage_items(storage_id, items_id, quantity_items)
VALUES (6, 6, 5);
INSERT INTO storage_items(storage_id, items_id, quantity_items)
VALUES (1, 7, 7);
INSERT INTO storage_items(storage_id, items_id, quantity_items)
VALUES (2, 8, 18);
INSERT INTO storage_items(storage_id, items_id, quantity_items)
VALUES (3, 9, 25);
INSERT INTO storage_items(storage_id, items_id, quantity_items)
VALUES (4, 10, 10);
INSERT INTO storage_items(storage_id, items_id, quantity_items)
VALUES (5, 1, 3);
INSERT INTO storage_items(storage_id, items_id, quantity_items)
VALUES (6, 2, 6);



INSERT INTO order_items(order_id, items_id, quantity_reserve)
VALUES (1, 1, 1);
INSERT INTO order_items(order_id, items_id, quantity_reserve)
VALUES (1, 2, 1);
INSERT INTO order_items(order_id, items_id, quantity_reserve)
VALUES (2, 3, 2);
INSERT INTO order_items(order_id, items_id, quantity_reserve)
VALUES (3, 4, 1);
INSERT INTO order_items(order_id, items_id, quantity_reserve)
VALUES (4, 5, 3);
INSERT INTO order_items(order_id, items_id, quantity_reserve)
VALUES (5, 6, 1);
INSERT INTO order_items(order_id, items_id, quantity_reserve)
VALUES (6, 7, 1);
INSERT INTO order_items(order_id, items_id, quantity_reserve)
VALUES (7, 8, 2);
INSERT INTO order_items(order_id, items_id, quantity_reserve)
VALUES (2, 9, 1);
INSERT INTO order_items(order_id, items_id, quantity_reserve)
VALUES (3, 10, 1);