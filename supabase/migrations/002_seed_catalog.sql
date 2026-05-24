-- ============================================================
-- SEED: Álbum Panini Copa do Mundo 2026
-- Fonte: CNN Brasil (ordem exata do álbum físico)
-- ============================================================

-- Seção especial FWC
insert into teams (id, name, "group") values ('FWC', 'FIFA World Cup', 'FWC') on conflict do nothing;

-- Grupo A
insert into teams (id, name, "group") values
  ('MEX', 'México',            'A'),
  ('ZAF', 'África do Sul',     'A'),
  ('KOR', 'Coreia do Sul',     'A'),
  ('CZE', 'República Tcheca',  'A')
on conflict do nothing;

-- Grupo B
insert into teams (id, name, "group") values
  ('CAN', 'Canadá',                  'B'),
  ('BIH', 'Bósnia e Herzegovina',    'B'),
  ('QAT', 'Catar',                   'B'),
  ('SUI', 'Suíça',                   'B')
on conflict do nothing;

-- Grupo C
insert into teams (id, name, "group") values
  ('BRA', 'Brasil',    'C'),
  ('MAR', 'Marrocos',  'C'),
  ('HAI', 'Haiti',     'C'),
  ('SCO', 'Escócia',   'C')
on conflict do nothing;

-- Grupo D
insert into teams (id, name, "group") values
  ('USA', 'Estados Unidos',  'D'),
  ('PAR', 'Paraguai',        'D'),
  ('AUS', 'Austrália',       'D'),
  ('TUR', 'Turquia',         'D')
on conflict do nothing;

-- Grupo E
insert into teams (id, name, "group") values
  ('GER', 'Alemanha',        'E'),
  ('CUW', 'Curaçao',         'E'),
  ('CIV', 'Costa do Marfim', 'E'),
  ('ECU', 'Equador',         'E')
on conflict do nothing;

-- Grupo F
insert into teams (id, name, "group") values
  ('NED', 'Holanda',   'F'),
  ('JPN', 'Japão',     'F'),
  ('SWE', 'Suécia',    'F'),
  ('TUN', 'Tunísia',   'F')
on conflict do nothing;

-- Grupo G
insert into teams (id, name, "group") values
  ('BEL', 'Bélgica',     'G'),
  ('EGY', 'Egito',       'G'),
  ('IRN', 'Irã',         'G'),
  ('NZL', 'Nova Zelândia','G')
on conflict do nothing;

-- Grupo H
insert into teams (id, name, "group") values
  ('ESP', 'Espanha',     'H'),
  ('CPV', 'Cabo Verde',  'H'),
  ('KSA', 'Arábia Saudita','H'),
  ('URY', 'Uruguai',     'H')
on conflict do nothing;

-- Grupo I
insert into teams (id, name, "group") values
  ('FRA', 'França',   'I'),
  ('SEN', 'Senegal',  'I'),
  ('IRQ', 'Iraque',   'I'),
  ('NOR', 'Noruega',  'I')
on conflict do nothing;

-- Grupo J
insert into teams (id, name, "group") values
  ('ARG', 'Argentina',  'J'),
  ('ALG', 'Argélia',    'J'),
  ('AUT', 'Áustria',    'J'),
  ('JOR', 'Jordânia',   'J')
on conflict do nothing;

-- Grupo K
insert into teams (id, name, "group") values
  ('POR', 'Portugal',               'K'),
  ('COD', 'Rep. Democrática do Congo','K'),
  ('UZB', 'Uzbequistão',            'K'),
  ('COL', 'Colômbia',               'K')
on conflict do nothing;

-- Grupo L
insert into teams (id, name, "group") values
  ('ENG', 'Inglaterra',  'L'),
  ('CRO', 'Croácia',     'L'),
  ('GHA', 'Gana',        'L'),
  ('PAN', 'Panamá',      'L')
on conflict do nothing;

-- ============================================================
-- FIGURINHAS ESPECIAIS FWC
-- ============================================================
insert into stickers (id, team_id, number, player_name, is_special) values
  ('FWC-0',  'FWC', 0,  'We Are Panini',      true),
  ('FWC-1',  'FWC', 1,  'Emblema Oficial',    true),
  ('FWC-2',  'FWC', 2,  'Emblema Oficial',    true),
  ('FWC-3',  'FWC', 3,  'Mascotes Oficiais',  true),
  ('FWC-4',  'FWC', 4,  'Mascotes Oficiais',  true),
  ('FWC-5',  'FWC', 5,  'Troféu FIFA',        true),
  ('FWC-6',  'FWC', 6,  'Troféu FIFA',        true),
  ('FWC-7',  'FWC', 7,  'Estadio Azteca',     true),
  ('FWC-8',  'FWC', 8,  'AT&T Stadium',       true),
  ('FWC-9',  'FWC', 9,  'Rose Bowl',          true),
  ('FWC-10', 'FWC', 10, 'MetLife Stadium',    true),
  ('FWC-11', 'FWC', 11, 'SoFi Stadium',       true),
  ('FWC-12', 'FWC', 12, 'Levi''s Stadium',     true),
  ('FWC-13', 'FWC', 13, 'Arrowhead Stadium',  true),
  ('FWC-14', 'FWC', 14, 'Mercedes-Benz Stad.',true),
  ('FWC-15', 'FWC', 15, 'Allegiant Stadium',  true),
  ('FWC-16', 'FWC', 16, 'BC Place',           true),
  ('FWC-17', 'FWC', 17, 'BMO Field',          true),
  ('FWC-18', 'FWC', 18, 'Estádio Guadalajara',true),
  ('FWC-19', 'FWC', 19, 'Estádio Monterrey',  true)
on conflict do nothing;

-- ============================================================
-- JOGADORES POR SELEÇÃO (numeração 1–20; posição 13 = Foto do Time)
-- ============================================================

-- ALG - Argélia
insert into stickers (id, team_id, number, player_name, is_special) values
  ('ALG-1'     , 'ALG',  1, 'Escudo Argélia', true),
  ('ALG-2'     , 'ALG',  2, 'Alexis Guendouz', false),
  ('ALG-3'     , 'ALG',  3, 'Ramy Bensebaini', false),
  ('ALG-4'     , 'ALG',  4, 'Youcef Atal', false),
  ('ALG-5'     , 'ALG',  5, 'Rayan Aït-Nouri', false),
  ('ALG-6'     , 'ALG',  6, 'Mohamed Amine Tougai', false),
  ('ALG-7'     , 'ALG',  7, 'Aïssa Mandi', false),
  ('ALG-8'     , 'ALG',  8, 'Ismael Bennacer', false),
  ('ALG-9'     , 'ALG',  9, 'Houssem Aouar', false),
  ('ALG-10'    , 'ALG', 10, 'Hicham Boudaoui', false),
  ('ALG-11'    , 'ALG', 11, 'Ramiz Zerrouki', false),
  ('ALG-12'    , 'ALG', 12, 'Nabil Bentaleb', false),
  ('ALG-13'    , 'ALG', 13, 'Foto do Time', true),
  ('ALG-14'    , 'ALG', 14, 'Farès Chaibi', false),
  ('ALG-15'    , 'ALG', 15, 'Riyad Mahrez', false),
  ('ALG-16'    , 'ALG', 16, 'Said Benrahma', false),
  ('ALG-17'    , 'ALG', 17, 'Anis Hadj Moussa', false),
  ('ALG-18'    , 'ALG', 18, 'Amine Gouiri', false),
  ('ALG-19'    , 'ALG', 19, 'Baghdad Bounedjah', false),
  ('ALG-20'    , 'ALG', 20, 'Mohammed Amoura', false)
on conflict do nothing;

-- ARG - Argentina
insert into stickers (id, team_id, number, player_name, is_special) values
  ('ARG-1'     , 'ARG',  1, 'Escudo Argentina', true),
  ('ARG-2'     , 'ARG',  2, 'Emiliano Martínez', false),
  ('ARG-3'     , 'ARG',  3, 'Nahuel Molina', false),
  ('ARG-4'     , 'ARG',  4, 'Cristian Romero', false),
  ('ARG-5'     , 'ARG',  5, 'Nicolás Otamendi', false),
  ('ARG-6'     , 'ARG',  6, 'Nicolás Tagliafico', false),
  ('ARG-7'     , 'ARG',  7, 'Leonardo Balerdi', false),
  ('ARG-8'     , 'ARG',  8, 'Enzo Fernández', false),
  ('ARG-9'     , 'ARG',  9, 'Alexis Mac Allister', false),
  ('ARG-10'    , 'ARG', 10, 'Rodrigo De Paul', false),
  ('ARG-11'    , 'ARG', 11, 'Exequiel Palacios', false),
  ('ARG-12'    , 'ARG', 12, 'Leandro Paredes', false),
  ('ARG-13'    , 'ARG', 13, 'Foto do Time', true),
  ('ARG-14'    , 'ARG', 14, 'Nico Paz', false),
  ('ARG-15'    , 'ARG', 15, 'Franco Mastantuono', false),
  ('ARG-16'    , 'ARG', 16, 'Nico González', false),
  ('ARG-17'    , 'ARG', 17, 'Lionel Messi', false),
  ('ARG-18'    , 'ARG', 18, 'Lautaro Martínez', false),
  ('ARG-19'    , 'ARG', 19, 'Julián Álvarez', false),
  ('ARG-20'    , 'ARG', 20, 'Giuliano Simeone', false)
on conflict do nothing;

-- AUS - Austrália
insert into stickers (id, team_id, number, player_name, is_special) values
  ('AUS-1'     , 'AUS',  1, 'Escudo Austrália', true),
  ('AUS-2'     , 'AUS',  2, 'Mathew Ryan', false),
  ('AUS-3'     , 'AUS',  3, 'Joe Gauci', false),
  ('AUS-4'     , 'AUS',  4, 'Harry Souttar', false),
  ('AUS-5'     , 'AUS',  5, 'Alessandro Circati', false),
  ('AUS-6'     , 'AUS',  6, 'Jordan Bos', false),
  ('AUS-7'     , 'AUS',  7, 'Aziz Behich', false),
  ('AUS-8'     , 'AUS',  8, 'Cameron Burgess', false),
  ('AUS-9'     , 'AUS',  9, 'Lewis Miller', false),
  ('AUS-10'    , 'AUS', 10, 'Milos Degenek', false),
  ('AUS-11'    , 'AUS', 11, 'Jackson Irvine', false),
  ('AUS-12'    , 'AUS', 12, 'Riley McGree', false),
  ('AUS-13'    , 'AUS', 13, 'Foto do Time', true),
  ('AUS-14'    , 'AUS', 14, 'Aiden O''Neill', false),
  ('AUS-15'    , 'AUS', 15, 'Connor Metcalfe', false),
  ('AUS-16'    , 'AUS', 16, 'Patrick Yazbek', false),
  ('AUS-17'    , 'AUS', 17, 'Craig Goodwin', false),
  ('AUS-18'    , 'AUS', 18, 'Kusini Yengi', false),
  ('AUS-19'    , 'AUS', 19, 'Nestory Irankunda', false),
  ('AUS-20'    , 'AUS', 20, 'Mohamed Touré', false)
on conflict do nothing;

