-- Create the Assets Table
CREATE TABLE Assets (
    asset_id SERIAL PRIMARY KEY,
    asset_name VARCHAR(255) NOT NULL,
    asset_type VARCHAR(100),
    manufacturer VARCHAR(100),
    model VARCHAR(100),
    serial_number VARCHAR(100),
    purchase_date DATE,
    warranty_expiration DATE,
    current_status VARCHAR(100),
    assigned_to VARCHAR(100),
    department VARCHAR(100),
    location VARCHAR(100),
    previous_service_date DATE,
    upcoming_service_date DATE,
    notes TEXT
);

-- Create the User Management and User Registration Table
CREATE TABLE Users (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    username VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    access_level VARCHAR(50),
    profile_picture VARCHAR(255)
);

-- Create the Service History Table
CREATE TABLE Service_History (
    service_id SERIAL PRIMARY KEY,
    asset_id INT REFERENCES Assets(asset_id),
    previous_service_date DATE,
    upcoming_service_date DATE,
    service_type VARCHAR(100),
    description TEXT,
    technician VARCHAR(100)
);

-- Create the Technical Issues Table
CREATE TABLE Technical_Issues (
    issue_id SERIAL PRIMARY KEY,
    asset_id INT REFERENCES Assets(asset_id),
    date DATE,
    issue TEXT,
    resolution TEXT,
    status VARCHAR(50)
);

-- Create the Disposal Information Table
CREATE TABLE Disposal_Information (
    disposal_id SERIAL PRIMARY KEY,
    asset_id INT REFERENCES Assets(asset_id),
    disposal_date DATE,
    disposal_method VARCHAR(100),
    reason TEXT,
    notes TEXT
);

-- Create the Rights Management Table
CREATE TABLE Rights_Management (
    rights_id SERIAL PRIMARY KEY,
    user_class VARCHAR(50) CHECK (user_class IN ('Admin', 'IT Staff', 'Basic User')),
    admin BOOLEAN DEFAULT FALSE,
    assets BOOLEAN DEFAULT FALSE,
    asset_overview BOOLEAN DEFAULT FALSE,
    user_management BOOLEAN DEFAULT FALSE,
    reports BOOLEAN DEFAULT FALSE
);

INSERT INTO Assets (asset_name, asset_type, manufacturer, model, serial_number, purchase_date, warranty_expiration, current_status, assigned_to, department, location, previous_service_date, upcoming_service_date, notes) VALUES
('Laptop A', 'Laptop', 'Dell', 'XPS 13', 'DELL123456', '2021-01-15', '2023-01-15', 'In Use', 'Alice', 'IT', 'Main Office', '2022-12-15', '2023-12-15', 'Needs software update'),
('Projector B', 'Projector', 'Epson', 'EH-TW650', 'EPSON654321', '2020-03-20', '2023-03-20', 'In Use', 'Bob', 'Marketing', 'Conference Room', '2022-02-20', '2023-02-20', 'Replace bulb soon'),
('Monitor C', 'Monitor', 'LG', 'UltraWide', 'LG987654321', '2022-05-10', '2024-05-10', 'Available', NULL, 'IT', 'Storage Room', NULL, NULL, 'New arrival'),
('Tablet D', 'Tablet', 'Apple', 'iPad Pro', 'APPLE123456', '2021-08-21', '2023-08-21', 'In Use', 'Charlie', 'Sales', 'Main Office', '2022-07-21', '2023-07-21', 'Needs case'),
('Server E', 'Server', 'HP', 'ProLiant', 'HP654321987', '2019-11-30', '2022-11-30', 'In Maintenance', 'Dave', 'IT', 'Server Room', '2022-10-30', '2023-10-30', 'Scheduled upgrade');

INSERT INTO Users (name, username, password, email, access_level, profile_picture) VALUES
('Alice Smith', 'alice.smith', 'password123', 'alice@example.com', 'Admin', 'alice_pic.jpg'),
('Bob Jones', 'bob.jones', 'password456', 'bob@example.com', 'IT Staff', 'bob_pic.jpg'),
('Charlie Lee', 'charlie.lee', 'password789', 'charlie@example.com', 'Basic User', 'charlie_pic.jpg'),
('Dave Brown', 'dave.brown', 'password101112', 'dave@example.com', 'Admin', 'dave_pic.jpg'),
('Eve White', 'eve.white', 'password131415', 'eve@example.com', 'IT Staff', 'eve_pic.jpg');

INSERT INTO Service_History (asset_id, previous_service_date, upcoming_service_date, service_type, description, technician) VALUES
(1, '2022-12-15', '2023-12-15', 'Maintenance', 'Software update', 'Tech A'),
(2, '2022-02-20', '2023-02-20', 'Repair', 'Bulb replacement', 'Tech B'),
(3, NULL, NULL, 'Installation', 'Initial setup', 'Tech C'),
(4, '2022-07-21', '2023-07-21', 'Maintenance', 'General check-up', 'Tech A'),
(5, '2022-10-30', '2023-10-30', 'Upgrade', 'Hardware upgrade planned', 'Tech D');

INSERT INTO Technical_Issues (asset_id, date, issue, resolution, status) VALUES
(1, '2022-11-10', 'Slow performance', 'Reinstalled OS', 'Resolved'),
(2, '2023-01-15', 'No signal', 'Replaced cable', 'Resolved'),
(3, '2023-03-05', 'Flickering screen', 'Adjusted settings', 'In Progress'),
(4, '2023-06-12', 'Battery issue', 'Replaced battery', 'Resolved'),
(5, '2022-09-25', 'Overheating', 'Cleaned internal parts', 'Resolved');

INSERT INTO Disposal_Information (asset_id, disposal_date, disposal_method, reason, notes) VALUES
(1, '2023-01-20', 'Recycling', 'End of life', 'Asset recycled'),
(2, '2023-04-15', 'Donation', 'Company policy', 'Donated to charity'),
(3, '2024-06-01', 'Disposal', 'Upgraded equipment', 'N/A'),
(4, '2023-08-30', 'Recycling', 'Damage beyond repair', 'Asset recycled'),
(5, '2023-11-15', 'Disposal', 'End of life', 'N/A');

INSERT INTO Rights_Management (user_class, admin, assets, asset_overview, user_management, reports) VALUES
('Admin', TRUE, TRUE, TRUE, TRUE, TRUE),
('IT Staff', FALSE, TRUE, TRUE, FALSE, TRUE),
('Basic User', FALSE, FALSE, FALSE, FALSE, FALSE),
('Admin', TRUE, TRUE, TRUE, TRUE, TRUE),
('IT Staff', FALSE, TRUE, FALSE, TRUE, FALSE);
