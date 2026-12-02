IF DB_ID('CarRental') IS NULL
    CREATE DATABASE CarRental;
GO

USE CarRental;
GO

use CarRental;


create table Customers(
CustomerID int not null,
Phone nvarchar(20),
CarLicense nvarchar(20),

 primary key(CustomerID)

 );


 create table Cars(
 CarsID int not null,
 Made nvarchar(50),
 ModelCar nvarchar(50),
 YearMade int,
 DistanceTraveled decimal,
 DailyRentalPrice decimal,
 FuelType nvarchar(20) check(FuelType in('Gasoline','Diesel','Electricity','Hybrid'),
 PlateNumber nvarchar(50) unique,
 VehicleCategory nvarchar(50),

 Primary key(CarsID)

 );



 create table BookedCars(
 BookedCarsID int not null,
 CarsID int not null,
 CustomerID int not null,
 RentalStartDate date,
 RentalEndDate date,

 PickUpLocation nvarchar(30),
 EstimatedRentalDays As (RentalEndDate-RentalStartDate),
 EstimatedTotalAmountDue decimal,
 InitialVehicleInspectionNotesAtHandOver nvarchar(200),

 primary key(BookedCarsID),

 constraint FK_BookedCars_CustomerID Foreign key(CustomerID) references Customers(CustomerID),
 constraint FK_BookedCars_Carس Foreign key(CarsID) references Cars(CarsID)

 );





 create table Paid(
 PaidID int not null,
 BookedCarsID int not null,
 Amount decimal,
 DetailsPaid nvarchar(100),

 primary key(PaidID),

 constraint FK_Paid_BookedCars Foreign key(BookedCarsID) references BookedCars(BookedCarsID)


 );



 create table ReturnCar(
 ReturnCarID int not null,
 BookedCarsID int not null,
 ReturnDate date,
 RentalDays int,
 FinalVehicleInspectionNotesAtReturn nvarchar(200),
 DetermineAdditionalFees money,
 FinalActualAmountDue decimal,
 RemainingBalance decimal,
 IsRefundRequired bit,
 CurrentOdometerReading int,
 DistanceTraveledDuringRental decimal,

 primary key(ReturnCarID),

 constraint FK_ReturnCar_BookedCars Foreign key(BookedCarsID) references BookedCars(BookedCarsID)

  );