-- AUT - Áustria
insert into stickers (id, team_id, number, player_name, is_special) values
  ('AUT-1'     , 'AUT',  1, 'Escudo Áustria', true),
  ('AUT-2'     , 'AUT',  2, 'Alexander Schlager', false),
  ('AUT-3'     , 'AUT',  3, 'Patrick Pentz', false),
  ('AUT-4'     , 'AUT',  4, 'David Alaba', false),
  ('AUT-5'     , 'AUT',  5, 'Kevin Danso', false),
  ('AUT-6'     , 'AUT',  6, 'Philipp Lienhart', false),
  ('AUT-7'     , 'AUT',  7, 'Stefan Posch', false),
  ('AUT-8'     , 'AUT',  8, 'Phillipp Mwene', false),
  ('AUT-9'     , 'AUT',  9, 'Alexander Prass', false),
  ('AUT-10'    , 'AUT', 10, 'Xaver Schlager', false),
  ('AUT-11'    , 'AUT', 11, 'Marcel Sabitzer', false),
  ('AUT-12'    , 'AUT', 12, 'Konrad Laimer', false),
  ('AUT-13'    , 'AUT', 13, 'Foto do Time', true),
  ('AUT-14'    , 'AUT', 14, 'Florian Grillitsch', false),
  ('AUT-15'    , 'AUT', 15, 'Nicolas Seiwald', false),
  ('AUT-16'    , 'AUT', 16, 'Romano Schmid', false),
  ('AUT-17'    , 'AUT', 17, 'Patrick Wimmer', false),
  ('AUT-18'    , 'AUT', 18, 'Christoph Baumgartner', false),
  ('AUT-19'    , 'AUT', 19, 'Michael Gregoritsch', false),
  ('AUT-20'    , 'AUT', 20, 'Marko Arnautović', false)
on conflict do nothing;

-- BEL - Bélgica
insert into stickers (id, team_id, number, player_name, is_special) values
  ('BEL-1'     , 'BEL',  1, 'Escudo Bélgica', true),
  ('BEL-2'     , 'BEL',  2, 'Thibaut Courtois', false),
  ('BEL-3'     , 'BEL',  3, 'Arthur Theate', false),
  ('BEL-4'     , 'BEL',  4, 'Timothy Castagne', false),
  ('BEL-5'     , 'BEL',  5, 'Zeno Debast', false),
  ('BEL-6'     , 'BEL',  6, 'Brandon Mechele', false),
  ('BEL-7'     , 'BEL',  7, 'Maxim De Cuyper', false),
  ('BEL-8'     , 'BEL',  8, 'Thomas Meunier', false),
  ('BEL-9'     , 'BEL',  9, 'Youri Tielemans', false),
  ('BEL-10'    , 'BEL', 10, 'Amadou Onana', false),
  ('BEL-11'    , 'BEL', 11, 'Nicolas Raskin', false),
  ('BEL-12'    , 'BEL', 12, 'Alexis Saelemaekers', false),
  ('BEL-13'    , 'BEL', 13, 'Foto do Time', true),
  ('BEL-14'    , 'BEL', 14, 'Hans Vanaken', false),
  ('BEL-15'    , 'BEL', 15, 'Kevin De Bruyne', false),
  ('BEL-16'    , 'BEL', 16, 'Jérémy Doku', false),
  ('BEL-17'    , 'BEL', 17, 'Charles De Ketelaere', false),
  ('BEL-18'    , 'BEL', 18, 'Leandro Trossard', false),
  ('BEL-19'    , 'BEL', 19, 'Loïs Openda', false),
  ('BEL-20'    , 'BEL', 20, 'Romelu Lukaku', false)
on conflict do nothing;

-- BIH - Bósnia e Herzegovina
insert into stickers (id, team_id, number, player_name, is_special) values
  ('BIH-1'     , 'BIH',  1, 'Escudo Bósnia', true),
  ('BIH-2'     , 'BIH',  2, 'Nikola Vasilj', false),
  ('BIH-3'     , 'BIH',  3, 'Amar Dedić', false),
  ('BIH-4'     , 'BIH',  4, 'Sead Kolašinac', false),
  ('BIH-5'     , 'BIH',  5, 'Tarik Muharemović', false),
  ('BIH-6'     , 'BIH',  6, 'Nihad Mujakić', false),
  ('BIH-7'     , 'BIH',  7, 'Nikola Katić', false),
  ('BIH-8'     , 'BIH',  8, 'Amir Hadžiahmetović', false),
  ('BIH-9'     , 'BIH',  9, 'Benjamin Tahirović', false),
  ('BIH-10'    , 'BIH', 10, 'Armin Gigović', false),
  ('BIH-11'    , 'BIH', 11, 'Ivan Šunjić', false),
  ('BIH-12'    , 'BIH', 12, 'Ivan Bašić', false),
  ('BIH-13'    , 'BIH', 13, 'Foto do Time', true),
  ('BIH-14'    , 'BIH', 14, 'Dženis Burnić', false),
  ('BIH-15'    , 'BIH', 15, 'Esmir Bajraktarević', false),
  ('BIH-16'    , 'BIH', 16, 'Amar Memić', false),
  ('BIH-17'    , 'BIH', 17, 'Ermedin Demirović', false),
  ('BIH-18'    , 'BIH', 18, 'Edin Džeko', false),
  ('BIH-19'    , 'BIH', 19, 'Samed Baždar', false),
  ('BIH-20'    , 'BIH', 20, 'Haris Tabaković', false)
on conflict do nothing;

-- BRA - Brasil
insert into stickers (id, team_id, number, player_name, is_special) values
  ('BRA-1'     , 'BRA',  1, 'Escudo Brasil', true),
  ('BRA-2'     , 'BRA',  2, 'Alisson', false),
  ('BRA-3'     , 'BRA',  3, 'Bento', false),
  ('BRA-4'     , 'BRA',  4, 'Marquinhos', false),
  ('BRA-5'     , 'BRA',  5, 'Éder Militão', false),
  ('BRA-6'     , 'BRA',  6, 'Gabriel Magalhães', false),
  ('BRA-7'     , 'BRA',  7, 'Danilo', false),
  ('BRA-8'     , 'BRA',  8, 'Wesley', false),
  ('BRA-9'     , 'BRA',  9, 'Lucas Paquetá', false),
  ('BRA-10'    , 'BRA', 10, 'Casemiro', false),
  ('BRA-11'    , 'BRA', 11, 'Bruno Guimarães', false),
  ('BRA-12'    , 'BRA', 12, 'Luiz Henrique', false),
  ('BRA-13'    , 'BRA', 13, 'Foto do Time', true),
  ('BRA-14'    , 'BRA', 14, 'Vinícius Júnior', false),
  ('BRA-15'    , 'BRA', 15, 'Rodrygo', false),
  ('BRA-16'    , 'BRA', 16, 'João Pedro', false),
  ('BRA-17'    , 'BRA', 17, 'Matheus Cunha', false),
  ('BRA-18'    , 'BRA', 18, 'Gabriel Martinelli', false),
  ('BRA-19'    , 'BRA', 19, 'Raphinha', false),
  ('BRA-20'    , 'BRA', 20, 'Estêvão', false)
on conflict do nothing;

-- CAN - Canadá
insert into stickers (id, team_id, number, player_name, is_special) values
  ('CAN-1'     , 'CAN',  1, 'Escudo Canadá', true),
  ('CAN-2'     , 'CAN',  2, 'Dayne St. Clair', false),
  ('CAN-3'     , 'CAN',  3, 'Alphonso Davies', false),
  ('CAN-4'     , 'CAN',  4, 'Alistair Johnston', false),
  ('CAN-5'     , 'CAN',  5, 'Samuel Adekugbe', false),
  ('CAN-6'     , 'CAN',  6, 'Richie Laryea', false),
  ('CAN-7'     , 'CAN',  7, 'Derek Cornelius', false),
  ('CAN-8'     , 'CAN',  8, 'Moïse Bombito', false),
  ('CAN-9'     , 'CAN',  9, 'Kamal Miller', false),
  ('CAN-10'    , 'CAN', 10, 'Stephen Eustáquio', false),
  ('CAN-11'    , 'CAN', 11, 'Ismaël Koné', false),
  ('CAN-12'    , 'CAN', 12, 'Jonathan Osorio', false),
  ('CAN-13'    , 'CAN', 13, 'Foto do Time', true),
  ('CAN-14'    , 'CAN', 14, 'Jacob Shaffelburg', false),
  ('CAN-15'    , 'CAN', 15, 'Mathieu Choinière', false),
  ('CAN-16'    , 'CAN', 16, 'Niko Sigur', false),
  ('CAN-17'    , 'CAN', 17, 'Tajon Buchanan', false),
  ('CAN-18'    , 'CAN', 18, 'Liam Millar', false),
  ('CAN-19'    , 'CAN', 19, 'Cyle Larin', false),
  ('CAN-20'    , 'CAN', 20, 'Jonathan David', false)
on conflict do nothing;

-- CIV - Costa do Marfim
insert into stickers (id, team_id, number, player_name, is_special) values
  ('CIV-1'     , 'CIV',  1, 'Escudo Costa do Marfim', true),
  ('CIV-2'     , 'CIV',  2, 'Yahia Fofana', false),
  ('CIV-3'     , 'CIV',  3, 'Ghislain Konan', false),
  ('CIV-4'     , 'CIV',  4, 'Wilfried Singo', false),
  ('CIV-5'     , 'CIV',  5, 'Odilon Kossounou', false),
  ('CIV-6'     , 'CIV',  6, 'Evan Ndicka', false),
  ('CIV-7'     , 'CIV',  7, 'Willy Boly', false),
  ('CIV-8'     , 'CIV',  8, 'Emmanuel Agbadou', false),
  ('CIV-9'     , 'CIV',  9, 'Ousmane Diomande', false),
  ('CIV-10'    , 'CIV', 10, 'Franck Kessié', false),
  ('CIV-11'    , 'CIV', 11, 'Seko Fofana', false),
  ('CIV-12'    , 'CIV', 12, 'Ibrahim Sangaré', false),
  ('CIV-13'    , 'CIV', 13, 'Foto do Time', true),
  ('CIV-14'    , 'CIV', 14, 'Jean-Philippe Gbamin', false),
  ('CIV-15'    , 'CIV', 15, 'Amad Diallo', false),
  ('CIV-16'    , 'CIV', 16, 'Sébastien Haller', false),
  ('CIV-17'    , 'CIV', 17, 'Simon Adingra', false),
  ('CIV-18'    , 'CIV', 18, 'Yan Diomande', false),
  ('CIV-19'    , 'CIV', 19, 'Evann Guessand', false),
  ('CIV-20'    , 'CIV', 20, 'Oumar Diakité', false)
on conflict do nothing;

-- COD - Rep. Democrática do Congo
insert into stickers (id, team_id, number, player_name, is_special) values
  ('COD-1'     , 'COD',  1, 'Escudo R.D. Congo', true),
  ('COD-2'     , 'COD',  2, 'Lionel Mpasi', false),
  ('COD-3'     , 'COD',  3, 'Aaron Wan-Bissaka', false),
  ('COD-4'     , 'COD',  4, 'Axel Tuanzebe', false),
  ('COD-5'     , 'COD',  5, 'Arthur Masuaku', false),
  ('COD-6'     , 'COD',  6, 'Chancel Mbemba', false),
  ('COD-7'     , 'COD',  7, 'Joris Kayembe', false),
  ('COD-8'     , 'COD',  8, 'Charles Pickel', false),
  ('COD-9'     , 'COD',  9, 'Ngal''ayel Mukau', false),
  ('COD-10'    , 'COD', 10, 'Edo Kayembe', false),
  ('COD-11'    , 'COD', 11, 'Samuel Moutoussamy', false),
  ('COD-12'    , 'COD', 12, 'Noah Sadiki', false),
  ('COD-13'    , 'COD', 13, 'Foto do Time', true),
  ('COD-14'    , 'COD', 14, 'Théo Bongonda', false),
  ('COD-15'    , 'COD', 15, 'Meschack Elia', false),
  ('COD-16'    , 'COD', 16, 'Yoane Wissa', false),
  ('COD-17'    , 'COD', 17, 'Brian Cipenga', false),
  ('COD-18'    , 'COD', 18, 'Fiston Mayele', false),
  ('COD-19'    , 'COD', 19, 'Cédric Bakambu', false),
  ('COD-20'    , 'COD', 20, 'Nathanaël Mbuku', false)
