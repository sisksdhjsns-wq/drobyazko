create database car_rental;
use car_rental;

create table clients (
    client_id int auto_increment primary key,
    client_fio varchar(150) not null,
    client_bd date,
    email varchar(100),
    phone varchar(15)
);

create table car_classes (
    class_id int auto_increment primary key,
    class_name varchar(50) unique not null
);

create table cars (
    car_id int auto_increment primary key,
    class_id int not null,
    seats_count int,
    foreign key (class_id) references car_classes(class_id)
);

create table transactions (
    transaction_id int auto_increment primary key,
    client_id int,
    pay_type enum ('Карта', 'Наличные'),
    foreign key (client_id) references clients(client_id)
);

create table orders (
    order_id int auto_increment primary key,
    id_client int not null,
    id_car int not null,
    id_transaction int not null,
    order_status enum('Одобрено', 'Отменено'),
    date_start datetime,
    date_end datetime,
    foreign key (id_client) references clients(client_id),
    foreign key (id_car) references cars(car_id),
    foreign key (id_transaction) references transactions(transaction_id)
);

insert into clients (client_id, client_fio, client_bd, email, phone) values
(1, 'Смирнов Алексей Викторович', '1990-03-12', 'smirnov@mail.ru', '+79005554433'),
(2, 'Волкова Елена Сергеевна', '1995-07-19', '', ''),
(3, 'Морозов Игорь Николаевич', '1982-11-05', 'morozov@mail.ru', '');

select * from clients;

insert into car_classes (class_id, class_name) values
(1, 'Эконом'),
(2, 'Комфорт'),
(3, 'Бизнес');

select * from car_classes;

insert into cars (car_id, class_id, seats_count) values
(101, 1, 5),
(102, 2, 5),
(103, 3, 4);

select * from cars;

insert into transactions (transaction_id, client_id, pay_type) values
(501, 1, 'Карта'),
(502, 2, 'Наличные'),
(503, 3, 'Карта');

select * from transactions;

insert into orders (order_id, id_client, id_car, id_transaction, order_status, date_start, date_end) values
(10, 1, 101, 501, 'Одобрено', '2024-05-10 10:00:00', '2024-05-12 10:00:00'),
(11, 2, 102, 502, 'Отменено', '2024-06-01 12:00:00', '2024-06-03 12:00:00'),
(12, 3, 103, 503, 'Одобрено', '2024-07-15 09:00:00', '2024-07-20 09:00:00');

select * from orders;

-- 1. Вывести всех клиентов из таблицы clients.
select * from clients;

-- 2. Вывести ФИО и телефон клиентов, у которых телефон не указан.
select client_fio, phone from clients
where phone = '';

-- 3. Вывести названия всех классов авто в обратном алфавитном порядке.
select class_name from car_classes
order by class_name desc;

-- 4. Вывести два автомобиля с наименьшим количеством мест.
select * from cars
order by seats_count asc limit 2;

-- 5. Вывести ФИО и дату рождения клиентов, родившихся до 1992 года, отсортировав по дате рождения.
select client_fio, client_bd from clients
where year(client_bd) < 1992
order by client_bd;

-- 6. Вывести название класса авто и суммарное количество мест во всех машинах этого класса.
select class_name, sum(seats_count) from car_classes
join cars on cars.class_id = car_classes.class_id
group by class_name;

-- 7. Вывести номер заказа, ФИО клиента, способ оплаты и статус заказа.
select order_id, client_fio, pay_type, order_status from orders
join clients on id_client = client_id
join transactions on id_transaction = transaction_id;

-- 8. Вывести способ оплаты и количество транзакций с каждым способом оплаты.
select pay_type, count(*) from transactions
group by pay_type;

-- 9. Вывести ФИО клиента и класс авто для клиентов, у которых есть заказ в таблице orders.
select client_fio, class_name from clients
join orders on orders.id_client = clients.client_id
join cars on id_car = car_id
join car_classes on cars.class_id = car_classes.class_id;

-- 10. Вывести ФИО клиента (у которого отмененный статус заказа), общее количество его заказов, количество отмененных заказов, дату первого и дату последнего заказа, отсортировав по общему количеству заказов по убыванию.
select client_fio, count(order_id), count(order_status), min(date_start), max(date_start) from clients
join orders on client_id = id_client
where order_status = 'Отменено'
group by client_fio
order by count(order_id) desc;
