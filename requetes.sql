#Creation de la base de donnee

CREATE DATABASE GESTION;

# Selectionner la base de donnee

USE GESTION;

# Creation de la table Client 

CREATE TABLE client(ID_client INT PRIMARY KEY AUTO_INCREMENT,Nom VARCHAR(200) NOT NULL,Telephone_client VARCHAR(20));

#Creation de la table Compte

CREATE TABLE compte(ID_compte INT PRIMARY KEY AUTO_INCREMENT,ID_CLIENT INT,Mot_passe VARCHAR(20) NOT NULL,Solde_client INT NOT NULL,FOREIGN KEY(ID_CLIENT) REFERENCES client(ID_client));

#Creation de la table Transaction

CREATE TABLE Transaction(ID_transaction INT PRIMARY KEY AUTO_INCREMENT,Date_transaction DATETIME DEFAULT CURRENT_TIMESTAMP,Type_Transaction VARCHAR(255),ID_compte INT,FOREIGN KEY(ID_compte)REFERENCES compte(ID_compte));

#Creation d un Client

INSERT INTO client(ID_client,Nom,Telephone_client)VALUES(1,"Emmanuel","681140995");


#Creation d un compte 

 INSERT INTO compte(ID_compte,ID_CLIENT,Mot_passe,Solde_client)VALUES(1,1,"1",1000);
 
 # Creation d une Transaction
 
 INSERT INTO Transaction (ID_Transaction,Date_transaction,Type_Transaction,ID_compte)VALUES(1,NOW(),"depot",1);

# Montrer la table Client

select * from client;
 
#montrer la table Compte

select * from compte;


# Montrer la table transaction

SELECT * FROM Transaction;
