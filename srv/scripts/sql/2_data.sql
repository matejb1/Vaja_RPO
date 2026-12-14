USE [eshop];

-- ---------------------------------------------------------------------------
-- ORDER_STATUS
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ORDER_STATUS] ([CODE], [NAME_EN], [NAME_SL], [NAME_DE], [HTML_COLOR_CODE], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  ('PENDING',   'Pending',   'V obdelavi', 'In Bearbeitung', '#F0AD4E', 'system', '2026-12-03', '2026-12-03', 'system'),
  ('DELIVERED', 'Delivered', 'Dostavljeno', 'Zugestellt',    '#28A745', 'system', '2026-12-03', '2026-12-03', 'system'),
  ('CANCELLED', 'Cancelled', 'Preklicano',  'Storniert',     '#DC3545', 'system', '2026-12-03', '2026-12-03', 'system');


-- ---------------------------------------------------------------------------
-- BRAND
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[BRAND] ([NAME], [LOGO_URL], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  ('Vitakraft', '/images/brands/vitakraft.png', 'system', '2026-12-11', '2026-12-11', 'system'),
  ('Versele-Laga', '/images/brands/versele-laga.png', 'system', '2026-12-11', '2026-12-11', 'system'),
  ('JR Farm', '/images/brands/jr-farm.png', 'system', '2026-12-11', '2026-12-11', 'system'),
  ('Trixie', '/images/brands/trixie.png', 'system', '2026-12-11', '2026-12-11', 'system');


-- ---------------------------------------------------------------------------
-- SUPPLIER
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[SUPPLIER] ([NAME], [EMAIL], [PHONE], [WEBSITE_URL], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  ('PetDistribucija d.o.o.', 'info@petdistribucija.example', '012 345 678', 'https://petdistribucija.example', 'system', '2026-12-11', '2026-12-11', 'system'),
  ('ZooVeleprodaja d.o.o.',  'prodaja@zooveleprodaja.example', '023 456 789', NULL, 'system', '2026-12-11', '2026-12-11', 'system');


-- ---------------------------------------------------------------------------
-- CATEGORY (glavne)
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[CATEGORY] ([ID_PARENT], [NAME_SI], [NAME_EN], [NAME_DE], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  (NULL, 'Hrana', 'Food', 'Futter', 'system', '2026-12-11', '2026-12-11', 'system'),
  (NULL, 'Kletke in oprema', 'Cages & Equipment', 'Käfige & Zubehör', 'system', '2026-12-11', '2026-12-11', 'system');


-- ---------------------------------------------------------------------------
-- CATEGORY (podkategorije)
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[CATEGORY] ([ID_PARENT], [NAME_SI], [NAME_EN], [NAME_DE], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  ((SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = 'Hrana'), 'Seno', 'Hay', 'Heu', 'system', '2026-12-11', '2026-12-11', 'system'),
  ((SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = 'Hrana'), 'Priboljški', 'Treats', 'Snacks', 'system', '2026-12-11', '2026-12-11', 'system'),
  ((SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = 'Kletke in oprema'), 'Kletke', 'Cages', 'Käfige', 'system', '2026-12-11', '2026-12-11', 'system'),
  ((SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = 'Hrana'), 'Suha hrana', 'Dry food', 'Trockenfutter', 'system', '2026-12-11', '2026-12-11', 'system'),
  ((SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = 'Kletke in oprema'), 'Oprema', 'Equipment', 'Zubehör', 'system', '2026-12-11', '2026-12-11', 'system');

-- ---------------------------------------------------------------------------
-- ADDRESS (poslovalnice)
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ADDRESS] ([STREET_NAME], [STREET_NUMBER], [POSTAL_CODE], [CITY], [ID_USER], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  (N'Šmartinska cesta', N'152', N'1000', N'Ljubljana',  NULL, 'system', '2026-12-11', '2026-12-11', 'system'), -- BTC Citypark
  (N'Pobreška cesta',   N'18',  N'2000', N'Maribor',    NULL, 'system', '2026-12-11', '2026-12-11', 'system'), -- Europark
  (N'Otoška cesta',     N'5',   N'8000', N'Novo mesto', NULL, 'system', '2026-12-11', '2026-12-11', 'system'); -- Qlandia


-- ---------------------------------------------------------------------------
-- SHOP
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[SHOP] ([NAME], [ID_ADDRESS], [PHONE], [MANAGER_NAME], [MANAGER_EMAIL], [WORKING_HOURS_SI], [WORKING_HOURS_EN], [WORKING_HOURS_DE], [LATITUDE], [LONGITUDE], [IMAGE_URL], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  (N'Taček BTC Ljubljana',
   (SELECT ID FROM [dbo].[ADDRESS] WHERE STREET_NAME = 'Šmartinska cesta' AND CITY = 'Ljubljana'),
   '011 111 111', N'Ana Novak', N'ana.novak@tacek.example',
   N'Pon–Sob 9:00–21:00', N'Mon–Sat 9:00–21:00', N'Mo–Sa 9:00–21:00',
   46.065000, 14.546000, '/images/shops/ljubljana.jpg',
   'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Taček Europark Maribor',
   (SELECT ID FROM [dbo].[ADDRESS] WHERE STREET_NAME = 'Pobreška cesta' AND CITY = 'Maribor'),
   '022 222 222', N'Marko Kranjc', N'marko.kranjc@tacek.example',
   N'Pon–Sob 9:00–21:00', N'Mon–Sat 9:00–21:00', N'Mo–Sa 9:00–21:00',
   46.554000, 15.656000, '/images/shops/maribor.jpg',
   'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Taček Qlandia Novo mesto',
   (SELECT ID FROM [dbo].[ADDRESS] WHERE STREET_NAME = 'Otoška cesta' AND CITY = 'Novo mesto'),
   '073 333 333', N'Petra Zupan', N'petra.zupan@tacek.example',
   N'Pon–Sob 8:00–20:00', N'Mon–Sat 8:00–20:00', N'Mo–Sa 8:00–20:00',
   45.806000, 15.162000, '/images/shops/novo-mesto.jpg',
   'system', '2026-12-11', '2026-12-11', 'system');


-- ---------------------------------------------------------------------------
-- ITEM (male živali - Ljubljana)
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ITEM] ([TITLE], [DESCRIPTION], [STOCK], [ID_BRAND], [ID_CATEGORY], [ID_SUPPLIER], [ITEM_PRICE_NO_VAT], [ITEM_PRICE_VAT], [VAT], [IMAGE_URL], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  ('JR Farm seno z regratom 1 kg', N'Sveže travniško seno z regratom za zajce in morske prašičke.', 50,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = 'JR Farm'),
   (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = 'Seno'),
   (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = 'PetDistribucija d.o.o.'),
   5.00, 6.10, 0.22, '/images/items/jr-farm-seno.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  ('Vitakraft Kracker z medom', N'Hrustljavi priboljški za hrčke in zajce.', 80,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = 'Vitakraft'),
   (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Priboljški'),
   (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = 'ZooVeleprodaja d.o.o.'),
   3.20, 3.90, 0.22, '/images/items/vitakraft-kracker.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  ('Versele-Laga Cuni Nature 1,5 kg', N'Popolna hrana za zajce z veliko vlakninami.', 40,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = 'Versele-Laga'),
   (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = 'Seno'),
   (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = 'ZooVeleprodaja d.o.o.'),
   8.00, 9.76, 0.22, '/images/items/cuni-nature.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  ('Trixie kletka za zajce 100 cm', N'Prostorna kletka s plastičnim dnom in vrati na vrhu.', 10,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = 'Trixie'),
   (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = 'Kletke'),
   (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = 'PetDistribucija d.o.o.'),
   59.00, 71.98, 0.22, '/images/items/trixie-kletka.jpg', 'system', '2026-12-11', '2026-12-11', 'system');


-- ---------------------------------------------------------------------------
-- ITEM (male živali - Ljubljana, dodatni)
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ITEM] ([TITLE], [DESCRIPTION], [STOCK], [ID_BRAND], [ID_CATEGORY], [ID_SUPPLIER], [ITEM_PRICE_NO_VAT], [ITEM_PRICE_VAT], [VAT], [IMAGE_URL], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  (N'Vitakraft Menu Vital za zajce 1 kg', N'Uravnotežena mešanica zrnja, zelenjave in zelišč za odrasle zajce.', 60,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Vitakraft'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Suha hrana'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   4.50, 5.49, 0.22, N'/images/items/vitakraft-menu-vital.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Versele-Laga Cavia Complete 1,75 kg', N'Peleti z vitaminom C za morske prašičke.', 35,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Versele-Laga'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Suha hrana'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   9.20, 11.22, 0.22, N'/images/items/cavia-complete.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Versele-Laga Crispy Muesli za hrčke 1 kg', N'Hrustljav muesli s semeni in žitaricami za hrčke.', 45,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Versele-Laga'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Suha hrana'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   3.90, 4.76, 0.22, N'/images/items/crispy-muesli-hrcki.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'JR Farm seno z ognjičem 500 g', N'Gorsko seno s cvetovi ognjiča.', 70,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'JR Farm'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Seno'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   3.80, 4.64, 0.22, N'/images/items/jr-farm-seno-ognjic.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Vitakraft Drops z jogurtom 75 g', N'Priljubljeni jogurtovi bonbončki za glodavce.', 120,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Vitakraft'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Priboljški'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   1.60, 1.95, 0.22, N'/images/items/vitakraft-drops.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'JR Farm korenčkov čips 125 g', N'Posušeni koščki korenja brez dodanega sladkorja.', 55,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'JR Farm'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Priboljški'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   2.90, 3.54, 0.22, N'/images/items/jr-farm-korencek.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie vrbove palčke za glodanje, 3 kos', N'Naravne palčke za zdrave zobe.', 90,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Priboljški'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   2.40, 2.93, 0.22, N'/images/items/trixie-vrbove-palcke.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie kletka za hrčke 50 cm', N'Kompaktna kletka z dvema nadstropjema in kolesom.', 15,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Kletke'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   29.00, 35.38, 0.22, N'/images/items/trixie-kletka-hrcki.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie lesena hišica za hrčke', N'Hišica iz neobdelanega lesa za počitek in skrivanje.', 25,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Kletke'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   8.50, 10.37, 0.22, N'/images/items/trixie-hisica.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Vitakraft kletka za morske prašičke 120 cm', N'Velika kletka z ograjo in dvema vhodoma.', 0,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Vitakraft'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Kletke'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   79.00, 96.38, 0.22, N'/images/items/vitakraft-kletka-prasicki.jpg', 'system', '2026-12-11', '2026-12-11', 'system');

-- ---------------------------------------------------------------------------
-- ITEM (psi in mačke - Maribor)
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ITEM] ([TITLE], [DESCRIPTION], [STOCK], [ID_BRAND], [ID_CATEGORY], [ID_SUPPLIER], [ITEM_PRICE_NO_VAT], [ITEM_PRICE_VAT], [VAT], [IMAGE_URL], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  (N'Versele-Laga Opti Life za odrasle pse 2,5 kg', N'Popolna suha hrana s piščancem za odrasle pse srednjih pasem.', 30,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Versele-Laga'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Suha hrana'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   15.00, 18.30, 0.22, N'/images/items/opti-life-pes.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Versele-Laga Opti Life za odrasle mačke 1 kg', N'Suha hrana z lososom za odrasle mačke.', 40,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Versele-Laga'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Suha hrana'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   7.50, 9.15, 0.22, N'/images/items/opti-life-macka.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Vitakraft Beef Stick za pse, 12 kos', N'Mesne palčke z govedino za nagrajevanje.', 100,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Vitakraft'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Priboljški'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   4.00, 4.88, 0.22, N'/images/items/beef-stick.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Vitakraft Cat Stick s piščancem, 6 kos', N'Mehke mesne palčke za mačke.', 90,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Vitakraft'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Priboljški'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   2.50, 3.05, 0.22, N'/images/items/cat-stick.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie povodec za pse 2 m', N'Najlonski povodec z ročajem in kovinsko zaponko.', 25,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Oprema'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   9.00, 10.98, 0.22, N'/images/items/trixie-povodec.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie praskalnik za mačke 60 cm', N'Praskalnik s sisalom in mehko ležalno ploščo.', 12,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Oprema'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   25.00, 30.50, 0.22, N'/images/items/trixie-praskalnik.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie gumijasta žoga za pse 6 cm', N'Trpežna žoga iz naravne gume za igro in metanje.', 60,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Oprema'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   3.00, 3.66, 0.22, N'/images/items/trixie-zoga.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie skledica iz nerjavnega jekla 0,75 l', N'Skledica za hrano ali vodo z gumijastim dnom proti drsenju.', 45,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Oprema'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   5.50, 6.71, 0.22, N'/images/items/trixie-skledica.jpg', 'system', '2026-12-11', '2026-12-11', 'system');


-- ---------------------------------------------------------------------------
-- ITEM (konji - Novo mesto)
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ITEM] ([TITLE], [DESCRIPTION], [STOCK], [ID_BRAND], [ID_CATEGORY], [ID_SUPPLIER], [ITEM_PRICE_NO_VAT], [ITEM_PRICE_VAT], [VAT], [IMAGE_URL], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  (N'JR Farm travniško seno za konje 15 kg', N'Kakovostno seno prve košnje za vsakodnevno krmljenje.', 20,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'JR Farm'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Seno'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   12.00, 14.64, 0.22, N'/images/items/jr-farm-seno-konji.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Versele-Laga müsli za konje 15 kg', N'Mešanica žitaric, zelišč in vitaminov za konje v rekreaciji.', 15,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Versele-Laga'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Suha hrana'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   22.00, 26.84, 0.22, N'/images/items/musli-konji.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Vitakraft priboljški za konje z jabolkom 1 kg', N'Hrustljavi koščki z jabolkom za nagrajevanje.', 50,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Vitakraft'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Priboljški'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   4.50, 5.49, 0.22, N'/images/items/vitakraft-konji-jabolko.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'JR Farm korenčkovi koščki za konje 1 kg', N'Posušeno korenje brez dodatkov.', 40,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'JR Farm'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Priboljški'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   3.80, 4.64, 0.22, N'/images/items/jr-farm-korencek-konji.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie solni kamen za konje 2 kg', N'Naravni kamen za lizanje z minerali.', 35,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Priboljški'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   3.50, 4.27, 0.22, N'/images/items/trixie-solni-kamen.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie krtača za konje', N'Mehka krtača za vsakodnevno nego dlake.', 30,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Oprema'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   6.00, 7.32, 0.22, N'/images/items/trixie-krtaca-konji.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie glavnik za grivo in rep', N'Aluminijast glavnik za razčesavanje grive.', 30,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Oprema'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   4.00, 4.88, 0.22, N'/images/items/trixie-glavnik.jpg', 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie vodilna vrv za konje 2,5 m', N'Trpežna vrv s karabinom za vodenje konja.', 18,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Oprema'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   8.00, 9.76, 0.22, N'/images/items/trixie-vrv-konji.jpg', 'system', '2026-12-11', '2026-12-11', 'system');


-- ---------------------------------------------------------------------------
-- SHOP_ITEM (vsaka poslovalnica prodaja izdelke za svoje živali)
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[SHOP_ITEM] ([ID_SHOP], [ID_ITEM], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
SELECT s.ID, i.ID, 'system', '2026-12-11', '2026-12-11', 'system'
FROM (VALUES
  -- Ljubljana: male živali
  (N'Ljubljana', N'JR Farm seno z regratom 1 kg'),
  (N'Ljubljana', N'Vitakraft Kracker z medom'),
  (N'Ljubljana', N'Versele-Laga Cuni Nature 1,5 kg'),
  (N'Ljubljana', N'Trixie kletka za zajce 100 cm'),
  (N'Ljubljana', N'Vitakraft Menu Vital za zajce 1 kg'),
  (N'Ljubljana', N'Versele-Laga Cavia Complete 1,75 kg'),
  (N'Ljubljana', N'Versele-Laga Crispy Muesli za hrčke 1 kg'),
  (N'Ljubljana', N'JR Farm seno z ognjičem 500 g'),
  (N'Ljubljana', N'Vitakraft Drops z jogurtom 75 g'),
  (N'Ljubljana', N'JR Farm korenčkov čips 125 g'),
  (N'Ljubljana', N'Trixie vrbove palčke za glodanje, 3 kos'),
  (N'Ljubljana', N'Trixie kletka za hrčke 50 cm'),
  (N'Ljubljana', N'Trixie lesena hišica za hrčke'),
  (N'Ljubljana', N'Vitakraft kletka za morske prašičke 120 cm'),
  -- Maribor: psi in mačke
  (N'Maribor', N'Versele-Laga Opti Life za odrasle pse 2,5 kg'),
  (N'Maribor', N'Versele-Laga Opti Life za odrasle mačke 1 kg'),
  (N'Maribor', N'Vitakraft Beef Stick za pse, 12 kos'),
  (N'Maribor', N'Vitakraft Cat Stick s piščancem, 6 kos'),
  (N'Maribor', N'Trixie povodec za pse 2 m'),
  (N'Maribor', N'Trixie praskalnik za mačke 60 cm'),
  (N'Maribor', N'Trixie gumijasta žoga za pse 6 cm'),
  (N'Maribor', N'Trixie skledica iz nerjavnega jekla 0,75 l'),
  -- Novo mesto: konji
  (N'Novo mesto', N'JR Farm travniško seno za konje 15 kg'),
  (N'Novo mesto', N'Versele-Laga müsli za konje 15 kg'),
  (N'Novo mesto', N'Vitakraft priboljški za konje z jabolkom 1 kg'),
  (N'Novo mesto', N'JR Farm korenčkovi koščki za konje 1 kg'),
  (N'Novo mesto', N'Trixie solni kamen za konje 2 kg'),
  (N'Novo mesto', N'Trixie krtača za konje'),
  (N'Novo mesto', N'Trixie glavnik za grivo in rep'),
  (N'Novo mesto', N'Trixie vodilna vrv za konje 2,5 m')
) AS v (SHOP, TITLE)
JOIN [dbo].[SHOP] s ON s.NAME LIKE N'%' + v.SHOP + N'%'
JOIN [dbo].[ITEM] i ON i.TITLE = v.TITLE;
