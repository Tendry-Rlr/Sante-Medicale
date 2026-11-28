-- Active: 1773080411410@@127.0.0.1@5432@frameworkspring
CREATE table patient(
    id SERIAL PRIMARY KEY,
    nom VARCHAR(255),
    prenom VARCHAR(255),
    date_naissance DATE NOT NULL,
    genre VARCHAR(1) NOT NULL
);