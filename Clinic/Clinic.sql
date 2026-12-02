IF DB_ID('Clinic') IS NULL
    CREATE DATABASE Clinic;
GO

USE Clinic;
GO

use Clinic;


create table Person(
PersonID int not null,
name varchar(100) not null,
Birthday date,
Gender Varchar(20) check (Gender in ('Male','Female')),
phone varchar(20),
email varchar(50) unique,
Adress varchar(50),
primary key(PersonID) );


create table Patients(
PatientID int not null,
Primary key (PatientID),
constraint FK_Patients_Person Foreign key(PatientID) references Person(PersonID)   );


create table Doctors(
DoctorID int not null,
Major varchar(30),
primary key (DoctorID),
constraint FK_Doctor_Person Foreign Key (DoctorID) references Person (PersonID)   );



create table AppointmentsStatus(
AppointmentsStatusID int not null,
Status varchar(30),
primary key (AppointmentsStatusID) );





create table Appointments(
AppointmentsID int not null,
DateAppointments date,
AppointmentsTime Time,
DoctorID int ,
PatientsID int,
AppointmentsStatus int ,

primary key (AppointmentsID),

constraint FK_Appointments_Doctor Foreign key(DoctorID) references Doctors(DoctorID),
constraint FK_Appointments_Patients Foreign key(PatientsID) references Patients(PatientID),
constraint FK_Appointments_AppointmentsStatus Foreign key(AppointmentsStatus) references AppointmentsStatus(AppointmentsStatusID)

);


create table Medications(
MedicationsID int not null,
Name varchar(20),
primary key (MedicationsID) );



create table MedicalRecords(
MedicalRecordsID int not null,
Diagnosis varchar(200),
VisitDescription varchar(200),
Notes varchar(300),
DoctorID int,
PatientsID int,
AppointmentsID INT,

primary key (MedicalRecordsID),


constraint FK_MedicalRecords_Appointments FOREIGN KEY (AppointmentsID) REFERENCES Appointments(AppointmentsID),
constraint FK_MedicalRecords_Doctor Foreign key(DoctorID) references Doctors(DoctorID),
constraint FK_MedicalRecords_Patients Foreign key(PatientsID) references Patients(PatientID) );


create table RecordMedications(
MedicationsID int,
MedicalRecordsID int,
primary key(MedicationsID,MedicalRecordsID),
constraint FK_RecordMedicationsId_Medications Foreign key(MedicationsID) references Medications(MedicationsID),
constraint FK_Medications_MedicalRecords Foreign key(MedicalRecordsID) references MedicalRecords(MedicalRecordsID) );




create table Prescription(
PrescriptionID int not null,
DescriptionVisit varchar(30),
Dose varchar(50),
Repetition varchar(70),
StartDate date,
EndDate date,
SpecialNotes varchar(200),
MedicalRecordsID int,

Primary key(PrescriptionID),
Constraint FK_Prescription_MedicalRecords foreign key(MedicalRecordsID) references MedicalRecords(MedicalRecordsID) );


create table Payments(
PaymentID int not null,
PaymentDate date,
PaymentMethod varchar(20),
AmountPaid float,
Notes varchar(200),
AppointmentsID INT,
PatientID int,

Primary key(PaymentID),
Constraint FK_Payments_Patients foreign key(PatientID) references Patients(PatientID),
CONSTRAINT FK_Payments_Appointments FOREIGN KEY (AppointmentsID) REFERENCES Appointments(AppointmentsID)  );