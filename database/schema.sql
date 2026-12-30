CREATE TABLE IF NOT EXISTS customers (
    customer_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    phone_number TEXT NOT NULL,
    email TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS devices (
    device_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    manufacturer TEXT NOT NULL,
    model TEXT NOT NULL,
    device_type TEXT NOT NULL,
    imei TEXT UNIQUE,
    color TEXT,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

CREATE TABLE IF NOT EXISTS technicians (
    technician_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    role TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS repair_tickets (
    ticket_id INTEGER PRIMARY KEY,
    device_id INTEGER NOT NULL,
    primary_technician_id INTEGER NOT NULL,
    reported_issue TEXT NOT NULL,
    diagnostic_notes TEXT,
    estimated_cost_cents INTEGER CHECK (estimated_cost_cents >= 0),
    final_cost_cents INTEGER CHECK (final_cost_cents >= 0),
    status TEXT NOT NULL DEFAULT 'Ready for Work'
        CHECK (status IN (
            'Ready for Work',
            'Work Started',
            'Awaiting Item',
            'Awaiting Parts',
            'Ready for Pickup',
            'Completed'
        )),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP,
    FOREIGN KEY (device_id)
        REFERENCES devices(device_id),
    FOREIGN KEY (primary_technician_id)
        REFERENCES technicians(technician_id)
);