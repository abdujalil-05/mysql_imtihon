CREATE DATABASE IF NOT EXISTS transport_routes_db;
USE transport_routes_db;

CREATE TABLE IF NOT EXISTS routes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    route_number VARCHAR(10) NOT NULL,
    start_point VARCHAR(50) NOT NULL,
    end_point VARCHAR(50) NOT NULL,
    duration_min INT NOT NULL,
    distance_km DECIMAL(5,1) NOT NULL,
    ticket_price DECIMAL(5,2) NOT NULL,
    bus_type VARCHAR(20) NOT NULL
);

INSERT INTO routes (route_number, start_point, end_point, duration_min, distance_km, ticket_price, bus_type) VALUES 
    ('11', 'Chorsu bozori', 'Qoyliq bozori', 50, 15.5, 200, 'Yutong'),
    ('14', 'TTZ bozori', 'Toshkent vokzali', 60, 18.2, 200, 'MAN'),
    ('28', 'Yunusobod 19-daha', 'Ibn Sino', 70, 22.0, 200, 'Mercedes-Benz'),
    ('46', 'Qoyliq 1-mavze', 'Chilonzor 25-mavze', 55, 17.8, 200, 'Yutong'),
    ('58', 'Ekskavator zavodi', 'Chorsu bozori', 45, 14.1, 200, 'Isuzu'),
    ('93', 'Yunusobod 9-daha', 'Qoyliq bozori', 80, 25.4, 200, 'MAN'),
    ('131', 'Orikzor bozori', 'Chorsu bozori', 65, 20.5, 200, 'Yutong'),
    ('8', 'Sergeli 7-daha', 'Toshkent vokzali', 50, 16.0, 200, 'Mercedes-Benz'),
    ('72', 'Qoraqamish 2/4', 'Toshkent MUM', 40, 12.3, 200, 'Isuzu'),
    ('81', 'Qoyliq 1-mavze', 'Chilonzor buyum bozori', 60, 19.5, 200, 'MAN'),
    ('147', 'Chorsu bozori', 'Chilonzor 25-mavze', 35, 10.0, 200, 'Yutong'),
    ('116', 'Ibn Sino', 'Orikzor bozori', 45, 13.8, 200, 'Mercedes-Benz');

SELECT route_number, ticket_price FROM routes ORDER BY ticket_price;
SELECT * FROM routes ORDER BY distance_km DESC LIMIT 3;
select bus_type, round(avg(ticket_price),2) as "o'rtacha narx" from routes group by bus_type;