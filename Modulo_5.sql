-- Activacion de claves foraneas en sqlite
PRAGMA foreign_keys = ON;

-- Creacion de tablas
CREATE TABLE Usuario (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    correo TEXT UNIQUE NOT NULL,
    contraseña TEXT NOT NULL,
    saldo REAL NOT NULL,
    currency_id INTEGER,
    FOREIGN KEY (currency_id) REFERENCES Moneda(currency_id)
);

CREATE TABLE Moneda (
    currency_id INTEGER PRIMARY KEY AUTOINCREMENT,
    currency_name TEXT NOT NULL,
    currency_symbol TEXT NOT NULL
);

CREATE TABLE Transaccion (
    transaction_id INTEGER PRIMARY KEY AUTOINCREMENT,
    sender_user_id INTEGER,
    receiver_user_id INTEGER,
    importe REAL NOT NULL,
    transaction_date TEXT NOT NULL,
    FOREIGN KEY (sender_user_id) REFERENCES Usuario(user_id),
    FOREIGN KEY (receiver_user_id) REFERENCES Usuario(user_id)
);


-- Insertar monedas
INSERT INTO Moneda (currency_name, currency_symbol) VALUES ('Peso Chileno', 'CLP');
INSERT INTO Moneda (currency_name, currency_symbol) VALUES ('Dólar', 'USD');
INSERT INTO Moneda (currency_name, currency_symbol) VALUES ('Euro', 'EUR');

-- Insertar usuarios
INSERT INTO Usuario (nombre, correo, contraseña, saldo, currency_id)
VALUES ('test1', 'test1@email.com', '1234', 500000, 1);

INSERT INTO Usuario (nombre, correo, contraseña, saldo, currency_id)
VALUES ('test2', 'test2@email.com', 'abcd', 300000, 2);

-- Insertar transacciones
INSERT INTO Transaccion (sender_user_id, receiver_user_id, importe, transaction_date)
VALUES (1, 2, 50000, '2026-02-25');

INSERT INTO Transaccion (sender_user_id, receiver_user_id, importe, transaction_date)
VALUES (2, 1, 20000, '2026-02-25');

INSERT INTO Transaccion (sender_user_id, receiver_user_id, importe, transaction_date)
VALUES (1, 2, 10000, '2026-02-25');

INSERT INTO Transaccion (sender_user_id, receiver_user_id, importe, transaction_date)
VALUES (2, 1, 15000, '2026-02-25');



-- Consultar tipo de moneda de un usuario específico
SELECT u.nombre, m.currency_name
FROM Usuario u
JOIN Moneda m ON u.currency_id = m.currency_id
WHERE u.user_id = 1;

-- Consultar todas las transaccion realizadas
SELECT * FROM Transaccion;

--Consultar todas las transaccion es realizadas por un usuario específico
SELECT * FROM Transaccion WHERE sender_user_id = 1;
SELECT * FROM Transaccion WHERE transaction_id = 5;

-- Consultar toda la informacion de un usuario
SELECT u.user_id, u.nombre, u.correo, u.saldo, m.currency_name, m.currency_symbol
FROM Usuario u
JOIN Moneda m ON u.currency_id = m.currency_id
WHERE u.user_id = 1;

-- Modificacion de correo
UPDATE Usuario
SET correo = 'nuevo_correo@email.com'
WHERE user_id = 1;

-- Eliminar una transaccion
DELETE FROM Transaccion
WHERE transaction_id = 4;