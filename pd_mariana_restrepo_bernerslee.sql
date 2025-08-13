USE buqmvmotcmucjf1goqvq;

CREATE TABLE transaction (
	id_transaction VARCHAR(7) PRIMARY KEY,
    date DATE NOT NULL,
    time TIME NOT NULL,
    invoiced_amount INT,
    type VARCHAR(50)
    );


CREATE TABLE costomer (
	id_costomer INT PRIMARY KEY,
    identification INT NOT NULL UNIQUE,
    name VARCHAR(50) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    adress TEXT NOT NULL,
    phone VARCHAR(50),
    email VARCHAR(150)
    );
    
CREATE TABLE platform (
	id_platform INT AUTO_INCREMENT PRIMARY KEY,
    platform_name VARCHAR(100)
    );

CREATE TABLE status(
	id_status INT AUTO_INCREMENT PRIMARY KEY,
    status VARCHAR(50)
    );
    
CREATE TABLE bill (
	id_bill VARCHAR(10) PRIMARY KEY,
    period VARCHAR(20),
    invoiced_amount FLOAT(7,2),
    paid_amount FLOAT(7,2),
    id_transaction VARCHAR(7),
    id_costomer INT,
    id_platform INT,
    id_status INT,
    FOREIGN KEY (id_transaction) REFERENCES transaction(id_transaction),
    FOREIGN KEY (id_costomer) REFERENCES costomer(id_costomer),
    FOREIGN KEY (id_platform) REFERENCES platform(id_platform),
    FOREIGN KEY (id_status) REFERENCES status(id_status)
    );
    
SELECT 
        b.id_bill AS ID,
        b.period AS Period,
        b.invoiced_amount AS Invoiced_Amount,
        t.id_transaction AS Transaction,
        c.name AS Name_Costomer,
        c.last_name AS Last_Name,
        p.platform_name AS Platform,
        s.status AS Status
      FROM bill b
      INNER JOIN transaction t ON b.id_transaction = t.id_transaction
      INNER JOIN costomer c ON b.id_costomer = c.id_costomer
      INNER JOIN platform p ON b.id_platform = p.id_platform
      INNER JOIN status s ON b.id_status = s.id_status;
      