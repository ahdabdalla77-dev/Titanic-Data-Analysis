CREATE TABLE Dim_Passenger (
    PassengerId INT PRIMARY KEY,
    Name_Clean VARCHAR(255),
    Title VARCHAR(50),
    Sex VARCHAR(10),
    Age FLOAT
);

CREATE TABLE Dim_Class (
    Pclass INT PRIMARY KEY,
    ClassName VARCHAR(50)
);

CREATE TABLE Dim_Geography (
    Embarked CHAR(1) PRIMARY KEY,
    PortName VARCHAR(50)
);

CREATE TABLE Fact_Survival (
    PassengerId INT PRIMARY KEY,
    Survived INT,
    Fare DECIMAL(10, 4),
    SibSp INT,
    Parch INT,
    Pclass INT,
    Embarked CHAR(1),
    FOREIGN KEY (PassengerId) REFERENCES Dim_Passenger(PassengerId),
    FOREIGN KEY (Pclass) REFERENCES Dim_Class(Pclass),
    FOREIGN KEY (Embarked) REFERENCES Dim_Geography(Embarked)
);