on conflict do nothing;

-- COL - Colômbia
insert into stickers (id, team_id, number, player_name, is_special) values
  ('COL-1'     , 'COL',  1, 'Escudo Colômbia', true),
  ('COL-2'     , 'COL',  2, 'Camilo Vargas', false),
  ('COL-3'     , 'COL',  3, 'David Ospina', false),
  ('COL-4'     , 'COL',  4, 'Dávinson Sánchez', false),
  ('COL-5'     , 'COL',  5, 'Yerry Mina', false),
  ('COL-6'     , 'COL',  6, 'Daniel Muñoz', false),
  ('COL-7'     , 'COL',  7, 'Johan Mojica', false),
  ('COL-8'     , 'COL',  8, 'Jhon Lucumí', false),
  ('COL-9'     , 'COL',  9, 'Santiago Arias', false),
  ('COL-10'    , 'COL', 10, 'Jefferson Lerma', false),
  ('COL-11'    , 'COL', 11, 'Kevin Castaño', false),
  ('COL-12'    , 'COL', 12, 'Richard Ríos', false),
  ('COL-13'    , 'COL', 13, 'Foto do Time', true),
  ('COL-14'    , 'COL', 14, 'James Rodríguez', false),
  ('COL-15'    , 'COL', 15, 'Juan Fernando Quintero', false),
  ('COL-16'    , 'COL', 16, 'Jorge Carrascal', false),
  ('COL-17'    , 'COL', 17, 'Jhon Arias', false),
  ('COL-18'    , 'COL', 18, 'Jhon Córdoba', false),
  ('COL-19'    , 'COL', 19, 'Luis Suárez', false),
  ('COL-20'    , 'COL', 20, 'Luis Díaz', false)
on conflict do nothing;

-- CPV - Cabo Verde
insert into stickers (id, team_id, number, player_name, is_special) values
  ('CPV-1'     , 'CPV',  1, 'Escudo Cabo Verde', true),
  ('CPV-2'     , 'CPV',  2, 'Vozinha', false),
  ('CPV-3'     , 'CPV',  3, 'Logan Costa', false),
  ('CPV-4'     , 'CPV',  4, 'Pico', false),
  ('CPV-5'     , 'CPV',  5, 'Diney', false),
  ('CPV-6'     , 'CPV',  6, 'Steven Moreira', false),
  ('CPV-7'     , 'CPV',  7, 'Wagner Pina', false),
  ('CPV-8'     , 'CPV',  8, 'João Paulo', false),
  ('CPV-9'     , 'CPV',  9, 'Yannick Semedo', false),
  ('CPV-10'    , 'CPV', 10, 'Kevin Pina', false),
  ('CPV-11'    , 'CPV', 11, 'Patrick Andrade', false),
  ('CPV-12'    , 'CPV', 12, 'Jamiro Monteiro', false),
  ('CPV-13'    , 'CPV', 13, 'Foto do Time', true),
  ('CPV-14'    , 'CPV', 14, 'Deroy Duarte', false),
  ('CPV-15'    , 'CPV', 15, 'Garry Rodrigues', false),
  ('CPV-16'    , 'CPV', 16, 'Jovane Cabral', false),
  ('CPV-17'    , 'CPV', 17, 'Ryan Mendes', false),
  ('CPV-18'    , 'CPV', 18, 'Dailon Livramento', false),
  ('CPV-19'    , 'CPV', 19, 'Willy Semedo', false),
  ('CPV-20'    , 'CPV', 20, 'Bebé', false)
on conflict do nothing;

-- CRO - Croácia
insert into stickers (id, team_id, number, player_name, is_special) values
  ('CRO-1'     , 'CRO',  1, 'Escudo Croácia', true),
  ('CRO-2'     , 'CRO',  2, 'Dominik Livaković', false),
  ('CRO-3'     , 'CRO',  3, 'Duje Ćaleta-Car', false),
  ('CRO-4'     , 'CRO',  4, 'Joško Gvardiol', false),
  ('CRO-5'     , 'CRO',  5, 'Josip Stanišić', false),
  ('CRO-6'     , 'CRO',  6, 'Luka Vušković', false),
  ('CRO-7'     , 'CRO',  7, 'Josip Šutalo', false),
  ('CRO-8'     , 'CRO',  8, 'Kristijan Jakić', false),
  ('CRO-9'     , 'CRO',  9, 'Luka Modrić', false),
  ('CRO-10'    , 'CRO', 10, 'Mateo Kovačić', false),
  ('CRO-11'    , 'CRO', 11, 'Martin Baturina', false),
  ('CRO-12'    , 'CRO', 12, 'Lovro Majer', false),
  ('CRO-13'    , 'CRO', 13, 'Foto do Time', true),
  ('CRO-14'    , 'CRO', 14, 'Mario Pašalić', false),
  ('CRO-15'    , 'CRO', 15, 'Petar Sučić', false),
  ('CRO-16'    , 'CRO', 16, 'Ivan Perišić', false),
  ('CRO-17'    , 'CRO', 17, 'Marco Pašalić', false),
  ('CRO-18'    , 'CRO', 18, 'Ante Budimir', false),
  ('CRO-19'    , 'CRO', 19, 'Andrej Kramarić', false),
  ('CRO-20'    , 'CRO', 20, 'Franjo Ivanović', false)
on conflict do nothing;

-- CUW - Curaçao
insert into stickers (id, team_id, number, player_name, is_special) values
  ('CUW-1'     , 'CUW',  1, 'Escudo Curaçao', true),
  ('CUW-2'     , 'CUW',  2, 'Eloy Room', false),
  ('CUW-3'     , 'CUW',  3, 'Armando Obispo', false),
  ('CUW-4'     , 'CUW',  4, 'Sherel Floranus', false),
  ('CUW-5'     , 'CUW',  5, 'Jurien Gaari', false),
  ('CUW-6'     , 'CUW',  6, 'Joshua Brenet', false),
  ('CUW-7'     , 'CUW',  7, 'Roshon Van Eijma', false),
  ('CUW-8'     , 'CUW',  8, 'Shurandy Sambo', false),
  ('CUW-9'     , 'CUW',  9, 'Livano Comenencia', false),
  ('CUW-10'    , 'CUW', 10, 'Godfried Roemeratoe', false),
  ('CUW-11'    , 'CUW', 11, 'Juninho Bacuna', false),
  ('CUW-12'    , 'CUW', 12, 'Leandro Bacuna', false),
  ('CUW-13'    , 'CUW', 13, 'Foto do Time', true),
  ('CUW-14'    , 'CUW', 14, 'Tahith Chong', false),
  ('CUW-15'    , 'CUW', 15, 'Kenji Gorré', false),
  ('CUW-16'    , 'CUW', 16, 'Jearl Margaritha', false),
  ('CUW-17'    , 'CUW', 17, 'Jurgen Locadia', false),
  ('CUW-18'    , 'CUW', 18, 'Jeremy Antonisse', false),
  ('CUW-19'    , 'CUW', 19, 'Gervane Kastaneer', false),
  ('CUW-20'    , 'CUW', 20, 'Sontje Hansen', false)
on conflict do nothing;

-- CZE - República Tcheca
insert into stickers (id, team_id, number, player_name, is_special) values
  ('CZE-1'     , 'CZE',  1, 'Escudo Rep. Tcheca', true),
  ('CZE-2'     , 'CZE',  2, 'Matěj Kovář', false),
  ('CZE-3'     , 'CZE',  3, 'Jindřích Staněk', false),
  ('CZE-4'     , 'CZE',  4, 'Ladislav Krejčí', false),
  ('CZE-5'     , 'CZE',  5, 'Vladimír Coufal', false),
  ('CZE-6'     , 'CZE',  6, 'Jaroslav Zelený', false),
  ('CZE-7'     , 'CZE',  7, 'Tomáš Holeš', false),
  ('CZE-8'     , 'CZE',  8, 'David Zima', false),
  ('CZE-9'     , 'CZE',  9, 'Michal Sadílek', false),
  ('CZE-10'    , 'CZE', 10, 'Lukáš Provod', false),
  ('CZE-11'    , 'CZE', 11, 'Lukáš Červ', false),
  ('CZE-12'    , 'CZE', 12, 'Tomáš Souček', false),
  ('CZE-13'    , 'CZE', 13, 'Foto do Time', true),
  ('CZE-14'    , 'CZE', 14, 'Pavel Šulc', false),
  ('CZE-15'    , 'CZE', 15, 'Matěj Vydra', false),
  ('CZE-16'    , 'CZE', 16, 'Vasil Kušej', false),
  ('CZE-17'    , 'CZE', 17, 'Tomáš Chorý', false),
  ('CZE-18'    , 'CZE', 18, 'Václav Černý', false),
  ('CZE-19'    , 'CZE', 19, 'Adam Hložek', false),
  ('CZE-20'    , 'CZE', 20, 'Patrik Schick', false)
on conflict do nothing;

-- ECU - Equador
insert into stickers (id, team_id, number, player_name, is_special) values
  ('ECU-1'     , 'ECU',  1, 'Escudo Equador', true),
  ('ECU-2'     , 'ECU',  2, 'Hernán Galíndez', false),
  ('ECU-3'     , 'ECU',  3, 'Gonzalo Valle', false),
  ('ECU-4'     , 'ECU',  4, 'Piero Hincapié', false),
  ('ECU-5'     , 'ECU',  5, 'Pervis Estupiñán', false),
  ('ECU-6'     , 'ECU',  6, 'Willian Pacho', false),
  ('ECU-7'     , 'ECU',  7, 'Ángelo Preciado', false),
  ('ECU-8'     , 'ECU',  8, 'Joel Ordóñez', false),
  ('ECU-9'     , 'ECU',  9, 'Moisés Caicedo', false),
  ('ECU-10'    , 'ECU', 10, 'Alan Franco', false),
  ('ECU-11'    , 'ECU', 11, 'Kendry Páez', false),
  ('ECU-12'    , 'ECU', 12, 'Pedro Vite', false),
  ('ECU-13'    , 'ECU', 13, 'Foto do Time', true),
  ('ECU-14'    , 'ECU', 14, 'John Veboah', false),
  ('ECU-15'    , 'ECU', 15, 'Leonardo Campana', false),
  ('ECU-16'    , 'ECU', 16, 'Gonzalo Plata', false),
  ('ECU-17'    , 'ECU', 17, 'Nilson Angulo', false),
  ('ECU-18'    , 'ECU', 18, 'Alan Minda', false),
  ('ECU-19'    , 'ECU', 19, 'Kevin Rodríguez', false),
  ('ECU-20'    , 'ECU', 20, 'Enner Valencia', false)
on conflict do nothing;

