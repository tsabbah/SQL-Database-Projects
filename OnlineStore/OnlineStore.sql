IF DB_ID('store') IS NULL
    CREATE DATABASE store;
GO

USE store;
GO

use store;


create table Products(
ProductID int not null,
ProductName nvarchar(50),
ProductDescription nvarchar(100),
Price decimal,
quantity int,
Photo image,

Primary key(ProductID)

);




create table Customers(
CustomerID int not null,
CustomerName nvarchar(50),
Phone nvarchar(50),
Adress nvarchar(50),
ShippingAdrss nvarchar(100),
UserName nvarchar(100),
UserPassword nvarchar(100),
MoreDeatails nvarchar(200),

primary key(CustomerID)

);





create table Orders(
OrderID int not null,
OrderNo int not null,
CustomerID int not null,
OrderDate DateTime,
TotalPrice decimal,
ShippingMethod nvarchar(200),
OrderStatus nvarchar(30) check(OrderStatus in('Pending','Processing','Shipped','Delivered','Cancelled','Refunded') ),

primary key(OrderID),

constraint FK_OrderInformationID_Customer Foreign key(CustomerID) references Customers(CustomerID)

);




create table OrdersProducts(
ProductID int not null,
OrderID int not null,
Price decimal,
quantity int,

primary key(ProductID,OrderID),

constraint FK_OrdersProducts_Products Foreign key(ProductID) references Products(ProductID),
constraint FK_OrdersProducts_Orders Foreign key(OrderID) references Orders(OrderID)

);




create table Paids(
PaidID int not null,
OrderID int not null,
Amount money,
PaidMethod nvarchar(100),
PaidDate date,

Primary key(PaidID),

constraint FK_Paids_Orders Foreign key(OrderID) references Orders(OrderID)

);


create table ShippingCompany(
ShippingCompanyID int not null,
ShippingName nvarchar(100),
Email nvarchar(100),
Adress nvarchar(200),

 primary key(ShippingCompanyID)

 );






create table Shipping(
ShippingID int not null,
OrdersID int not null,
ShippingCompanyID int not null,
TrackingNumber int,
ShippingStatus nvarchar(100) check( ShippingStatus IN ('In Transit', 'Out for Delivery', 'Delivered', 'Returned to Sender', 'Pending', 'Delayed', 'Lost') ), 
ExpectedDeliveryDate date,
ActualDeliveryDate date,
Notes nvarchar(100),

primary key(ShippingID),

constraint FK_Shipping_Orders Foreign key(OrdersID) references Orders(OrderID),
constraint FK_Shipping_ShippingCompany Foreign key(ShippingCompanyID) references ShippingCompany(ShippingCompanyID)

);




create table ReviewsRatings(
ReviewsRatingsID int not null,
ProductID int not null,
CustomerID int not null,
Review nvarchar(300),
ReviewDate date,
Ratings int check (Ratings Between 1 And 5),

primary key(ReviewsRatingsID),


constraint FK_ReviewsRatings_Product Foreign key(ProductID) references Products(ProductID),
constraint FK_ReviewsRatings_Customers Foreign key(CustomerID) references Customers(CustomerID)

);





