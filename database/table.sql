-- Active: 1773080411410@@127.0.0.1@5432@sante_medicale
CREATE table patient (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(255),
    prenom VARCHAR(255),
    date_naissance DATE NOT NULL,
    genre VARCHAR(1) NOT NULL
);

create table medecin (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(100)
);

create table etablissement (
    id SERIAL PRIMARY KEY,
    libelle VARCHAR(100)
);

create table medicament (
    id SERIAL PRIMARY KEY,
    libelle VARCHAR(100)
);

create table posologie (
    id SERIAL PRIMARY KEY,
    libelle VARCHAR(100)
);

create table ordonnance (
    id SERIAL PRIMARY KEY,
    id_medecin INT NOT NULL REFERENCES medecin (id),
    id_patient INT NOT NULL REFERENCES patient (id),
    id_medecin int
);


create table ordonnance_fille (
    id SERIAL PRIMARY KEY,
    id_ordonnance int not null REFERENCES ordonnance (id),
    id_medicament int REFERENCES medicament (id),
    id_posologie INT REFERENCES posologie (id),
    duree_jours NUMERIC
);

create table consultation (
    id SERIAL PRIMARY KEY,
    id_medecin INT NOT NULL REFERENCES medecin (id),
    id_etablissement INT NOT NULL REFERENCES etablissement (id),
    id_patient INT NOT NULL REFERENCES patient (id),
    daty DATE NOT NULL,
    id_ordonnance INT NOT NULL REFERENCES ordonnance (id)
);