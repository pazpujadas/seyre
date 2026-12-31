*/ -- creando base de datos -- */
CREATE DATABASE IF NOT EXISTS Seyre

*/ -- volcando estructura para tabla de datos básicos -- */
CREATE TABLE IF NOT EXISTS datos_ingreso
id_ingreso INT(10) PRIMARY KEY NOT NULL AUTO_INCREMENT
nombre VARCHAR(25) NOT NULL
apellido VARCHAR(30) NOT NULL
clave VARCHAR(10) NOT NULL
mail VARCHAR(20) NOT NULL

*/ -- volcando estructura para tabla de datos de aprendizaje -- */
CREATE TABLE IF NOT EXISTS datos_aprendizaje
id_modo_aprendizaje VARCHAR(40) PRIMARY KEY NOT NULL
edad INT(2) NOT NULL
discapacidad VARCHAR(25) NOT NULL
aprende_braille VARCHAR(2) NOT NULL
aprende_lsa VARCHAR(2) NOT NULL
id_ingreso INT(10) FOREIGN KEY NOT NULL


*/ -- volcando datos para la tabla de datos básicos -- */
INSERT INTO datos_ingreso (id_ingreso, nombre, apellido, clave, mail) VALUES
(1, 'Juan', 'Perez', '1243', 'ejemplo@gmail'),
(2, 'Paz', 'pujadas', 'dev27', 'paz.pujadaa@gmail.com'),

*/ -- volcando datos para la tabla de datos de aprendizaje -- */
INSERT INTO datos_aprendizaje (id_modo_aprendizaje, edad, discapacidad, aprende_braille, aprende_lsa, id_ingreso) VALUES
('visual', 25, 'ninguna', 'si', 'no', 1),
('auditivo', 20, 'visual', 'si', 'si', 2);