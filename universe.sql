CREATE TABLE galaxy (
    galaxy_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    type VARCHAR(50),
    description TEXT,
    discovered_year INTEGER
);

CREATE TABLE star (
    star_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    planet_count INTEGER,
    galaxy_id INTEGER NOT NULL,
    color VARCHAR(30),
    CONSTRAINT fk_star_galaxy FOREIGN KEY (galaxy_id) REFERENCES galaxy(galaxy_id)
);

CREATE TABLE planet (
    planet_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    temperature NUMERIC(4,2),
    alive BOOLEAN,
    star_id INTEGER NOT NULL,
    CONSTRAINT fk_planet_star FOREIGN KEY (star_id) REFERENCES star(star_id)
);

CREATE TABLE moon (
    moon_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    alive BOOLEAN,
    size INTEGER,
    planet_id INTEGER NOT NULL,
    CONSTRAINT fk_moon_planet FOREIGN KEY (planet_id) REFERENCES planet(planet_id)
);

CREATE TABLE asteroid (
    asteroid_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    size INTEGER,
    material VARCHAR(30)
);

INSERT INTO galaxy (name, type, description, discovered_year) VALUES
('Andromeda','Espiral','Galaxia vecina',1924),
('Vía Láctea','Espiral','Nuestra galaxia',0),
('Sombrero','Lenticulares','Forma de sombrero',1912),
('Triángulo','Espiral','Galaxia pequeña',1764),
('Whirlpool','Espiral','Galaxia interactuando',1773),
('Cartwheel','Anillo','Forma de rueda',1941),
('Messier 87','Elíptica','Galaxia gigante',1781),
('Centaurus A','Elíptica','Radio galaxia',1826),
('NGC 1300','Espiral barrada','Con barra central',1835),
('NGC 6744','Espiral','Similar a Vía Láctea',1826),
('NGC 253','Espiral','Galaxia Sculptor',1783),
('NGC 300','Espiral','Pequeña galaxia',1826),
('NGC 2403','Espiral','Grupo M81',1788),
('NGC 3370','Espiral','Usada en supernova',1869),
('NGC 3627','Espiral','Parte del Triplete Leo',1784),
('NGC 4826','Espiral','Galaxia Ojo Negro',1779),
('NGC 6946','Espiral','Galaxia de fuegos artificiales',1917),
('NGC 7331','Espiral','Similar a Vía Láctea',1784),
('NGC 7793','Espiral','Grupo Sculptor',1826),
('IC 342','Espiral','Galaxia oculta',1895);

INSERT INTO star (name, planet_count, galaxy_id, color) VALUES
('Sirius',2,2,'Blanco-azulado'),
('Betelgeuse',0,2,'Rojo'),
('Rigel',3,2,'Azul brillante'),
('Proxima Centauri',1,2,'Rojo tenue'),
('Vega',4,2,'Blanco-azulado'),
('Antares',2,2,'Rojo intenso'),
('Aldebaran',1,2,'Naranja'),
('Altair',2,2,'Blanco'),
('Deneb',3,2,'Blanco-azulado'),
('Polaris',1,2,'Amarillo-blanco'),
('Arcturus',2,2,'Naranja'),
('Spica',3,2,'Azul'),
('Fomalhaut',1,2,'Blanco'),
('Capella',2,2,'Amarillo'),
('Bellatrix',1,2,'Azul'),
('Alnitak',2,2,'Azul'),
('Alnilam',2,2,'Azul'),
('Mintaka',2,2,'Azul'),
('Canopus',3,2,'Blanco'),
('Achernar',2,2,'Azul');

INSERT INTO planet (name, temperature, alive, star_id) VALUES
('Aurelia',28.50,true,1),
('Thalassa',31.20,false,1),
('Erevos',12.00,false,2),
('Nyx',25.75,true,2),
('Zephyria',29.30,true,3),
('Ignis',45.00,false,3),
('Proxima b',28.00,true,4),
('Proxima c',15.00,false,4),
('Lyra',33.40,false,5),
('Cimmeria',21.00,true,6),
('Solara',37.00,false,7),
('Antara',26.00,true,8),
('Orionis',18.50,false,9),
('Helios',40.00,false,10),
('Eden',22.00,true,11),
('Noctis',19.00,true,12),
('Aether',35.00,false,13),
('Gaia',24.00,true,14),
('Chronos',30.00,false,15),
('Lumen',27.00,true,16);

INSERT INTO moon (name, alive, size, planet_id) VALUES
('Selene',false,3400,1),
('Phobos',false,22,2),
('Deimos',false,12,2),
('Lunara',true,1500,3),
('Eos',false,800,3),
('Nereid',false,340,4),
('Galatea',false,160,4),
('Aurora',true,1200,5),
('Umbra',false,600,5),
('Ignara',false,400,6),
('Cinder',false,250,6),
('Nova',true,900,7),
('Stella',false,500,7),
('Crimson',false,300,8),
('Obsidian',false,200,8),
('Lyric',true,700,9),
('Echo',false,350,9),
('Shade',false,180,10),
('Solstice',true,950,11),
('Antaris Minor',false,400,12);

INSERT INTO asteroid (size, material, name) VALUES
(1200,'Hierro-Níquel','Ceres'),
(800,'Silicato','Pallas'),
(500,'Carbonáceo','Vesta'),
(300,'Silicato','Hygiea'),
(250,'Carbonáceo','Eunomia'),
(200,'Hierro-Níquel','Davida'),
(180,'Silicato','Interamnia'),
(160,'Carbonáceo','Sylvia'),
(150,'Silicato','Camilla'),
(140,'Carbonáceo','Euphrosyne'),
(130,'Hierro-Níquel','Bamberga'),
(120,'Silicato','Herculina'),
(110,'Carbonáceo','Juno'),
(100,'Silicato','Iris'),
(95,'Carbonáceo','Flora'),
(90,'Hierro-Níquel','Metis'),
(85,'Silicato','Amphitrite'),
(80,'Carbonáceo','Psyche'),
(75,'Silicato','Europa'),
(70,'Carbonáceo','Kalliope');
