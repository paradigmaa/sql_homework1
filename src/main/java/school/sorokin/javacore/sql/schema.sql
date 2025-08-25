CREATE TABLE customer
(
    id      serial PRIMARY KEY,
    name    varchar(100) NOT NULL,
    balance DECIMAL CHECK (balance >= 0)
);



create TABLE orders
(
    id          SERIAL primary key,
    customer_id int          REFERENCES customer (id) ON DELETE SET NULL,
    status      varchar(100) NOT NULL
);


create TABLE storage
(
    id      SERIAL primary key,
    name    varchar(100) NOT NULL,
    address varchar(100) NOT NULL
);

create TABLE company
(
    id      SERIAL primary key,
    name    varchar(100) NOT NULL,
    address varchar(100) NOT NULL
);

create TABLE category
(
    id   SERIAL primary key,
    name varchar(100) NOT NULL
);

create TABLE seller
(
    id         SERIAL primary key,
    name       varchar(100) NOT NULL,
    company_id int          NOT NULL REFERENCES company (id)
);



create TABLE items
(
    id          SERIAL primary key,
    name        varchar(100) NOT NULL,
    category_id int          NOT NULL,
    saller_id   int          NOT NULL,
    amount      DECIMAL      NOT NULL,
    FOREIGN KEY (category_id) references category (id),
    FOREIGN KEY (saller_id) references seller (id)
);


create TABLE storage_items
(
    id             SERIAL primary key,
    storage_id     int NOT NULL,
    items_id       int NOT NULL,
    quantity_items int CHECK ( quantity_items >= 0 ),
    FOREIGN KEY (storage_id) references storage (id),
    FOREIGN KEY (items_id) references items (id)
);

create TABLE order_items
(
    id               SERIAL primary key,
    order_id         int NOT NULL,
    items_id         int NOT NULL,
    quantity_reserve int CHECK ( quantity_reserve >= 0),
    FOREIGN KEY (order_id) references orders (id),
    FOREIGN KEY (items_id) references items (id)
);
