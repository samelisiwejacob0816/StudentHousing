CREATE DATABASE shms_db;
USE shms_db;
SHOW DATABASES;
DROP TABLE IF EXISTS student;

CREATE TABLE student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    course VARCHAR(50),
    max_budget DECIMAL(10,2)
);

INSERT INTO student (name, email, phone, course, max_budget) VALUES
('Christiano Jacobsohn', 'cjacobsohn0@biglobe.ne.jp', '(371) 6684214', 'Psychology', 2623.68),
('Vita Redmain', 'vredmain1@theguardian.com', '(105) 2342707', 'Marketing', 3520.60),
('Frankie Burrow', 'fburrow2@china.com.cn', '(130) 8103267', 'Marketing', 2229.49),
('Jed Kivlehan', 'jkivlehan3@huffingtonpost.com', '(697) 8900336', 'IT', 1005.22),
('Yorgo Dietz', 'ydietz4@typepad.com', '(879) 9558691', 'Psychology', 1776.40),
('Myranda Cronchey', 'mcronchey5@accuweather.com', '(850) 6934377', 'Psychology', 2880.66),
('Angelika Gullivan', 'agullivan6@ebay.co.uk', '(233) 6940306', 'Art', 2835.03),
('Keri Bridal', 'kbridal7@domainmarket.com', '(596) 4192788', 'Art', 1117.52),
('Welby Heindle', 'wheindle8@cnn.com', '(526) 8546131', 'IT', 3831.00),
('Far Castagnone', 'fcastagnone9@vk.com', '(838) 7668149', 'Psychology', 3969.61),
('Lenee Clabburn', 'lclabburna@amazon.com', '(548) 5554915', 'Law', 3459.86),
('Alexis Suscens', 'asuscensb@boston.com', '(805) 3995549', 'Marketing', 1626.66),
('Meriel Shropsheir', 'mshropsheirc@hatena.ne.jp', '(516) 7644462', 'Law', 4347.19),
('Ruthy McNysche', 'rmcnysched@about.me', '(652) 1453737', 'IT', 3837.01),
('Laverna Garlicke', 'lgarlickee@mtv.com', '(477) 4166655', 'IT', 4724.35),
('Korella Hayers', 'khayersf@prnewswire.com', '(557) 6304169', 'Psychology', 3039.62),
('Gertruda Streetfield', 'gstreetfieldg@purevolume.com', '(152) 3955035', 'Psychology', 2268.82),
('Sayer Hazeley', 'shazeleyh@nbcnews.com', '(236) 5708745', 'Law', 3413.48),
('Bernadene Mees', 'bmeesi@biglobe.ne.jp', '(414) 6202836', 'Marketing', 4276.17),
('Delia Effnert', 'deffnertj@flickr.com', '(473) 7195190', 'IT', 4970.56);


SELECT * FROM student;

DROP TABLE IF EXISTS Building;

CREATE TABLE Building (
    building_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    address VARCHAR(255)
);

INSERT INTO Building (name, address) VALUES
('Maple Hall', '123 Maple Street'),
('Oak Apartments', '456 Oak Avenue'),
('Sunrise Residence', '789 Pine Road');

DROP TABLE IF EXISTS Room;

CREATE TABLE Room (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    building_id INT NOT NULL,
    room_number VARCHAR(20) NOT NULL,
    rent DECIMAL(10,2) NOT NULL,
    availability BOOLEAN NOT NULL DEFAULT TRUE,
    FOREIGN KEY (building_id) REFERENCES Building(building_id)
);

INSERT INTO Room (building_id, room_number, rent, availability) VALUES
(1, '101', 3500.00, TRUE),
(1, '102', 3200.00, FALSE),
(2, '201', 2800.00, TRUE),
(2, '202', 3000.00, TRUE),
(3, '301', 4000.00, TRUE);

DROP TABLE IF EXISTS Contract;

CREATE TABLE Contract (
    contract_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    room_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    monthly_rent DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (room_id) REFERENCES Room(room_id)
);

INSERT INTO Contract (student_id, room_id, start_date, end_date, monthly_rent) VALUES
(1, 1, '2025-01-01', '2025-12-31', 3500.00),
(3, 3, '2025-03-01', '2025-08-31', 2800.00),
(5, 4, '2025-05-01', '2026-04-30', 3000.00);

