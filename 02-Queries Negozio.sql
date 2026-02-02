#Tutti i clienti e gli acquisti inerenti, possibilità di trovare anche chi non ha fatto nemmeno un acquisto
SELECT c.id_cliente, c.nome, c.cognome, a.id_prodotto, a.quantita, a.data_acquisto
FROM Clienti c
LEFT JOIN Acquisti a ON c.id_cliente = a.id_cliente
ORDER BY c.id_cliente, a.data_acquisto;

#Tutti i prodotti, quando, quanto e da chi sono stati acquistati, possibilità di trovare anche se non acquistati
SELECT p.id_prodotto, p.nome, p.categoria, a.id_cliente, a.quantita
FROM Prodotti p
LEFT JOIN Acquisti a ON p.id_prodotto = a.id_prodotto
ORDER BY p.id_prodotto;

#Quali prodotti sono stati acquistati e da chi
SELECT p.id_prodotto, p.nome, c.id_cliente, c.nome AS cliente_nome, a.quantita
FROM Prodotti p
INNER JOIN Acquisti a ON p.id_prodotto = a.id_prodotto
INNER JOIN Clienti c ON a.id_cliente = c.id_cliente
ORDER BY p.id_prodotto, c.id_cliente;

#Totale spesa di ciascun cliente
SELECT c.id_cliente, c.nome, c.cognome, 
       IFNULL(SUM(a.quantita * p.prezzo), 0) AS totale_speso
FROM Clienti c
LEFT JOIN Acquisti a ON c.id_cliente = a.id_cliente
LEFT JOIN Prodotti p ON a.id_prodotto = p.id_prodotto
GROUP BY c.id_cliente, c.nome, c.cognome
ORDER BY totale_speso DESC;

#Prodotti che non sono mai stati acquistati
SELECT p.id_prodotto, p.nome, p.scorte_disponibili
FROM Prodotti p
LEFT JOIN Acquisti a ON p.id_prodotto = a.id_prodotto
WHERE a.id_acquisto IS NULL;

#Dipendenti e prodotti gestiti da ognuno
SELECT d.id_dipendente, d.nome, d.cognome, s.id_prodotto, p.nome AS prodotto_nome, s.reparto
FROM Dipendenti d
LEFT JOIN Stoccaggio s ON d.id_dipendente = s.id_dipendente
LEFT JOIN Prodotti p ON s.id_prodotto = p.id_prodotto
ORDER BY d.id_dipendente;

#Prodotti che non hanno magazziniere
SELECT p.id_prodotto, p.nome
FROM Prodotti p
LEFT JOIN Stoccaggio s ON p.id_prodotto = s.id_prodotto
WHERE s.id_dipendente IS NULL;

#Top 5 dei prodotti più venduti
SELECT p.id_prodotto, p.nome, SUM(a.quantita) AS totale_venduto
FROM Prodotti p
INNER JOIN Acquisti a ON p.id_prodotto = a.id_prodotto
GROUP BY p.id_prodotto, p.nome
ORDER BY totale_venduto DESC
LIMIT 5;

#Dipendenti che hanno più prodotti assegnati
SELECT d.id_dipendente, d.nome, d.cognome, COUNT(s.id_prodotto) AS prodotti_gestiti
FROM Dipendenti d
LEFT JOIN Stoccaggio s ON d.id_dipendente = s.id_dipendente
GROUP BY d.id_dipendente, d.nome, d.cognome
ORDER BY prodotti_gestiti DESC;

#Prodotti che hanno più dipendenti assegnati
SELECT p.id_prodotto, p.nome, COUNT(s.id_dipendente) AS dipendenti_assegnati
FROM Prodotti p
INNER JOIN Stoccaggio s ON p.id_prodotto = s.id_prodotto
GROUP BY p.id_prodotto, p.nome
HAVING dipendenti_assegnati > 1
ORDER BY dipendenti_assegnati DESC;