-- EGY - Egito
insert into stickers (id, team_id, number, player_name, is_special) values
  ('EGY-1'     , 'EGY',  1, 'Escudo Egito', true),
  ('EGY-2'     , 'EGY',  2, 'Mohamed El Shenawy', false),
  ('EGY-3'     , 'EGY',  3, 'Mohamed Hany', false),
  ('EGY-4'     , 'EGY',  4, 'Mohamed Hamdy', false),
  ('EGY-5'     , 'EGY',  5, 'Yasser Ibrahim', false),
  ('EGY-6'     , 'EGY',  6, 'Khaled Sobhi', false),
  ('EGY-7'     , 'EGY',  7, 'Ramy Rabia', false),
  ('EGY-8'     , 'EGY',  8, 'Hossam Abdelmaguid', false),
  ('EGY-9'     , 'EGY',  9, 'Ahmed Fatouh', false),
  ('EGY-10'    , 'EGY', 10, 'Marwan Attia', false),
  ('EGY-11'    , 'EGY', 11, 'Zizo', false),
  ('EGY-12'    , 'EGY', 12, 'Hamdy Fathy', false),
  ('EGY-13'    , 'EGY', 13, 'Foto do Time', true),
  ('EGY-14'    , 'EGY', 14, 'Mohamed Lasheen', false),
  ('EGY-15'    , 'EGY', 15, 'Emam Ashour', false),
  ('EGY-16'    , 'EGY', 16, 'Osama Faisal', false),
  ('EGY-17'    , 'EGY', 17, 'Mohamed Salah', false),
  ('EGY-18'    , 'EGY', 18, 'Mostafa Mohamed', false),
  ('EGY-19'    , 'EGY', 19, 'Trezeguet', false),
  ('EGY-20'    , 'EGY', 20, 'Omar Marmoush', false)
on conflict do nothing;

-- ENG - Inglaterra
insert into stickers (id, team_id, number, player_name, is_special) values
  ('ENG-1'     , 'ENG',  1, 'Escudo Inglaterra', true),
  ('ENG-2'     , 'ENG',  2, 'Jordan Pickford', false),
  ('ENG-3'     , 'ENG',  3, 'John Stones', false),
  ('ENG-4'     , 'ENG',  4, 'Marc Guéhi', false),
  ('ENG-5'     , 'ENG',  5, 'Ezri Konsa', false),
  ('ENG-6'     , 'ENG',  6, 'Trent Alexander-Arnold', false),
  ('ENG-7'     , 'ENG',  7, 'Reece James', false),
  ('ENG-8'     , 'ENG',  8, 'Dan Burn', false),
  ('ENG-9'     , 'ENG',  9, 'Jordan Henderson', false),
  ('ENG-10'    , 'ENG', 10, 'Declan Rice', false),
  ('ENG-11'    , 'ENG', 11, 'Jude Bellingham', false),
  ('ENG-12'    , 'ENG', 12, 'Cole Palmer', false),
  ('ENG-13'    , 'ENG', 13, 'Foto do Time', true),
  ('ENG-14'    , 'ENG', 14, 'Morgan Rogers', false),
  ('ENG-15'    , 'ENG', 15, 'Anthony Gordon', false),
  ('ENG-16'    , 'ENG', 16, 'Phil Foden', false),
  ('ENG-17'    , 'ENG', 17, 'Bukayo Saka', false),
  ('ENG-18'    , 'ENG', 18, 'Harry Kane', false),
  ('ENG-19'    , 'ENG', 19, 'Marcus Rashford', false),
  ('ENG-20'    , 'ENG', 20, 'Ollie Watkins', false)
on conflict do nothing;

-- ESP - Espanha
insert into stickers (id, team_id, number, player_name, is_special) values
  ('ESP-1'     , 'ESP',  1, 'Escudo Espanha', true),
  ('ESP-2'     , 'ESP',  2, 'Unai Simón', false),
  ('ESP-3'     , 'ESP',  3, 'Robin Le Normand', false),
  ('ESP-4'     , 'ESP',  4, 'Aymeric Laporte', false),
  ('ESP-5'     , 'ESP',  5, 'Dean Huijsen', false),
  ('ESP-6'     , 'ESP',  6, 'Pedro Porro', false),
  ('ESP-7'     , 'ESP',  7, 'Dani Carvajal', false),
  ('ESP-8'     , 'ESP',  8, 'Marc Cucurella', false),
  ('ESP-9'     , 'ESP',  9, 'Martín Zubimendi', false),
  ('ESP-10'    , 'ESP', 10, 'Rodri', false),
  ('ESP-11'    , 'ESP', 11, 'Pedri', false),
  ('ESP-12'    , 'ESP', 12, 'Fabián Ruiz', false),
  ('ESP-13'    , 'ESP', 13, 'Foto do Time', true),
  ('ESP-14'    , 'ESP', 14, 'Mikel Merino', false),
  ('ESP-15'    , 'ESP', 15, 'Lamine Yamal', false),
  ('ESP-16'    , 'ESP', 16, 'Dani Olmo', false),
  ('ESP-17'    , 'ESP', 17, 'Nico Williams', false),
  ('ESP-18'    , 'ESP', 18, 'Ferran Torres', false),
  ('ESP-19'    , 'ESP', 19, 'Álvaro Morata', false),
  ('ESP-20'    , 'ESP', 20, 'Mikel Oyarzabal', false)
on conflict do nothing;

-- FRA - França
insert into stickers (id, team_id, number, player_name, is_special) values
  ('FRA-1'     , 'FRA',  1, 'Escudo França', true),
  ('FRA-2'     , 'FRA',  2, 'Mike Maignan', false),
  ('FRA-3'     , 'FRA',  3, 'Theo Hernández', false),
  ('FRA-4'     , 'FRA',  4, 'William Saliba', false),
  ('FRA-5'     , 'FRA',  5, 'Jules Koundé', false),
  ('FRA-6'     , 'FRA',  6, 'Ibrahima Konaté', false),
  ('FRA-7'     , 'FRA',  7, 'Dayot Upamecano', false),
  ('FRA-8'     , 'FRA',  8, 'Lucas Digne', false),
  ('FRA-9'     , 'FRA',  9, 'Aurélien Tchouaméni', false),
  ('FRA-10'    , 'FRA', 10, 'Eduardo Camavinga', false),
  ('FRA-11'    , 'FRA', 11, 'Manu Koné', false),
  ('FRA-12'    , 'FRA', 12, 'Adrien Rabiot', false),
  ('FRA-13'    , 'FRA', 13, 'Foto do Time', true),
  ('FRA-14'    , 'FRA', 14, 'Michael Olise', false),
  ('FRA-15'    , 'FRA', 15, 'Ousmane Dembélé', false),
  ('FRA-16'    , 'FRA', 16, 'Bradley Barcola', false),
  ('FRA-17'    , 'FRA', 17, 'Désiré Doué', false),
  ('FRA-18'    , 'FRA', 18, 'Kingsley Coman', false),
  ('FRA-19'    , 'FRA', 19, 'Hugo Ekitike', false),
  ('FRA-20'    , 'FRA', 20, 'Kylian Mbappé', false)
on conflict do nothing;

-- GER - Alemanha
insert into stickers (id, team_id, number, player_name, is_special) values
  ('GER-1'     , 'GER',  1, 'Escudo Alemanha', true),
  ('GER-2'     , 'GER',  2, 'Marc-André ter Stegen', false),
  ('GER-3'     , 'GER',  3, 'Jonathan Tah', false),
  ('GER-4'     , 'GER',  4, 'David Raum', false),
  ('GER-5'     , 'GER',  5, 'Nico Schlotterbeck', false),
  ('GER-6'     , 'GER',  6, 'Antonio Rüdiger', false),
  ('GER-7'     , 'GER',  7, 'Waldemar Anton', false),
  ('GER-8'     , 'GER',  8, 'Ridle Baku', false),
  ('GER-9'     , 'GER',  9, 'Maximilian Mittelstädt', false),
  ('GER-10'    , 'GER', 10, 'Joshua Kimmich', false),
  ('GER-11'    , 'GER', 11, 'Florian Wirtz', false),
  ('GER-12'    , 'GER', 12, 'Felix Nmecha', false),
  ('GER-13'    , 'GER', 13, 'Foto do Time', true),
  ('GER-14'    , 'GER', 14, 'Leon Goretzka', false),
  ('GER-15'    , 'GER', 15, 'Jamal Musiala', false),
  ('GER-16'    , 'GER', 16, 'Serge Gnabry', false),
  ('GER-17'    , 'GER', 17, 'Kai Havertz', false),
  ('GER-18'    , 'GER', 18, 'Leroy Sané', false),
  ('GER-19'    , 'GER', 19, 'Karim Adeyemi', false),
  ('GER-20'    , 'GER', 20, 'Nick Woltemade', false)
on conflict do nothing;

-- GHA - Gana
insert into stickers (id, team_id, number, player_name, is_special) values
  ('GHA-1'     , 'GHA',  1, 'Escudo Gana', true),
  ('GHA-2'     , 'GHA',  2, 'Lawrence Ati Zigi', false),
  ('GHA-3'     , 'GHA',  3, 'Tariq Lamptey', false),
  ('GHA-4'     , 'GHA',  4, 'Mohammed Salisu', false),
  ('GHA-5'     , 'GHA',  5, 'Alidu Seidu', false),
  ('GHA-6'     , 'GHA',  6, 'Alexander Djiku', false),
  ('GHA-7'     , 'GHA',  7, 'Gideon Mensah', false),
  ('GHA-8'     , 'GHA',  8, 'Caleb Yirenkyi', false),
  ('GHA-9'     , 'GHA',  9, 'Abdul Fatawu Issahaku', false),
  ('GHA-10'    , 'GHA', 10, 'Thomas Partey', false),
  ('GHA-11'    , 'GHA', 11, 'Salis Abdul Samed', false),
  ('GHA-12'    , 'GHA', 12, 'Kamaldeen Sulemana', false),
  ('GHA-13'    , 'GHA', 13, 'Foto do Time', true),
  ('GHA-14'    , 'GHA', 14, 'Mohammed Kudus', false),
  ('GHA-15'    , 'GHA', 15, 'Iñaki Williams', false),
  ('GHA-16'    , 'GHA', 16, 'Jordan Ayew', false),
  ('GHA-17'    , 'GHA', 17, 'André Ayew', false),
  ('GHA-18'    , 'GHA', 18, 'Joseph Paintsil', false),
  ('GHA-19'    , 'GHA', 19, 'Osman Bukari', false),
  ('GHA-20'    , 'GHA', 20, 'Antoine Semenyo', false)
on conflict do nothing;

-- HAI - Haiti
insert into stickers (id, team_id, number, player_name, is_special) values
  ('HAI-1'     , 'HAI',  1, 'Escudo Haiti', true),
  ('HAI-2'     , 'HAI',  2, 'Johny Placide', false),
  ('HAI-3'     , 'HAI',  3, 'Carlens Arcus', false),
  ('HAI-4'     , 'HAI',  4, 'Martin Expérience', false),
  ('HAI-5'     , 'HAI',  5, 'Jean-Kevin Duverne', false),
  ('HAI-6'     , 'HAI',  6, 'Ricardo Adé', false),
  ('HAI-7'     , 'HAI',  7, 'Duke Lacroix', false),
  ('HAI-8'     , 'HAI',  8, 'Garven Metusala', false),
  ('HAI-9'     , 'HAI',  9, 'Hannes Delcroix', false),
  ('HAI-10'    , 'HAI', 10, 'Leverton Pierre', false),
  ('HAI-11'    , 'HAI', 11, 'Danley Jean Jacques', false),
  ('HAI-12'    , 'HAI', 12, 'Jean-Ricner Bellegarde', false),
  ('HAI-13'    , 'HAI', 13, 'Foto do Time', true),
  ('HAI-14'    , 'HAI', 14, 'Christopher Attys', false),
  ('HAI-15'    , 'HAI', 15, 'Derrick Etienne Jr.', false),
  ('HAI-16'    , 'HAI', 16, 'Josué Casimir', false),
  ('HAI-17'    , 'HAI', 17, 'Ruben Providence', false),
  ('HAI-18'    , 'HAI', 18, 'Duckens Nazon', false),
  ('HAI-19'    , 'HAI', 19, 'Louicius Deedson', false),
  ('HAI-20'    , 'HAI', 20, 'Frantzdy Pierrot', false)
