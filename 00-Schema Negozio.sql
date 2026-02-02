CREATE TABLE Clienti (
    id_cliente INT UNSIGNED AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    cognome VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefono VARCHAR(20),
    indirizzo VARCHAR(150),
    PRIMARY KEY (id_cliente)
);



CREATE TABLE Prodotti (
    id_prodotto INT UNSIGNED AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    prezzo DECIMAL(8,2) UNSIGNED NOT NULL,
    scorte_disponibili INT UNSIGNED NOT NULL,
    PRIMARY KEY (id_prodotto)
);



CREATE TABLE Dipendenti (
    id_dipendente INT UNSIGNED AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    cognome VARCHAR(50) NOT NULL,
    ruolo VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    telefono VARCHAR(20),
    PRIMARY KEY (id_dipendente)
);



CREATE TABLE Acquisti (
    id_acquisto INT UNSIGNED AUTO_INCREMENT,
    id_cliente INT UNSIGNED NOT NULL,
    id_prodotto INT UNSIGNED NOT NULL,
    quantita INT UNSIGNED NOT NULL,
    data_acquisto DATE NOT NULL,
    note TEXT,
    PRIMARY KEY (id_acquisto),
    FOREIGN KEY (id_cliente) REFERENCES Clienti(id_cliente),
    FOREIGN KEY (id_prodotto) REFERENCES Prodotti(id_prodotto)
);



CREATE TABLE Stoccaggio (
    id_dipendente INT UNSIGNED NOT NULL,
    id_prodotto INT UNSIGNED NOT NULL,
    reparto VARCHAR(50),
    data_inizio_gestione DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'attivo',
    PRIMARY KEY (id_dipendente, id_prodotto),
    FOREIGN KEY (id_dipendente) REFERENCES Dipendenti(id_dipendente),
    FOREIGN KEY (id_prodotto) REFERENCES Prodotti(id_prodotto)
);