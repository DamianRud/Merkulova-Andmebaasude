Create database Transaktion;
use Transaktion;

CREATE TABLE tblMailingAddress
(
AddressId int PRIMARY KEY NOT NULL,
EmployeeNumber int,
HouseNumber nvarchar(50),
StreetAddress nvarchar(50),
City nvarchar(10),
PostalCode nvarchar(50)
);


CREATE TABLE tblPhysicalAddress
(
AddressId int PRIMARY KEY NOT NULL,
EmployeeNumber int,
HouseNumber nvarchar(50),
StreetAddress nvarchar(50),
City nvarchar(10),
PostalCode nvarchar(50)
);

INSERT INTO tblMailingAddress
VALUES (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW');

INSERT INTO tblPhysicalAddress
VALUES (1, 101, '#10', 'King Street', 'Londoon', 'CR27DW');


SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;


CREATE PROCEDURE spUpdateAddress
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION

        UPDATE tblMailingAddress SET City = 'LONDON'
        WHERE AddressId = 1 AND EmployeeNumber = 101

        UPDATE tblPhysicalAddress SET City = 'LONDON'
        WHERE AddressId = 1 AND EmployeeNumber = 101

        COMMIT TRANSACTION
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION
    END CATCH
END


EXEC spUpdateAddress;


SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;



create PROCEDURE spUpdateAddress
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION
            UPDATE tblMailingAddress SET City = 'LONDON12'
            WHERE AddressId = 1 AND EmployeeNumber = 101

            UPDATE tblPhysicalAddress SET City = 'LONDON LONDON'
            WHERE AddressId = 1 AND EmployeeNumber = 101
        COMMIT TRANSACTION
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION
    END CATCH
END



ALTER PROCEDURE spUpdateAddress
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION
            UPDATE tblMailingAddress SET City = 'LONDON12'
            WHERE AddressId = 1 AND EmployeeNumber = 101

            UPDATE tblPhysicalAddress SET City = 'LONDON LONDON'
            WHERE AddressId = 1 AND EmployeeNumber = 101
        COMMIT TRANSACTION
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION
    END CATCH
END


EXEC spUpdateAddress;

SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;





UPDATE tblMailingAddress SET City = 'LONDON12'
WHERE AddressId = 1 AND EmployeeNumber = 101

UPDATE tblPhysicalAddress SET City = 'LONDON LONDON'
WHERE AddressId = 1 AND EmployeeNumber = 101


SELECT * FROM tblMailingAddress;
SELECT * FROM tblPhysicalAddress;



CREATE TABLE tblArveldusarve
(
KontoId int PRIMARY KEY NOT NULL,
KliendiNr int,
Omanik nvarchar(30),
Saldo decimal(10,2) CHECK (Saldo >= 0)
);

CREATE TABLE tblHoiusarve
(
KontoId int PRIMARY KEY NOT NULL,
KliendiNr int,
Omanik nvarchar(30),
Saldo decimal(10,2) CHECK (Saldo >= 0)
);



INSERT INTO tblArveldusarve
VALUES (1, 201, 'Mari Maasikas', 500.00);

INSERT INTO tblHoiusarve
VALUES (1, 201, 'Mari Maasikas', 1000.00);

select * from tblArveldusarve;
select * from tblHoiusarve;


CREATE PROCEDURE spUlekanne
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION

            UPDATE tblHoiusarve SET Saldo = Saldo + 200
            WHERE KliendiNr = 201

            UPDATE tblArveldusarve SET Saldo = Saldo - 200
            WHERE KliendiNr = 201

        COMMIT TRANSACTION
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION
    END CATCH
END


EXEC spUlekanne;




SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;



ALTER PROCEDURE spUlekanne
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION

            UPDATE tblHoiusarve SET Saldo = Saldo + 1000
            WHERE KliendiNr = 201

            UPDATE tblArveldusarve SET Saldo = Saldo - 1000
            WHERE KliendiNr = 201

        COMMIT TRANSACTION
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION
    END CATCH
END

EXEC spUlekanne;


SELECT * FROM tblArveldusarve;
SELECT * FROM tblHoiusarve;



UPDATE tblHoiusarve SET Saldo = Saldo + 1000
WHERE KliendiNr = 201

UPDATE tblArveldusarve SET Saldo = Saldo - 1000
WHERE KliendiNr = 201



CREATE TABLE tblLadu
(
ToodeId int PRIMARY KEY NOT NULL,
Nimetus nvarchar(50),
Hind decimal(10,2),
Kogus int CHECK (Kogus >= 0)
);


CREATE TABLE tblTellimus
(
ToodeId int PRIMARY KEY NOT NULL,
Nimetus nvarchar(50),
Hind decimal(10,2),
Kogus int
);


INSERT INTO tblLadu
VALUES
(1, 'Klaviatuur', 30.00, 10),
(2, 'Hiir', 20.00, 15),
(3, 'Monitor', 150.00, 5);

INSERT INTO tblTellimus
VALUES
(1, 'Klaviatuur', 30.00, 0),
(2, 'Hiir', 20.00, 0),
(3, 'Monitor', 150.00, 0);


SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;



CREATE PROCEDURE spTellimus
AS
BEGIN
    BEGIN TRY
        BEGIN TRANSACTION

            UPDATE tblTellimus SET Kogus = Kogus + 2
            WHERE ToodeId = 1

            UPDATE tblLadu SET Kogus = Kogus - 2
            WHERE ToodeId = 1

        COMMIT TRANSACTION
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION
        SELECT ERROR_MESSAGE()
    END CATCH
END



EXEC spTellimus;

SELECT * FROM tblLadu;
SELECT * FROM tblTellimus;