on conflict do nothing;

-- IRN - Irã
insert into stickers (id, team_id, number, player_name, is_special) values
  ('IRN-1'     , 'IRN',  1, 'Escudo Irã', true),
  ('IRN-2'     , 'IRN',  2, 'Alireza Beiranvand', false),
  ('IRN-3'     , 'IRN',  3, 'Morteza Pouraliganji', false),
  ('IRN-4'     , 'IRN',  4, 'Ehsan Hajsafi', false),
  ('IRN-5'     , 'IRN',  5, 'Milad Mohammadi', false),
  ('IRN-6'     , 'IRN',  6, 'Shoja Khalilzadeh', false),
  ('IRN-7'     , 'IRN',  7, 'Ramin Rezaeian', false),
  ('IRN-8'     , 'IRN',  8, 'Hossein Kanaani', false),
  ('IRN-9'     , 'IRN',  9, 'Sadegh Moharrami', false),
  ('IRN-10'    , 'IRN', 10, 'Saleh Hardani', false),
  ('IRN-11'    , 'IRN', 11, 'Saeed Ezatolahi', false),
  ('IRN-12'    , 'IRN', 12, 'Saman Ghoddos', false),
  ('IRN-13'    , 'IRN', 13, 'Foto do Time', true),
  ('IRN-14'    , 'IRN', 14, 'Omid Noorafkan', false),
  ('IRN-15'    , 'IRN', 15, 'Roozbeh Cheshmi', false),
  ('IRN-16'    , 'IRN', 16, 'Mohammad Mohebi', false),
  ('IRN-17'    , 'IRN', 17, 'Sardar Azmoun', false),
  ('IRN-18'    , 'IRN', 18, 'Mehdi Taremi', false),
  ('IRN-19'    , 'IRN', 19, 'Alireza Jahanbakhsh', false),
  ('IRN-20'    , 'IRN', 20, 'Ali Gholizadeh', false)
on conflict do nothing;

-- IRQ - Iraque
insert into stickers (id, team_id, number, player_name, is_special) values
  ('IRQ-1'     , 'IRQ',  1, 'Escudo Iraque', true),
  ('IRQ-2'     , 'IRQ',  2, 'Jalal Hassan', false),
  ('IRQ-3'     , 'IRQ',  3, 'Rebin Sulaka', false),
  ('IRQ-4'     , 'IRQ',  4, 'Hussein Ali', false),
  ('IRQ-5'     , 'IRQ',  5, 'Akam Hashem', false),
  ('IRQ-6'     , 'IRQ',  6, 'Merchas Doski', false),
  ('IRQ-7'     , 'IRQ',  7, 'Zaid Tahseen', false),
  ('IRQ-8'     , 'IRQ',  8, 'Manaf Younis', false),
  ('IRQ-9'     , 'IRQ',  9, 'Zidane Iqbal', false),
  ('IRQ-10'    , 'IRQ', 10, 'Amir Al-Ammari', false),
  ('IRQ-11'    , 'IRQ', 11, 'Ibrahim Bayesh', false),
  ('IRQ-12'    , 'IRQ', 12, 'Ali Jasim', false),
  ('IRQ-13'    , 'IRQ', 13, 'Foto do Time', true),
  ('IRQ-14'    , 'IRQ', 14, 'Youssef Amyn', false),
  ('IRQ-15'    , 'IRQ', 15, 'Aimar Sher', false),
  ('IRQ-16'    , 'IRQ', 16, 'Marko Farji', false),
  ('IRQ-17'    , 'IRQ', 17, 'Osama Rashid', false),
  ('IRQ-18'    , 'IRQ', 18, 'Ali Al-Hamadi', false),
  ('IRQ-19'    , 'IRQ', 19, 'Aymen Hussein', false),
  ('IRQ-20'    , 'IRQ', 20, 'Mohanad Ali', false)
on conflict do nothing;

-- JOR - Jordânia
insert into stickers (id, team_id, number, player_name, is_special) values
  ('JOR-1'     , 'JOR',  1, 'Escudo Jordânia', true),
  ('JOR-2'     , 'JOR',  2, 'Yazeed Abulaila', false),
  ('JOR-3'     , 'JOR',  3, 'Ihsan Haddad', false),
  ('JOR-4'     , 'JOR',  4, 'Mohammad Abu Hashish', false),
  ('JOR-5'     , 'JOR',  5, 'Yazan Al-Arab', false),
  ('JOR-6'     , 'JOR',  6, 'Abdallah Nasib', false),
  ('JOR-7'     , 'JOR',  7, 'Saleem Obaid', false),
  ('JOR-8'     , 'JOR',  8, 'Mohammad Abualnadi', false),
  ('JOR-9'     , 'JOR',  9, 'Ibrahim Saadeh', false),
  ('JOR-10'    , 'JOR', 10, 'Nizar Al-Rashdan', false),
  ('JOR-11'    , 'JOR', 11, 'Noor Al-Rawabdeh', false),
  ('JOR-12'    , 'JOR', 12, 'Mohannad Abu Taha', false),
  ('JOR-13'    , 'JOR', 13, 'Foto do Time', true),
  ('JOR-14'    , 'JOR', 14, 'Amer Jamous', false),
  ('JOR-15'    , 'JOR', 15, 'Musa Al-Taamari', false),
  ('JOR-16'    , 'JOR', 16, 'Yazan Al-Naimat', false),
  ('JOR-17'    , 'JOR', 17, 'Mahmoud Al-Mardi', false),
  ('JOR-18'    , 'JOR', 18, 'Ali Olwan', false),
  ('JOR-19'    , 'JOR', 19, 'Mohammad Abu Zrayq', false),
  ('JOR-20'    , 'JOR', 20, 'Ibrahim Sabra', false)
on conflict do nothing;

-- JPN - Japão
insert into stickers (id, team_id, number, player_name, is_special) values
  ('JPN-1'     , 'JPN',  1, 'Escudo Japão', true),
  ('JPN-2'     , 'JPN',  2, 'Zion Suzuki', false),
  ('JPN-3'     , 'JPN',  3, 'Henry Heroki Mochizuki', false),
  ('JPN-4'     , 'JPN',  4, 'Ayumu Seko', false),
  ('JPN-5'     , 'JPN',  5, 'Junnosuke Suzuki', false),
  ('JPN-6'     , 'JPN',  6, 'Shogo Taniguchi', false),
  ('JPN-7'     , 'JPN',  7, 'Tsuyoshi Watanabe', false),
  ('JPN-8'     , 'JPN',  8, 'Kaishu Sano', false),
  ('JPN-9'     , 'JPN',  9, 'Yuki Soma', false),
  ('JPN-10'    , 'JPN', 10, 'Ao Tanaka', false),
  ('JPN-11'    , 'JPN', 11, 'Daichi Kamada', false),
  ('JPN-12'    , 'JPN', 12, 'Takefusa Kubo', false),
  ('JPN-13'    , 'JPN', 13, 'Foto do Time', true),
  ('JPN-14'    , 'JPN', 14, 'Ritsu Doan', false),
  ('JPN-15'    , 'JPN', 15, 'Keito Nakamura', false),
  ('JPN-16'    , 'JPN', 16, 'Takumi Minamino', false),
  ('JPN-17'    , 'JPN', 17, 'Shuto Machino', false),
  ('JPN-18'    , 'JPN', 18, 'Junya Ito', false),
  ('JPN-19'    , 'JPN', 19, 'Koki Ogawa', false),
  ('JPN-20'    , 'JPN', 20, 'Ayase Ueda', false)
on conflict do nothing;

-- KOR - Coreia do Sul
insert into stickers (id, team_id, number, player_name, is_special) values
  ('KOR-1'     , 'KOR',  1, 'Escudo Coreia do Sul', true),
  ('KOR-2'     , 'KOR',  2, 'Hyeon-woo Jo', false),
  ('KOR-3'     , 'KOR',  3, 'Seung-Gyu Kim', false),
  ('KOR-4'     , 'KOR',  4, 'Min-jae Kim', false),
  ('KOR-5'     , 'KOR',  5, 'Yu-min Cho', false),
  ('KOR-6'     , 'KOR',  6, 'Young-woo Seol', false),
  ('KOR-7'     , 'KOR',  7, 'Han-beom Lee', false),
  ('KOR-8'     , 'KOR',  8, 'Tae-seok Lee', false),
  ('KOR-9'     , 'KOR',  9, 'Myung-jae Lee', false),
  ('KOR-10'    , 'KOR', 10, 'Jae-sung Lee', false),
  ('KOR-11'    , 'KOR', 11, 'In-beom Hwang', false),
  ('KOR-12'    , 'KOR', 12, 'Kang-in Lee', false),
  ('KOR-13'    , 'KOR', 13, 'Foto do Time', true),
  ('KOR-14'    , 'KOR', 14, 'Seung-ho Paik', false),
  ('KOR-15'    , 'KOR', 15, 'Jens Castrop', false),
  ('KOR-16'    , 'KOR', 16, 'Dong-gyeong Lee', false),
  ('KOR-17'    , 'KOR', 17, 'Gue-sung Cho', false),
  ('KOR-18'    , 'KOR', 18, 'Heung-min Son', false),
  ('KOR-19'    , 'KOR', 19, 'Hee-chan Hwang', false),
  ('KOR-20'    , 'KOR', 20, 'Hyeon-Gyu Oh', false)
on conflict do nothing;

-- KSA - Arábia Saudita
insert into stickers (id, team_id, number, player_name, is_special) values
  ('KSA-1'     , 'KSA',  1, 'Escudo Arábia Saudita', true),
  ('KSA-2'     , 'KSA',  2, 'Nawaf Alaqidi', false),
  ('KSA-3'     , 'KSA',  3, 'Abdulrahman Al-Sanbi', false),
  ('KSA-4'     , 'KSA',  4, 'Saud Abdulhamid', false),
  ('KSA-5'     , 'KSA',  5, 'Nawaf Boushal', false),
  ('KSA-6'     , 'KSA',  6, 'Jihad Thakri', false),
  ('KSA-7'     , 'KSA',  7, 'Moteb Al-Harbi', false),
  ('KSA-8'     , 'KSA',  8, 'Hassan Altambakti', false),
  ('KSA-9'     , 'KSA',  9, 'Musab Aljuwayr', false),
  ('KSA-10'    , 'KSA', 10, 'Ziyad Aljohani', false),
  ('KSA-11'    , 'KSA', 11, 'Abdullah Alkhaibari', false),
  ('KSA-12'    , 'KSA', 12, 'Nasser Aldawsari', false),
  ('KSA-13'    , 'KSA', 13, 'Foto do Time', true),
  ('KSA-14'    , 'KSA', 14, 'Saleh Abu Alshamat', false),
  ('KSA-15'    , 'KSA', 15, 'Marwan Alsahafi', false),
  ('KSA-16'    , 'KSA', 16, 'Salem Aldawsari', false),
  ('KSA-17'    , 'KSA', 17, 'Abdulrahman Al-Aboud', false),
  ('KSA-18'    , 'KSA', 18, 'Feras Albrikan', false),
  ('KSA-19'    , 'KSA', 19, 'Saleh Alshehri', false),
  ('KSA-20'    , 'KSA', 20, 'Abdullah Al-Hamdan', false)
