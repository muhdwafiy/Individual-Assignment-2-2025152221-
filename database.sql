CREATE TABLE Profile (
    studentID    VARCHAR(20)  NOT NULL PRIMARY KEY,
    name         VARCHAR(100) NOT NULL,
    programme    VARCHAR(100) NOT NULL,
    email        VARCHAR(100) NOT NULL,
    hobbies      VARCHAR(255),
    introduction VARCHAR(500)
);

INSERT INTO Profile VALUES
('2025152221', 'Muhammad Wafiy', 'CDCS240', '2025152221@student.uitm.edu.my', 'Gaming, Hiking', 'Hi, I am a CSC584 student.');