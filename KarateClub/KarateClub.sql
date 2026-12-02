IF DB_ID('KarateClube') IS NULL
    CREATE DATABASE KarateClube;
GO

USE KarateClube;
GO

use KarateClube;


create table ClubMembers(
MemberID int not null,
MemberName nvarchar(50),
Adress nvarchar(50),
Phone nvarchar(50),
EmergencyContact nvarchar(50),
StartDate date,
DueDate date,
MemberStatus nvarchar(50) check(MemberStatus in('Active','Inactive') ),

Primary key(MemberID) 

);



create table Subscription(
SubscriptionID int not null,
MemberID int not null,
SubscriptionStatrtDate date,
SubscriptionDueDate date,
Fees int,
Paid bit,


Primary key(SubscriptionID),

constraint FK_Subscription_Member Foreign key(MemberID) references ClubMembers(MemberID)

);




create table Coach(
CoachID int not null,
CoachName nvarchar(50),
Adress nvarchar(50),
Phone nvarchar(50),
Qualification nvarchar(50),

Primary key(CoachID)

);




create table MembersCoach(
CoachID int not null,
MemberID int not null,

primary key(CoachID,MemberID),

constraint FK_MembersTrainers_Couch Foreign key(CoachID) references Coach(CoachID),
constraint FK_MembersTrainers_Members Foreign key(MemberID) references ClubMembers(MemberID)
);





create table Tests(
TestID int not null,
TestName nvarchar(100),
TestDate date,
CoachID int not null,

Primary Key(TestID),

constraint FK_Tests_Coach Foreign key(CoachID) references Coach(CoachID)

);




create table TestsMembers(
TestsMembersID int not null,
TestID int  not null,
MemberID int  not null,
TestResult nvarchar(100),

primary key(TestsMembersID),

constraint FK_TestSMembers_Test Foreign key(TestID) references Tests(TestID),
constraint FK_TestSMembers_Members Foreign key(MemberID) references ClubMembers(MemberID)

);


create table Ranks(
RankID int not null,
RankName nvarchar(50),
RanksFees decimal,
Primary key(RankID)

);


create table RanksMembers(
RankID int not null,
MemberID int not null,

primary key(RankID,MemberID),

constraint FK_RanksMembers_RankID Foreign key(RankID) references Ranks(RankID),
constraint FK_RanksMembers_Members Foreign key(MemberID) references ClubMembers(MemberID)

);



create table PaidMembers(
PaidMembersID int not null,
MemberID int not null,
Amount Decimal,
PaidDate date,
PaidMethod nvarchar(100),

primary key(PaidMembersID),

constraint FK_PaidMembers_ClubMembers Foreign key(MemberID) references ClubMembers(MemberID)

);



create table PaidTests(
PaidTestsID int not null,
Amount Decimal,
PaidDate date,
PaidMethod nvarchar(100),
TestsMembersID int not null,

primary key(PaidTestsID),

constraint FK_PaidTests_TestSMembers Foreign key(TestsMembersID) references TestsMembers(TestsMembersID)

);