on conflict do nothing;

-- MAR - Marrocos
insert into stickers (id, team_id, number, player_name, is_special) values
  ('MAR-1'     , 'MAR',  1, 'Escudo Marrocos', true),
  ('MAR-2'     , 'MAR',  2, 'Yassine Bounou', false),
  ('MAR-3'     , 'MAR',  3, 'Munir El Kajoui', false),
  ('MAR-4'     , 'MAR',  4, 'Achraf Hakimi', false),
  ('MAR-5'     , 'MAR',  5, 'Noussair Mazraoui', false),
  ('MAR-6'     , 'MAR',  6, 'Nayef Aguerd', false),
  ('MAR-7'     , 'MAR',  7, 'Romain Saïss', false),
  ('MAR-8'     , 'MAR',  8, 'Jawad El Yamiq', false),
  ('MAR-9'     , 'MAR',  9, 'Adam Masina', false),
  ('MAR-10'    , 'MAR', 10, 'Sofyan Amrabat', false),
  ('MAR-11'    , 'MAR', 11, 'Azzedine Ounahi', false),
  ('MAR-12'    , 'MAR', 12, 'Eliesse Ben Seghir', false),
  ('MAR-13'    , 'MAR', 13, 'Foto do Time', true),
  ('MAR-14'    , 'MAR', 14, 'Bilal El Khannouss', false),
  ('MAR-15'    , 'MAR', 15, 'Ismael Saibari', false),
  ('MAR-16'    , 'MAR', 16, 'Youssef En-Nesyri', false),
  ('MAR-17'    , 'MAR', 17, 'Abde Ezzalzouli', false),
  ('MAR-18'    , 'MAR', 18, 'Soufiane Rahimi', false),
  ('MAR-19'    , 'MAR', 19, 'Brahim Díaz', false),
  ('MAR-20'    , 'MAR', 20, 'Ayoub El Kaabi', false)
on conflict do nothing;

-- MEX - México
insert into stickers (id, team_id, number, player_name, is_special) values
  ('MEX-1'     , 'MEX',  1, 'Escudo México', true),
  ('MEX-2'     , 'MEX',  2, 'Luis Malagón', false),
  ('MEX-3'     , 'MEX',  3, 'Johan Vásquez', false),
  ('MEX-4'     , 'MEX',  4, 'Jorge Sánchez', false),
  ('MEX-5'     , 'MEX',  5, 'César Montes', false),
  ('MEX-6'     , 'MEX',  6, 'Jesús Gallardo', false),
  ('MEX-7'     , 'MEX',  7, 'Israel Reyes', false),
  ('MEX-8'     , 'MEX',  8, 'Diego Lainez', false),
  ('MEX-9'     , 'MEX',  9, 'Carlos Rodríguez', false),
  ('MEX-10'    , 'MEX', 10, 'Edson Álvarez', false),
  ('MEX-11'    , 'MEX', 11, 'Orbelín Pineda', false),
  ('MEX-12'    , 'MEX', 12, 'Marcel Ruiz', false),
  ('MEX-13'    , 'MEX', 13, 'Foto do Time', true),
  ('MEX-14'    , 'MEX', 14, 'Érick Sánchez', false),
  ('MEX-15'    , 'MEX', 15, 'Hirving Lozano', false),
  ('MEX-16'    , 'MEX', 16, 'Santiago Giménez', false),
  ('MEX-17'    , 'MEX', 17, 'Raúl Jiménez', false),
  ('MEX-18'    , 'MEX', 18, 'Alexis Vega', false),
  ('MEX-19'    , 'MEX', 19, 'Roberto Alvarado', false),
  ('MEX-20'    , 'MEX', 20, 'César Huerta', false)
on conflict do nothing;

-- NED - Holanda
insert into stickers (id, team_id, number, player_name, is_special) values
  ('NED-1'     , 'NED',  1, 'Escudo Holanda', true),
  ('NED-2'     , 'NED',  2, 'Bart Verbruggen', false),
  ('NED-3'     , 'NED',  3, 'Virgil van Dijk', false),
  ('NED-4'     , 'NED',  4, 'Micky van de Ven', false),
  ('NED-5'     , 'NED',  5, 'Jurriën Timber', false),
  ('NED-6'     , 'NED',  6, 'Denzel Dumfries', false),
  ('NED-7'     , 'NED',  7, 'Nathan Aké', false),
  ('NED-8'     , 'NED',  8, 'Jeremie Frimpong', false),
  ('NED-9'     , 'NED',  9, 'Jan Paul van Hecke', false),
  ('NED-10'    , 'NED', 10, 'Tijjani Reijnders', false),
  ('NED-11'    , 'NED', 11, 'Ryan Gravenberch', false),
  ('NED-12'    , 'NED', 12, 'Teun Koopmeiners', false),
  ('NED-13'    , 'NED', 13, 'Foto do Time', true),
  ('NED-14'    , 'NED', 14, 'Frenkie de Jong', false),
  ('NED-15'    , 'NED', 15, 'Xavi Simons', false),
  ('NED-16'    , 'NED', 16, 'Justin Kluivert', false),
  ('NED-17'    , 'NED', 17, 'Memphis Depay', false),
  ('NED-18'    , 'NED', 18, 'Donyell Malen', false),
  ('NED-19'    , 'NED', 19, 'Wout Weghorst', false),
  ('NED-20'    , 'NED', 20, 'Cody Gakpo', false)
on conflict do nothing;

-- NOR - Noruega
insert into stickers (id, team_id, number, player_name, is_special) values
  ('NOR-1'     , 'NOR',  1, 'Escudo Noruega', true),
  ('NOR-2'     , 'NOR',  2, 'Ørjan Nyland', false),
  ('NOR-3'     , 'NOR',  3, 'Julian Ryerson', false),
  ('NOR-4'     , 'NOR',  4, 'Leo Østigård', false),
  ('NOR-5'     , 'NOR',  5, 'Kristoffer Ajer', false),
  ('NOR-6'     , 'NOR',  6, 'Marcus Holmgren Pedersen', false),
  ('NOR-7'     , 'NOR',  7, 'David Møller Wolfe', false),
  ('NOR-8'     , 'NOR',  8, 'Torbjørn Heggem', false),
  ('NOR-9'     , 'NOR',  9, 'Morten Thorsby', false),
  ('NOR-10'    , 'NOR', 10, 'Martin Ødegaard', false),
  ('NOR-11'    , 'NOR', 11, 'Sander Berge', false),
  ('NOR-12'    , 'NOR', 12, 'Andreas Schjelderup', false),
  ('NOR-13'    , 'NOR', 13, 'Foto do Time', true),
  ('NOR-14'    , 'NOR', 14, 'Patrick Berg', false),
  ('NOR-15'    , 'NOR', 15, 'Erling Haaland', false),
  ('NOR-16'    , 'NOR', 16, 'Alexander Sørloth', false),
  ('NOR-17'    , 'NOR', 17, 'Aron Dønnum', false),
  ('NOR-18'    , 'NOR', 18, 'Jørgen Strand Larsen', false),
  ('NOR-19'    , 'NOR', 19, 'Antonio Nusa', false),
  ('NOR-20'    , 'NOR', 20, 'Oscar Bobb', false)
on conflict do nothing;

-- NZL - Nova Zelândia
insert into stickers (id, team_id, number, player_name, is_special) values
  ('NZL-1'     , 'NZL',  1, 'Escudo Nova Zelândia', true),
  ('NZL-2'     , 'NZL',  2, 'Max Crocombe-Payne', false),
  ('NZL-3'     , 'NZL',  3, 'Alex Paulsen', false),
  ('NZL-4'     , 'NZL',  4, 'Michael Boxall', false),
  ('NZL-5'     , 'NZL',  5, 'Liberato Cacace', false),
  ('NZL-6'     , 'NZL',  6, 'Tim Payne', false),
  ('NZL-7'     , 'NZL',  7, 'Tyler Bindon', false),
  ('NZL-8'     , 'NZL',  8, 'Francis de Vries', false),
  ('NZL-9'     , 'NZL',  9, 'Finn Surman', false),
  ('NZL-10'    , 'NZL', 10, 'Joe Bell', false),
  ('NZL-11'    , 'NZL', 11, 'Sarpreet Singh', false),
  ('NZL-12'    , 'NZL', 12, 'Ryan Thomas', false),
  ('NZL-13'    , 'NZL', 13, 'Foto do Time', true),
  ('NZL-14'    , 'NZL', 14, 'Matthew Garbett', false),
  ('NZL-15'    , 'NZL', 15, 'Marko Stamenić', false),
  ('NZL-16'    , 'NZL', 16, 'Ben Old', false),
  ('NZL-17'    , 'NZL', 17, 'Chris Wood', false),
  ('NZL-18'    , 'NZL', 18, 'Elijah Just', false),
  ('NZL-19'    , 'NZL', 19, 'Callum McCowatt', false),
  ('NZL-20'    , 'NZL', 20, 'Kosta Barbarouses', false)
on conflict do nothing;

-- PAN - Panamá
insert into stickers (id, team_id, number, player_name, is_special) values
  ('PAN-1'     , 'PAN',  1, 'Escudo Panamá', true),
  ('PAN-2'     , 'PAN',  2, 'Orlando Mosquera', false),
  ('PAN-3'     , 'PAN',  3, 'Luis Mejía', false),
  ('PAN-4'     , 'PAN',  4, 'Fidel Escobar', false),
  ('PAN-5'     , 'PAN',  5, 'Andrés Andrade', false),
  ('PAN-6'     , 'PAN',  6, 'Michael Amir Murillo', false),
  ('PAN-7'     , 'PAN',  7, 'Eric Davis', false),
  ('PAN-8'     , 'PAN',  8, 'José Córdoba', false),
  ('PAN-9'     , 'PAN',  9, 'César Blackman', false),
  ('PAN-10'    , 'PAN', 10, 'Cristian Martínez', false),
  ('PAN-11'    , 'PAN', 11, 'Aníbal Godoy', false),
  ('PAN-12'    , 'PAN', 12, 'Adalberto Carrasquilla', false),
  ('PAN-13'    , 'PAN', 13, 'Foto do Time', true),
  ('PAN-14'    , 'PAN', 14, 'Édgar Bárcenas', false),
  ('PAN-15'    , 'PAN', 15, 'Carlos Harvey', false),
  ('PAN-16'    , 'PAN', 16, 'Ismael Díaz', false),
  ('PAN-17'    , 'PAN', 17, 'José Fajardo', false),
  ('PAN-18'    , 'PAN', 18, 'Cecilio Waterman', false),
  ('PAN-19'    , 'PAN', 19, 'José Luis Rodríguez', false),
  ('PAN-20'    , 'PAN', 20, 'Alberto Quintero', false)
on conflict do nothing;

