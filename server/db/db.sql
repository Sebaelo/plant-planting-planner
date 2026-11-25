CREATE TABLE IF NOT EXISTS categories (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    category TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS plants (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    plant_name TEXT NOT NULL,
    amount_to_plant INTEGER NOT NULL CHECK (amount_to_plant > 0),
    month_to_plant INTEGER NOT NULL CHECK (month_to_plant BETWEEN 1 AND 12),
    planting_advice TEXT NOT NULL,
    category_id INTEGER,
    FOREIGN KEY(category_id) REFERENCES categories(id)
);

INSERT INTO categories (
    category
) VALUES ( 'Ört' ), ('Grönsak'), ('Blomma');

INSERT INTO plants(
    plant_name, amount_to_plant, month_to_plant, planting_advice, category_id
) VALUES ( 'Basilika', 20, 3, 'Förodla inomhus. Fröna bör ligga ytligt på jorden. Låt växa med 25-30cm mellanrum. Håll jorden fuktig. Omplantera gärna nära tomatplantor då de gynnar varandra.', 1),
        ('Dahlia', 10, 3, 'Förodla inomhus. Plantera på ett djup på ca 5-15cm och ett mellanrum på ca 50-80cm. Vattna sparsamt för att undvika röta', 3),
        ('Tomat', 3, 2, 'Förodla inomhus. Fröna läggs 1-2cm djupt och ett avstånd på ca 20cm. Vid omplantering rekommenderas 1 planta per kruka.', 2);
