CREATE TABLE Persons (
    person_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    address VARCHAR(255)
);Ы

CREATE TABLE Incidents (
    incident_id INT PRIMARY KEY AUTO_INCREMENT,
    description TEXT,
    incident_date DATE
);

CREATE TABLE Roles (
    role_id INT PRIMARY KEY,
    role_name VARCHAR(50)
);

CREATE TABLE Incident_Participants (
    id INT PRIMARY KEY AUTO_INCREMENT,
    incident_id INT,
    person_id INT,
    role_id INT,
    FOREIGN KEY (incident_id) REFERENCES Incidents(incident_id),
    FOREIGN KEY (person_id) REFERENCES Persons(person_id),
    FOREIGN KEY (role_id) REFERENCES Roles(role_id)
);