-- PAR - Paraguai
insert into stickers (id, team_id, number, player_name, is_special) values
  ('PAR-1'     , 'PAR',  1, 'Escudo Paraguai', true),
  ('PAR-2'     , 'PAR',  2, 'Roberto Fernández', false),
  ('PAR-3'     , 'PAR',  3, 'Orlando Gill', false),
  ('PAR-4'     , 'PAR',  4, 'Gustavo Gómez', false),
  ('PAR-5'     , 'PAR',  5, 'Fabián Balbuena', false),
  ('PAR-6'     , 'PAR',  6, 'Juan José Cáceres', false),
  ('PAR-7'     , 'PAR',  7, 'Omar Alderete', false),
  ('PAR-8'     , 'PAR',  8, 'Junior Alonso', false),
  ('PAR-9'     , 'PAR',  9, 'Mathías Villasanti', false),
  ('PAR-10'    , 'PAR', 10, 'Diego Gómez', false),
  ('PAR-11'    , 'PAR', 11, 'Damián Bobadilla', false),
  ('PAR-12'    , 'PAR', 12, 'Andrés Cubas', false),
  ('PAR-13'    , 'PAR', 13, 'Foto do Time', true),
  ('PAR-14'    , 'PAR', 14, 'Matías Galarza', false),
  ('PAR-15'    , 'PAR', 15, 'Julio Enciso', false),
  ('PAR-16'    , 'PAR', 16, 'Miguel Almirón', false),
  ('PAR-17'    , 'PAR', 17, 'Óscar Romero', false),
  ('PAR-18'    , 'PAR', 18, 'Antonio Sanabria', false),
  ('PAR-19'    , 'PAR', 19, 'Carlos González', false),
  ('PAR-20'    , 'PAR', 20, 'Alejandro Romero', false)
on conflict do nothing;

-- POR - Portugal
insert into stickers (id, team_id, number, player_name, is_special) values
  ('POR-1'     , 'POR',  1, 'Escudo Portugal', true),
  ('POR-2'     , 'POR',  2, 'Diogo Costa', false),
  ('POR-3'     , 'POR',  3, 'Jose Sa', false),
  ('POR-4'     , 'POR',  4, 'Ruben Dias', false),
  ('POR-5'     , 'POR',  5, 'João Cancelo', false),
  ('POR-6'     , 'POR',  6, 'Diogo Dalot', false),
  ('POR-7'     , 'POR',  7, 'Nuno Mendes', false),
  ('POR-8'     , 'POR',  8, 'Gonçalo Inácio', false),
  ('POR-9'     , 'POR',  9, 'Bernardo Silva', false),
  ('POR-10'    , 'POR', 10, 'Bruno Fernandes', false),
  ('POR-11'    , 'POR', 11, 'Ruben Neves', false),
  ('POR-12'    , 'POR', 12, 'Vitinha', false),
  ('POR-13'    , 'POR', 13, 'Foto do Time', true),
  ('POR-14'    , 'POR', 14, 'João Neves', false),
  ('POR-15'    , 'POR', 15, 'Cristiano Ronaldo', false),
  ('POR-16'    , 'POR', 16, 'Francisco Trincão', false),
  ('POR-17'    , 'POR', 17, 'João Felix', false),
  ('POR-18'    , 'POR', 18, 'Gonçalo Ramos', false),
  ('POR-19'    , 'POR', 19, 'Pedro Neto', false),
  ('POR-20'    , 'POR', 20, 'Rafael Leão', false)
on conflict do nothing;

-- QAT - Catar
insert into stickers (id, team_id, number, player_name, is_special) values
  ('QAT-1'     , 'QAT',  1, 'Escudo Catar', true),
  ('QAT-2'     , 'QAT',  2, 'Meshaal Barsham', false),
  ('QAT-3'     , 'QAT',  3, 'Sultan Albrake', false),
  ('QAT-4'     , 'QAT',  4, 'Lucas Mendes', false),
  ('QAT-5'     , 'QAT',  5, 'Homam Ahmed', false),
  ('QAT-6'     , 'QAT',  6, 'Boualem Khoukhi', false),
  ('QAT-7'     , 'QAT',  7, 'Pedro Miguel', false),
  ('QAT-8'     , 'QAT',  8, 'Tarek Salman', false),
  ('QAT-9'     , 'QAT',  9, 'Mohamed Al-Mannai', false),
  ('QAT-10'    , 'QAT', 10, 'Karim Boudiaf', false),
  ('QAT-11'    , 'QAT', 11, 'Assim Madibo', false),
  ('QAT-12'    , 'QAT', 12, 'Ahmed Fatehi', false),
  ('QAT-13'    , 'QAT', 13, 'Foto do Time', true),
  ('QAT-14'    , 'QAT', 14, 'Mohammed Waad', false),
  ('QAT-15'    , 'QAT', 15, 'Abdulaziz Hatem', false),
  ('QAT-16'    , 'QAT', 16, 'Hassan Al-Haydos', false),
  ('QAT-17'    , 'QAT', 17, 'Edmilson Junior', false),
  ('QAT-18'    , 'QAT', 18, 'Akram Hassan Afif', false),
  ('QAT-19'    , 'QAT', 19, 'Ahmed Al Ganehi', false),
  ('QAT-20'    , 'QAT', 20, 'Almoez Ali', false)
on conflict do nothing;

-- SCO - Escócia
insert into stickers (id, team_id, number, player_name, is_special) values
  ('SCO-1'     , 'SCO',  1, 'Escudo Escócia', true),
  ('SCO-2'     , 'SCO',  2, 'Angus Gunn', false),
  ('SCO-3'     , 'SCO',  3, 'Jack Hendry', false),
  ('SCO-4'     , 'SCO',  4, 'Kieran Tierney', false),
  ('SCO-5'     , 'SCO',  5, 'Aaron Hickey', false),
  ('SCO-6'     , 'SCO',  6, 'Andrew Robertson', false),
  ('SCO-7'     , 'SCO',  7, 'Scott McKenna', false),
  ('SCO-8'     , 'SCO',  8, 'John Souttar', false),
  ('SCO-9'     , 'SCO',  9, 'Anthony Ralston', false),
  ('SCO-10'    , 'SCO', 10, 'Grant Hanley', false),
  ('SCO-11'    , 'SCO', 11, 'Scott McTominay', false),
  ('SCO-12'    , 'SCO', 12, 'Billy Gilmour', false),
  ('SCO-13'    , 'SCO', 13, 'Foto do Time', true),
  ('SCO-14'    , 'SCO', 14, 'Lewis Ferguson', false),
  ('SCO-15'    , 'SCO', 15, 'Ryan Christie', false),
  ('SCO-16'    , 'SCO', 16, 'Kenny McLean', false),
  ('SCO-17'    , 'SCO', 17, 'John McGinn', false),
  ('SCO-18'    , 'SCO', 18, 'Lyndon Dykes', false),
  ('SCO-19'    , 'SCO', 19, 'Che Adams', false),
  ('SCO-20'    , 'SCO', 20, 'Ben Gannon-Doak', false)
on conflict do nothing;

-- SEN - Senegal
insert into stickers (id, team_id, number, player_name, is_special) values
  ('SEN-1'     , 'SEN',  1, 'Escudo Senegal', true),
  ('SEN-2'     , 'SEN',  2, 'Eduardo Mendy', false),
  ('SEN-3'     , 'SEN',  3, 'Yehvann Diouf', false),
  ('SEN-4'     , 'SEN',  4, 'Moussa Niakhaté', false),
  ('SEN-5'     , 'SEN',  5, 'Abdoulaye Seck', false),
  ('SEN-6'     , 'SEN',  6, 'Ismail Jakobs', false),
  ('SEN-7'     , 'SEN',  7, 'El Hadji Malick Diouf', false),
  ('SEN-8'     , 'SEN',  8, 'Kalidou Koulibaly', false),
  ('SEN-9'     , 'SEN',  9, 'Idrissa Gana Gueye', false),
  ('SEN-10'    , 'SEN', 10, 'Pape Matar Sarr', false),
  ('SEN-11'    , 'SEN', 11, 'Pape Gueye', false),
  ('SEN-12'    , 'SEN', 12, 'Habib Diarra', false),
  ('SEN-13'    , 'SEN', 13, 'Foto do Time', true),
  ('SEN-14'    , 'SEN', 14, 'Lamine Camara', false),
  ('SEN-15'    , 'SEN', 15, 'Sadio Mane', false),
  ('SEN-16'    , 'SEN', 16, 'Ismaïla Sarr', false),
  ('SEN-17'    , 'SEN', 17, 'Boulaye Dia', false),
  ('SEN-18'    , 'SEN', 18, 'Iliman Ndiaye', false),
  ('SEN-19'    , 'SEN', 19, 'Nicolas Jackson', false),
  ('SEN-20'    , 'SEN', 20, 'Krepin Diatta', false)
on conflict do nothing;

-- SUI - Suíça
insert into stickers (id, team_id, number, player_name, is_special) values
  ('SUI-1'     , 'SUI',  1, 'Escudo Suíça', true),
  ('SUI-2'     , 'SUI',  2, 'Gregor Kobel', false),
  ('SUI-3'     , 'SUI',  3, 'Yvon Mvogo', false),
  ('SUI-4'     , 'SUI',  4, 'Manuel Akanji', false),
  ('SUI-5'     , 'SUI',  5, 'Ricardo Rodriguez', false),
  ('SUI-6'     , 'SUI',  6, 'Nico Elvedi', false),
  ('SUI-7'     , 'SUI',  7, 'Aurèle Amenda', false),
  ('SUI-8'     , 'SUI',  8, 'Silvan Widmer', false),
  ('SUI-9'     , 'SUI',  9, 'Granit Xhaka', false),
  ('SUI-10'    , 'SUI', 10, 'Denis Zakaria', false),
  ('SUI-11'    , 'SUI', 11, 'Remo Freuler', false),
  ('SUI-12'    , 'SUI', 12, 'Fabian Rieder', false),
  ('SUI-13'    , 'SUI', 13, 'Foto do Time', true),
  ('SUI-14'    , 'SUI', 14, 'Ardon Jashari', false),
  ('SUI-15'    , 'SUI', 15, 'Johan Manzambi', false),
  ('SUI-16'    , 'SUI', 16, 'Michel Aebischer', false),
  ('SUI-17'    , 'SUI', 17, 'Breel Embolo', false),
  ('SUI-18'    , 'SUI', 18, 'Ruben Vargas', false),
  ('SUI-19'    , 'SUI', 19, 'Dan Ndoye', false),
  ('SUI-20'    , 'SUI', 20, 'Zeki Amdouni', false)
on conflict do nothing;

-- SWE - Suécia
insert into stickers (id, team_id, number, player_name, is_special) values
  ('SWE-1'     , 'SWE',  1, 'Escudo Suécia', true),
  ('SWE-2'     , 'SWE',  2, 'Victor Johansson', false),
  ('SWE-3'     , 'SWE',  3, 'Isak Hien', false),
  ('SWE-4'     , 'SWE',  4, 'Gabriel Gudmundsson', false),
  ('SWE-5'     , 'SWE',  5, 'Emil Holm', false),
  ('SWE-6'     , 'SWE',  6, 'Victor Nilsson Lindelöf', false),
  ('SWE-7'     , 'SWE',  7, 'Gustaf Lagerbielke', false),
  ('SWE-8'     , 'SWE',  8, 'Lucas Bergvall', false),
  ('SWE-9'     , 'SWE',  9, 'Hugo Larsson', false),
  ('SWE-10'    , 'SWE', 10, 'Jesper Karlström', false),
  ('SWE-11'    , 'SWE', 11, 'Yasin Ayari', false),
  ('SWE-12'    , 'SWE', 12, 'Mattias Svanberg', false),
  ('SWE-13'    , 'SWE', 13, 'Foto do Time', true),
  ('SWE-14'    , 'SWE', 14, 'Daniel Svensson', false),
  ('SWE-15'    , 'SWE', 15, 'Ken Sema', false),
  ('SWE-16'    , 'SWE', 16, 'Roony Bardghji', false),
  ('SWE-17'    , 'SWE', 17, 'Dejan Kulusevski', false),
  ('SWE-18'    , 'SWE', 18, 'Anthony Elanga', false),
  ('SWE-19'    , 'SWE', 19, 'Alexander Isak', false),
  ('SWE-20'    , 'SWE', 20, 'Viktor Gyökeres', false)
