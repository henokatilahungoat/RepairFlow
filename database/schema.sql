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

CREATE TABLE IF NOT EXISTS repair_technicians (
    ticket_id INTEGER NOT NULL,
    technician_id INTEGER NOT NULL,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (ticket_id, technician_id),
    FOREIGN KEY (ticket_id)
        REFERENCES repair_tickets(ticket_id),
    FOREIGN KEY (technician_id)
        REFERENCES technicians(technician_id)
);

CREATE TABLE IF NOT EXISTS inventory (
    part_id INTEGER PRIMARY KEY,
    part_name TEXT NOT NULL,
    sku TEXT NOT NULL UNIQUE,
    manufacturer TEXT NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 0
        CHECK (quantity >= 0),
    unit_cost_cents INTEGER NOT NULL
        CHECK (unit_cost_cents >= 0),
    reorder_level INTEGER NOT NULL DEFAULT 5
        CHECK (reorder_level >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS repair_parts (
    ticket_id INTEGER NOT NULL,
    part_id INTEGER NOT NULL,
    quantity_used INTEGER NOT NULL DEFAULT 1
        CHECK (quantity_used > 0),
    added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (ticket_id, part_id),
    FOREIGN KEY (ticket_id)
        REFERENCES repair_tickets(ticket_id),
    FOREIGN KEY (part_id)
        REFERENCES inventory(part_id)
);