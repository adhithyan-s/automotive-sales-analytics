CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT,
    country TEXT,
    city TEXT,
    registration_date DATE
);

CREATE TABLE vehicles (
    vehicle_id INTEGER PRIMARY KEY,
    model TEXT,
    fuel_type TEXT,
    engine_type TEXT,
    production_year INTEGER
);

CREATE TABLE sales (
    sale_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    vehicle_id INTEGER,
    sale_date DATE,
    sale_price REAL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id)
);

CREATE TABLE service_visits (
    service_id INTEGER PRIMARY KEY,
    vehicle_id INTEGER,
    service_date DATE,
    service_cost REAL,
    issue_type TEXT,
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id)
);

CREATE TABLE warranty_claims (
    claim_id INTEGER PRIMARY KEY,
    vehicle_id INTEGER,
    claim_date DATE,
    component TEXT,
    repair_cost REAL,
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id)
);