on conflict do nothing;

-- TUN - Tunísia
insert into stickers (id, team_id, number, player_name, is_special) values
  ('TUN-1'     , 'TUN',  1, 'Escudo Tunísia', true),
  ('TUN-2'     , 'TUN',  2, 'Bechir Ben Said', false),
  ('TUN-3'     , 'TUN',  3, 'Aymen Dahmen', false),
  ('TUN-4'     , 'TUN',  4, 'Van Valery', false),
  ('TUN-5'     , 'TUN',  5, 'Montassar Talbi', false),
  ('TUN-6'     , 'TUN',  6, 'Yassine Meriah', false),
  ('TUN-7'     , 'TUN',  7, 'Ali Abdi', false),
  ('TUN-8'     , 'TUN',  8, 'Dylan Bronn', false),
  ('TUN-9'     , 'TUN',  9, 'Ellyes Skhiri', false),
  ('TUN-10'    , 'TUN', 10, 'Aissa Laidouni', false),
  ('TUN-11'    , 'TUN', 11, 'Ferjani Sassi', false),
  ('TUN-12'    , 'TUN', 12, 'Mohamed Ali Ben Romdhane', false),
  ('TUN-13'    , 'TUN', 13, 'Foto do Time', true),
  ('TUN-14'    , 'TUN', 14, 'Hannibal Mejbri', false),
  ('TUN-15'    , 'TUN', 15, 'Elias Achouri', false),
  ('TUN-16'    , 'TUN', 16, 'Elias Saad', false),
  ('TUN-17'    , 'TUN', 17, 'Hazem Mastouri', false),
  ('TUN-18'    , 'TUN', 18, 'Ismael Gharbi', false),
  ('TUN-19'    , 'TUN', 19, 'Sayfallah Ltaief', false),
  ('TUN-20'    , 'TUN', 20, 'Naim Sliti', false)
on conflict do nothing;

-- TUR - Turquia
insert into stickers (id, team_id, number, player_name, is_special) values
  ('TUR-1'     , 'TUR',  1, 'Escudo Turquia', true),
  ('TUR-2'     , 'TUR',  2, 'Ugurcan Cakir', false),
  ('TUR-3'     , 'TUR',  3, 'Mert Muldur', false),
  ('TUR-4'     , 'TUR',  4, 'Zeki Celik', false),
  ('TUR-5'     , 'TUR',  5, 'Abdulkerim Bardakci', false),
  ('TUR-6'     , 'TUR',  6, 'Caglar Soyuncu', false),
  ('TUR-7'     , 'TUR',  7, 'Merih Demiral', false),
  ('TUR-8'     , 'TUR',  8, 'Ferdi Kadioglu', false),
  ('TUR-9'     , 'TUR',  9, 'Kaan Ayhan', false),
  ('TUR-10'    , 'TUR', 10, 'Ismail Yuksek', false),
  ('TUR-11'    , 'TUR', 11, 'Hakan Calhanoglu', false),
  ('TUR-12'    , 'TUR', 12, 'Orkun Kokcu', false),
  ('TUR-13'    , 'TUR', 13, 'Foto do Time', true),
  ('TUR-14'    , 'TUR', 14, 'Arda Güler', false),
  ('TUR-15'    , 'TUR', 15, 'Irfan Can Kahveci', false),
  ('TUR-16'    , 'TUR', 16, 'Yunus Akgun', false),
  ('TUR-17'    , 'TUR', 17, 'Can Uzun', false),
  ('TUR-18'    , 'TUR', 18, 'Baris Alper Yilmaz', false),
  ('TUR-19'    , 'TUR', 19, 'Kerem Akturkoglu', false),
  ('TUR-20'    , 'TUR', 20, 'Kenan Yildiz', false)
on conflict do nothing;

-- URY - Uruguai
insert into stickers (id, team_id, number, player_name, is_special) values
  ('URY-1'     , 'URY',  1, 'Escudo Uruguai', true),
  ('URY-2'     , 'URY',  2, 'Sergio Rochet', false),
  ('URY-3'     , 'URY',  3, 'Santiago Mele', false),
  ('URY-4'     , 'URY',  4, 'Ronald Araujo', false),
  ('URY-5'     , 'URY',  5, 'José María Giménez', false),
  ('URY-6'     , 'URY',  6, 'Sebastian Caceres', false),
  ('URY-7'     , 'URY',  7, 'Mathias Olivera', false),
  ('URY-8'     , 'URY',  8, 'Guillermo Varela', false),
  ('URY-9'     , 'URY',  9, 'Nahitan Nandez', false),
  ('URY-10'    , 'URY', 10, 'Federico Valverde', false),
  ('URY-11'    , 'URY', 11, 'Giorgian De Arrascaeta', false),
  ('URY-12'    , 'URY', 12, 'Rodrigo Bentancur', false),
  ('URY-13'    , 'URY', 13, 'Foto do Time', true),
  ('URY-14'    , 'URY', 14, 'Manuel Ugarte', false),
  ('URY-15'    , 'URY', 15, 'Nicolás de la Cruz', false),
  ('URY-16'    , 'URY', 16, 'Maxi Araujo', false),
  ('URY-17'    , 'URY', 17, 'Darwin Núñez', false),
  ('URY-18'    , 'URY', 18, 'Federico Viñas', false),
  ('URY-19'    , 'URY', 19, 'Rodrigo Aguirre', false),
  ('URY-20'    , 'URY', 20, 'Facundo Pellistri', false)
on conflict do nothing;

-- USA - Estados Unidos
insert into stickers (id, team_id, number, player_name, is_special) values
  ('USA-1'     , 'USA',  1, 'Escudo EUA', true),
  ('USA-2'     , 'USA',  2, 'Matt Freese', false),
  ('USA-3'     , 'USA',  3, 'Chris Richards', false),
  ('USA-4'     , 'USA',  4, 'Tim Ream', false),
  ('USA-5'     , 'USA',  5, 'Mark McKenzie', false),
  ('USA-6'     , 'USA',  6, 'Alex Freeman', false),
  ('USA-7'     , 'USA',  7, 'Antonee Robinson', false),
  ('USA-8'     , 'USA',  8, 'Tyler Adams', false),
  ('USA-9'     , 'USA',  9, 'Tanner Tessmann', false),
  ('USA-10'    , 'USA', 10, 'Weston McKennie', false),
  ('USA-11'    , 'USA', 11, 'Christian Roldan', false),
  ('USA-12'    , 'USA', 12, 'Timothy Weah', false),
  ('USA-13'    , 'USA', 13, 'Foto do Time', true),
  ('USA-14'    , 'USA', 14, 'Diego Luna', false),
  ('USA-15'    , 'USA', 15, 'Malik Tillman', false),
  ('USA-16'    , 'USA', 16, 'Christian Pulisic', false),
  ('USA-17'    , 'USA', 17, 'Brenden Aaronson', false),
  ('USA-18'    , 'USA', 18, 'Ricardo Pepi', false),
  ('USA-19'    , 'USA', 19, 'Haji Wright', false),
  ('USA-20'    , 'USA', 20, 'Folarin Balogun', false)
on conflict do nothing;

-- UZB - Uzbequistão
insert into stickers (id, team_id, number, player_name, is_special) values
  ('UZB-1'     , 'UZB',  1, 'Escudo Uzbequistão', true),
  ('UZB-2'     , 'UZB',  2, 'Utkir Yusupov', false),
  ('UZB-3'     , 'UZB',  3, 'Farrukh Savfiev', false),
  ('UZB-4'     , 'UZB',  4, 'Sherzod Nasrullaev', false),
  ('UZB-5'     , 'UZB',  5, 'Umar Eshmurodov', false),
  ('UZB-6'     , 'UZB',  6, 'Husniddin Aliqulov', false),
  ('UZB-7'     , 'UZB',  7, 'Rustamjon Ashurmatov', false),
  ('UZB-8'     , 'UZB',  8, 'Khojiakbar Alijonov', false),
  ('UZB-9'     , 'UZB',  9, 'Abdukodir Khusanov', false),
  ('UZB-10'    , 'UZB', 10, 'Odiljon Hamrobekov', false),
  ('UZB-11'    , 'UZB', 11, 'Otabek Shukurov', false),
  ('UZB-12'    , 'UZB', 12, 'Jamshid Iskanderov', false),
  ('UZB-13'    , 'UZB', 13, 'Foto do Time', true),
  ('UZB-14'    , 'UZB', 14, 'Azizbek Turgunboev', false),
  ('UZB-15'    , 'UZB', 15, 'Khojimat Erkinov', false),
  ('UZB-16'    , 'UZB', 16, 'Eldor Shomurodov', false),
  ('UZB-17'    , 'UZB', 17, 'Oston Urunov', false),
  ('UZB-18'    , 'UZB', 18, 'Jaloliddin Masharipov', false),
  ('UZB-19'    , 'UZB', 19, 'Igor Sergeev', false),
  ('UZB-20'    , 'UZB', 20, 'Abbosbek Fayzullaev', false)
on conflict do nothing;

-- ZAF - África do Sul
insert into stickers (id, team_id, number, player_name, is_special) values
  ('ZAF-1'     , 'ZAF',  1, 'Escudo África do Sul', true),
  ('ZAF-2'     , 'ZAF',  2, 'Ronwen Williams', false),
  ('ZAF-3'     , 'ZAF',  3, 'Sipho Chaine', false),
  ('ZAF-4'     , 'ZAF',  4, 'Aubrey Modiba', false),
  ('ZAF-5'     , 'ZAF',  5, 'Samukele Kabini', false),
  ('ZAF-6'     , 'ZAF',  6, 'Mbekezeli Mbokazi', false),
  ('ZAF-7'     , 'ZAF',  7, 'Khulumani Ndamane', false),
  ('ZAF-8'     , 'ZAF',  8, 'Siyabonga Ngezana', false),
  ('ZAF-9'     , 'ZAF',  9, 'Khuliso Mudau', false),
  ('ZAF-10'    , 'ZAF', 10, 'Nkosinathi Sibisi', false),
  ('ZAF-11'    , 'ZAF', 11, 'Teboho Mokoena', false),
  ('ZAF-12'    , 'ZAF', 12, 'Thalente Mbatha', false),
  ('ZAF-13'    , 'ZAF', 13, 'Foto do Time', true),
  ('ZAF-14'    , 'ZAF', 14, 'Bathuisi Aubaas', false),
  ('ZAF-15'    , 'ZAF', 15, 'Yaya Sithole', false),
  ('ZAF-16'    , 'ZAF', 16, 'Sipho Mbule', false),
  ('ZAF-17'    , 'ZAF', 17, 'Lyle Foster', false),
  ('ZAF-18'    , 'ZAF', 18, 'Ioraam Rayners', false),
  ('ZAF-19'    , 'ZAF', 19, 'Mohau Nkota', false),
  ('ZAF-20'    , 'ZAF', 20, 'Oswin Appolis', false)
on conflict do nothing;
