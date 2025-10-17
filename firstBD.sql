CREATE TABLE Carrera(idC INTEGER PRIMARY KEY AUTOINCREMENT,
						Nombre VARCHAR(30),
						Duracion INTEGER);
					
	CREATE TABLE Alumno(idA INTEGER PRIMARY KEY AUTOINCREMENT,
						idC INTEGER,
						Nombre VARCHAR(30),
						ApPaterno VARCHAR(30),
						ApMaterno VARCHAR(30),
						Email VARCHAR(40),
						Sexo char(1),
						FOREIGN KEY(idC) REFERENCES Carrera(idC));
						
			

 INSERT INTO Carrera(Nombre,Duracion) VALUES ('Ingenieria Sistemas',4)
 
 INSERT INTO Carrera(Nombre,Duracion) VALUES ('Ingenieria Mecatronica',4)
  
 INSERT INTO Carrera(Nombre,Duracion) VALUES ('Ingenieria Industrial',4)
 
 INSERT INTO Carrera(Nombre,Duracion) VALUES ('Medicina',8)
  
 INSERT INTO Carrera(Nombre,Duracion) VALUES ('Enfermeria',5)
 
 
 INSERT INTO Alumno(idC,Nombre,ApPaterno, ApMaterno, Email,Sexo) VALUES (2,'Maria','Perez','Gomez','Mperez@gmail.com','M')

 INSERT INTO Alumno(idC,Nombre,ApPaterno, ApMaterno, Email,Sexo) VALUES (1,'Jose','Aleman','Castillo','JAleman@gmail.com','V')
 
 INSERT INTO Alumno(idC,Nombre,ApPaterno, ApMaterno, Email,Sexo) VALUES (2,'Dario','Torrez','Ibarra','DTorrez@gmail.com','V')
 
 SELECT * FROM Carrera
 
 UPDATE Carrera SET Nombre = 'Ingenieria en sistemas Computacionales',Duracion = 3 where idC= 1
 
 DELETE FROM Carrera WHERE idC=3
 
 
 
 
 ---Clausula WHERE
 
 SELECT * FROM Carrera WHERE idC = 2
 
 UPDATE Carrera SET Nombre='Ingenieria en sistemas y seguridad' WHERE idC= 2
 
 DELETE FROM Carrera WHERE idC = 4
 
 --Operadores Relacionales
 
 -- Operador =  Igual
 SELECT * FROM Carrera WHERE Nombre = 'Ingenieria Industrial'
 
 SELECT * FROM Carrera WHERE idC = 1 
 
 --Operador <> Distinto
 
 SELECT * FROM Carrera WHERE Duracion <> 4
 
 --Operador > Mayor
 SELECT * FROM Carrera WHERE Duracion > 2
 
 --Operador < Menor
  SELECT * FROM Carrera WHERE Duracion < 4
  
 --Operador >= Mayor que
  SELECT * FROM Carrera WHERE Duracion >=2
  
 --Operador <= Menor que
  SELECT * FROM Carrera WHERE Duracion <= 4
  
  ---Operadores Logicos
  --AND -> y
  SELECT * FROM Alumno WHERE idC = 2 AND Sexo='M'
  
  --OR -> Y/O
  SELECT * FROM Alumno WHERE idC = 2 OR Sexo ='M'
  
  --NOT -> Negacion
  SELECT * FROM Alumno WHERE NOT Sexo= 'V'
  
  --Combinacion de operadores
  SELECT * FROM Alumno WHERE Sexo='M' OR Sexo= 'V' AND idC=1 
  
  --BETWEEN
  SELECT * FROM Carrera WHERE Duracion BETWEEN 2 AND 3
  
  SELECT * FROM Alumno WHERE idC BETWEEN 1 AND 3
  
  --IN
  SELECT * FROM Carrera WHERE Nombre IN('Ingenieria Industrial','Medicina','Enfermeria')
  
  SELECT * FROM Carrera WHERE idC IN (1,5,6)
  
  SELECT * FROM Carrera WHERE Nombre NOT IN('Ingenieria Industrial','Medicina','Enfermeria')
  
  SELECT * FROM Carrera WHERE idC NOT IN (1,5,6)
  
  --like
  SELECT * FROM Carrera WHERE Nombre LIKE 'M%'
  
  SELECT * FROM Carrera WHERE Nombre LIKE '%a'
  
  Select * FROM Carrera WHERE Nombre LIKE '%ria%'
  
  --Funciones de agrupamiento
  --count
  SELECT count (idC) FROM Carrera WHERE Duracion=4
  
  --sum
  SELECT sum(Duracion) FROM	Carrera WHERE Nombre LIKE '%sistema%'
  
  --max
  SELECT max(Duracion) FROM Carrera
  
  --min
  SELECT min(Duracion) FROM Carrera 
  
  --avg
  SELECT avg(Duracion) FROM Carrera
  
  
 