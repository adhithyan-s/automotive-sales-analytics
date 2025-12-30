INSERT INTO customers (customer_id, customer_name, country, city, registration_date) VALUES 
(1, 'Alice Muller', 'Germany', 'Munich', '2019-05-10'),
(2, 'John Smith', 'Germany', 'Berlin', '2020-03-15'),
(3, 'Maria Rossi', 'Italy', 'Milan', '2018-11-20'),
(4, 'David Brown', 'UK', 'London', '2021-01-08'),
(5, 'Sophie Keller', 'Germany', 'Stuttgart', '2017-07-30');

INSERT INTO vehicles (vehicle_id, model, fuel_type, engine_type, production_year) VALUES
(101, 'BMW 3 Series', 'Petrol', 'ICE', 2019),
(102, 'BMW X5', 'Diesel', 'ICE', 2020),
(103, 'VW Golf', 'Petrol', 'ICE', 2018),
(104, 'VW ID.4', 'Electric', 'EV', 2021),
(105, 'Audi A4', 'Hybrid', 'Hybrid', 2020);

INSERT INTO sales (sale_id, customer_id, vehicle_id, sale_date, sale_price) VALUES
(1001, 1, 101, '2019-06-01', 42000),
(1002, 2, 102, '2020-04-10', 58000),
(1003, 3, 103, '2018-12-05', 30000),
(1004, 4, 104, '2021-02-20', 45000),
(1005, 5, 105, '2020-08-18', 48000);

INSERT INTO service_visits (service_id, vehicle_id, service_date, service_cost, issue_type) VALUES
(2001, 101, '2020-06-15', 450, 'Brake replacement'),
(2002, 101, '2021-07-10', 300, 'Oil change'),
(2003, 102, '2021-05-20', 1200, 'Transmission issue'),
(2004, 103, '2019-03-18', 350, 'Battery replacement'),
(2005, 104, '2022-01-10', 200, 'Software update'),
(2006, 105, '2021-09-25', 800, 'Cooling system');

INSERT INTO warranty_claims (claim_id, vehicle_id, claim_date, component, repair_cost) VALUES
(3001, 101, '2020-07-01', 'Brake system', 700),
(3002, 102, '2021-06-01', 'Transmission', 2500),
(3003, 103, '2019-04-01', 'Battery', 900),
(3004, 105, '2021-10-01', 'Cooling system', 1500);

