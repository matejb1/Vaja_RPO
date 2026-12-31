USE [eshop];

-- ---------------------------------------------------------------------------
-- ORDER_STATUS
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ORDER_STATUS] ([CODE], [NAME_EN], [NAME_SL], [NAME_DE], [HTML_COLOR_CODE], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  ('PENDING',   'Pending',   'V obdelavi',  'In Bearbeitung', '#F59E0B', 'system', '2026-12-03', '2026-12-03', 'system'),
  ('AVAILABLE', 'Available', 'Na voljo',    'Abholbereit',    '#3B82F6', 'system', '2026-12-03', '2026-12-03', 'system'),
  ('DELIVERED', 'Delivered', 'Dostavljeno', 'Zugestellt',     '#22C55E', 'system', '2026-12-03', '2026-12-03', 'system');


-- ---------------------------------------------------------------------------
-- BRAND
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[BRAND] ([NAME], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  ('Vitakraft', 'system', '2026-12-11', '2026-12-11', 'system'),
  ('Versele-Laga', 'system', '2026-12-11', '2026-12-11', 'system'),
  ('JR Farm', 'system', '2026-12-11', '2026-12-11', 'system'),
  ('Trixie', 'system', '2026-12-11', '2026-12-11', 'system');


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
INSERT INTO [dbo].[SHOP] ([NAME], [ID_ADDRESS], [PHONE], [MANAGER_NAME], [MANAGER_EMAIL], [WORKING_HOURS_SI], [WORKING_HOURS_EN], [WORKING_HOURS_DE], [LATITUDE], [LONGITUDE], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  (N'Taček BTC Ljubljana',
   (SELECT ID FROM [dbo].[ADDRESS] WHERE STREET_NAME = 'Šmartinska cesta' AND CITY = 'Ljubljana'),
   '011 111 111', N'Ana Novak', N'ana.novak@tacek.example',
   N'Pon–Sob 9:00–21:00', N'Mon–Sat 9:00–21:00', N'Mo–Sa 9:00–21:00',
   46.065000, 14.546000,
   'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Taček Europark Maribor',
   (SELECT ID FROM [dbo].[ADDRESS] WHERE STREET_NAME = 'Pobreška cesta' AND CITY = 'Maribor'),
   '022 222 222', N'Marko Kranjc', N'marko.kranjc@tacek.example',
   N'Pon–Sob 9:00–21:00', N'Mon–Sat 9:00–21:00', N'Mo–Sa 9:00–21:00',
   46.554000, 15.656000,
   'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Taček Qlandia Novo mesto',
   (SELECT ID FROM [dbo].[ADDRESS] WHERE STREET_NAME = 'Otoška cesta' AND CITY = 'Novo mesto'),
   '073 333 333', N'Petra Zupan', N'petra.zupan@tacek.example',
   N'Pon–Sob 8:00–20:00', N'Mon–Sat 8:00–20:00', N'Mo–Sa 8:00–20:00',
   45.806000, 15.162000,
   'system', '2026-12-11', '2026-12-11', 'system');


-- ---------------------------------------------------------------------------
-- ITEM (male živali - Ljubljana)
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ITEM] ([TITLE], [SHORT_DESCRIPTION_SL], [LONG_DESCRIPTION_SL], [SHORT_DESCRIPTION_EN], [LONG_DESCRIPTION_EN], [SHORT_DESCRIPTION_DE], [LONG_DESCRIPTION_DE], [WEBSITE_URL], [WARRANTY], [STOCK], [ID_BRAND], [ID_CATEGORY], [ID_SUPPLIER], [ITEM_PRICE_NO_VAT], [ITEM_PRICE_VAT], [VAT], [IS_FAVORITE], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  ('JR Farm seno z regratom 1 kg', N'Sveže travniško seno z regratom za zajce in morske prašičke.', N'Seno JR Farm je pridelano na naravnih travnikih in obogateno s posušenimi listi in cvetovi regrata. Regrat spodbuja prebavo in poskrbi za prijeten vonj, ki živali spodbudi k hranjenju. Dolga stebla sena skrbijo za pravilno obrabo zob, kar je pri zajcih in morskih prašičkih ključno za zdravje. Visoka vsebnost surove vlaknine podpira delovanje črevesja in preprečuje prebavne težave. Seno naj bo živalim na voljo ves dan in naj predstavlja glavni del njihove prehrane. Pakiranje vsebuje 1 kg sena brez umetnih barvil in konzervansov. Hranite ga na suhem in zračnem mestu, stran od neposredne sončne svetlobe.', N'Fresh meadow hay with dandelion for rabbits and guinea pigs.', N'JR Farm hay is harvested from natural meadows and enriched with dried dandelion leaves and flowers. Dandelion aids digestion and gives the hay a pleasant scent that encourages animals to eat. The long stalks ensure proper tooth wear, which is essential for the health of rabbits and guinea pigs. A high crude fibre content supports gut function and prevents digestive problems. Hay should be available to the animals all day and make up the main part of their diet. The pack contains 1 kg of hay with no artificial colours or preservatives. Store in a dry, well-ventilated place away from direct sunlight.', N'Frisches Wiesenheu mit Löwenzahn für Kaninchen und Meerschweinchen.', N'JR Farm Heu wird auf naturbelassenen Wiesen geerntet und mit getrockneten Löwenzahnblättern und -blüten angereichert. Löwenzahn fördert die Verdauung und sorgt für einen angenehmen Duft, der die Tiere zum Fressen anregt. Die langen Halme sorgen für einen richtigen Zahnabrieb, der für die Gesundheit von Kaninchen und Meerschweinchen entscheidend ist. Der hohe Rohfasergehalt unterstützt die Darmfunktion und beugt Verdauungsproblemen vor. Heu sollte den Tieren den ganzen Tag zur Verfügung stehen und den Hauptteil ihrer Ernährung bilden. Die Packung enthält 1 kg Heu ohne künstliche Farb- und Konservierungsstoffe. Trocken, luftig und vor direkter Sonneneinstrahlung geschützt lagern.', N'https://www.jr-farm.de/en/', 0, 50,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = 'JR Farm'),
   (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = 'Seno'),
   (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = 'PetDistribucija d.o.o.'),
   5.00, 6.10, 0.22, 1, 'system', '2026-12-11', '2026-12-11', 'system'),
  ('Vitakraft Kracker z medom', N'Hrustljavi priboljški za hrčke in zajce.', N'Vitakraft Kracker je klasičen priboljšek, ki ga glodavci obožujejo. Hrustljava mešanica semen in žitaric je nanizana na leseno palčko in povezana z medom. Glodanje palčke zaposli žival in pomaga pri obrabi zob. Kracker je odličen kot občasna nagrada ali za popestritev vsakdana v kletki. Palčko preprosto obesite na rešetke kletke s priloženo kovinsko zaponko. Priporočamo največ eno palčko na teden, saj gre za priboljšek in ne za glavni obrok. Živali morajo imeti ves čas na voljo svežo vodo in seno.', N'Crunchy treats for hamsters and rabbits.', N'Vitakraft Kracker is a classic treat that rodents love. A crunchy mix of seeds and grains is baked onto a wooden stick and bound with honey. Gnawing the stick keeps the animal busy and helps wear down its teeth. Kracker is great as an occasional reward or to add variety to everyday life in the cage. Simply hang the stick on the cage bars with the included metal clip. We recommend no more than one stick per week, as it is a treat and not a main meal. Fresh water and hay must always be available.', N'Knusprige Leckerbissen für Hamster und Kaninchen.', N'Vitakraft Kracker ist ein klassischer Snack, den Nager lieben. Eine knusprige Mischung aus Saaten und Getreide ist auf ein Holzstäbchen gebacken und mit Honig gebunden. Das Benagen des Stäbchens beschäftigt das Tier und hilft beim Zahnabrieb. Kracker eignet sich hervorragend als gelegentliche Belohnung oder als Abwechslung im Käfigalltag. Das Stäbchen einfach mit dem beiliegenden Metallclip am Käfiggitter aufhängen. Wir empfehlen höchstens ein Stäbchen pro Woche, da es sich um einen Snack und keine Hauptmahlzeit handelt. Frisches Wasser und Heu müssen immer zur Verfügung stehen.', N'https://www.vitakraft.com/si/sl/', 0, 80,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = 'Vitakraft'),
   (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Priboljški'),
   (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = 'ZooVeleprodaja d.o.o.'),
   3.20, 3.90, 0.22, 1, 'system', '2026-12-11', '2026-12-11', 'system'),
  ('Versele-Laga Cuni Nature 1,5 kg', N'Popolna hrana za zajce z veliko vlakninami.', N'Cuni Nature je popolna hrana za odrasle pritlikave zajce, sestavljena po vzoru njihove naravne prehrane. Vsebuje veliko travniških zelišč, zelenjave in vlaknin, ki podpirajo zdravo prebavo. Hrana ne vsebuje dodanega sladkorja ali umetnih barvil. Raznolika sestava spodbuja naravno vedenje pri iskanju in izbiranju hrane. Dodani so vitamini in minerali za močne kosti in lepo dlako. Dnevni obrok za odraslega zajca je približno 25 g na kilogram telesne teže. Poleg hrane naj ima žival vedno na voljo neomejeno količino sena in sveže vode. Pakiranje vsebuje 1,5 kg in ima zapiralo za ohranjanje svežine.', N'Complete high-fibre food for rabbits.', N'Cuni Nature is a complete food for adult dwarf rabbits, modelled on their natural diet. It contains plenty of meadow herbs, vegetables and fibre that support healthy digestion. The food contains no added sugar or artificial colours. The varied composition encourages natural foraging and selecting behaviour. Vitamins and minerals are added for strong bones and a beautiful coat. The daily ration for an adult rabbit is about 25 g per kilogram of body weight. In addition to the food, the animal should always have unlimited hay and fresh water. The pack contains 1.5 kg and has a reclosable seal to keep it fresh.', N'Alleinfutter mit viel Rohfaser für Kaninchen.', N'Cuni Nature ist ein Alleinfutter für ausgewachsene Zwergkaninchen, das ihrer natürlichen Ernährung nachempfunden ist. Es enthält viele Wiesenkräuter, Gemüse und Rohfaser, die eine gesunde Verdauung unterstützen. Das Futter enthält keinen zugesetzten Zucker und keine künstlichen Farbstoffe. Die abwechslungsreiche Zusammensetzung fördert das natürliche Such- und Auswahlverhalten. Vitamine und Mineralstoffe sorgen für starke Knochen und schönes Fell. Die Tagesration für ein erwachsenes Kaninchen beträgt etwa 25 g pro Kilogramm Körpergewicht. Zusätzlich sollte das Tier immer unbegrenzt Heu und frisches Wasser zur Verfügung haben. Die Packung enthält 1,5 kg und hat einen Verschluss, der die Frische bewahrt.', N'https://www.versele.com/en/vl', 0, 40,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = 'Versele-Laga'),
   (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = 'Seno'),
   (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = 'ZooVeleprodaja d.o.o.'),
   8.00, 9.76, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  ('Trixie kletka za zajce 100 cm', N'Prostorna kletka s plastičnim dnom in vrati na vrhu.', N'Prostorna kletka Trixie dolžine 100 cm nudi dovolj prostora za enega ali dva pritlikava zajca. Globoko plastično dno preprečuje raztresanje stelje in omogoča enostavno čiščenje. Kovinska rešetka je prašno barvana in odporna na glodanje. Velika vrata na vrhu olajšajo dostop do živali, stranska vrata pa služijo za izhod v tekalnico. Kletka je opremljena s skledico za hrano, napajalnikom in jaslicami za seno. Sestavljanje je preprosto in ne zahteva orodja. Za dobro počutje zajca priporočamo, da ima vsak dan tudi nekaj časa za prosto gibanje izven kletke.', N'Spacious cage with a plastic base and a door on top.', N'The spacious 100 cm Trixie cage offers enough room for one or two dwarf rabbits. The deep plastic base prevents bedding from spilling out and makes cleaning easy. The metal grille is powder-coated and resistant to gnawing. A large door on top makes it easy to reach the animal, while the side door serves as an exit to a run. The cage comes with a food bowl, a water bottle and a hay rack. Assembly is simple and requires no tools. For your rabbit to feel good, we recommend some time for free movement outside the cage every day.', N'Geräumiger Käfig mit Kunststoffwanne und Tür oben.', N'Der geräumige Trixie Käfig mit 100 cm Länge bietet genügend Platz für ein bis zwei Zwergkaninchen. Die tiefe Kunststoffwanne verhindert das Verstreuen der Einstreu und erleichtert die Reinigung. Das Metallgitter ist pulverbeschichtet und nagefest. Eine große Tür oben erleichtert den Zugang zum Tier, die Seitentür dient als Ausgang in ein Freigehege. Der Käfig ist mit Futternapf, Trinkflasche und Heuraufe ausgestattet. Der Aufbau ist einfach und ohne Werkzeug möglich. Für das Wohlbefinden des Kaninchens empfehlen wir täglich etwas Freilauf außerhalb des Käfigs.', N'https://www.trixie.de/en', 2, 10,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = 'Trixie'),
   (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = 'Kletke'),
   (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = 'PetDistribucija d.o.o.'),
   59.00, 71.98, 0.22, 1, 'system', '2026-12-11', '2026-12-11', 'system');


-- ---------------------------------------------------------------------------
-- ITEM (male živali - Ljubljana, dodatni)
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ITEM] ([TITLE], [SHORT_DESCRIPTION_SL], [LONG_DESCRIPTION_SL], [SHORT_DESCRIPTION_EN], [LONG_DESCRIPTION_EN], [SHORT_DESCRIPTION_DE], [LONG_DESCRIPTION_DE], [WEBSITE_URL], [WARRANTY], [STOCK], [ID_BRAND], [ID_CATEGORY], [ID_SUPPLIER], [ITEM_PRICE_NO_VAT], [ITEM_PRICE_VAT], [VAT], [IS_FAVORITE], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  (N'Vitakraft Menu Vital za zajce 1 kg', N'Uravnotežena mešanica zrnja, zelenjave in zelišč za odrasle zajce.', N'Menu Vital je uravnotežena osnovna hrana za odrasle zajce. Mešanica vsebuje zrnje, peletirano travo, zelenjavo in zelišča, ki zagotavljajo raznolik okus. Dodani so vitamini A, D3 in E ter minerali za vitalnost in odpornost. Vlaknine iz trave pomagajo pri prebavi in obrabi zob. Hrana ne vsebuje umetnih barvil. Odraslemu zajcu dnevno ponudite približno dve žlici hrane. Seno in sveža voda morata biti vedno na voljo.', N'Balanced mix of grains, vegetables and herbs for adult rabbits.', N'Menu Vital is a balanced staple food for adult rabbits. The mix contains grains, pelleted grass, vegetables and herbs for a varied taste. Vitamins A, D3 and E and minerals are added for vitality and resistance. Fibre from grass helps digestion and tooth wear. The food contains no artificial colours. Offer an adult rabbit about two tablespoons of food a day. Hay and fresh water must always be available.', N'Ausgewogene Mischung aus Körnern, Gemüse und Kräutern für erwachsene Kaninchen.', N'Menu Vital ist ein ausgewogenes Hauptfutter für erwachsene Kaninchen. Die Mischung enthält Körner, pelletiertes Gras, Gemüse und Kräuter für einen abwechslungsreichen Geschmack. Vitamine A, D3 und E sowie Mineralstoffe sorgen für Vitalität und Abwehrkraft. Die Rohfaser aus Gras unterstützt die Verdauung und den Zahnabrieb. Das Futter enthält keine künstlichen Farbstoffe. Bieten Sie einem erwachsenen Kaninchen täglich etwa zwei Esslöffel Futter an. Heu und frisches Wasser müssen immer zur Verfügung stehen.', N'https://www.vitakraft.com/si/sl/', 0, 60,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Vitakraft'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Suha hrana'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   4.50, 5.49, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Versele-Laga Cavia Complete 1,75 kg', N'Peleti z vitaminom C za morske prašičke.', N'Cavia Complete so popolni peleti za morske prašičke, kjer je vsak kos enake sestave. Tako žival ne more izbirati le najokusnejših delov, kar preprečuje enostransko prehrano. Morski prašički sami ne tvorijo vitamina C, zato je ta v peletih dodan v stabilni obliki. Hrana vsebuje veliko vlaknin iz trave in sena ter ne vsebuje dodanega sladkorja. Peleti so primerni za morske prašičke vseh starosti. Priporočen dnevni obrok je 30 do 40 g na žival. Pakiranje vsebuje 1,75 kg hrane in se zapira z zadrgo.', N'Pellets with vitamin C for guinea pigs.', N'Cavia Complete are complete pellets for guinea pigs in which every piece has the same composition. This way the animal cannot pick out only the tastiest parts, which prevents a one-sided diet. Guinea pigs cannot produce vitamin C themselves, so it is added to the pellets in a stable form. The food contains plenty of fibre from grass and hay and no added sugar. The pellets are suitable for guinea pigs of all ages. The recommended daily ration is 30 to 40 g per animal. The pack contains 1.75 kg of food and closes with a zip.', N'Pellets mit Vitamin C für Meerschweinchen.', N'Cavia Complete sind Alleinfutter-Pellets für Meerschweinchen, bei denen jedes Stück die gleiche Zusammensetzung hat. So kann das Tier nicht nur die leckersten Teile auswählen, was einer einseitigen Ernährung vorbeugt. Meerschweinchen können Vitamin C nicht selbst bilden, daher ist es den Pellets in stabiler Form zugesetzt. Das Futter enthält viel Rohfaser aus Gras und Heu und keinen zugesetzten Zucker. Die Pellets eignen sich für Meerschweinchen jeden Alters. Die empfohlene Tagesration beträgt 30 bis 40 g pro Tier. Die Packung enthält 1,75 kg Futter und lässt sich mit einem Zipper verschließen.', N'https://www.versele.com/en/vl', 0, 35,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Versele-Laga'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Suha hrana'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   9.20, 11.22, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Versele-Laga Crispy Muesli za hrčke 1 kg', N'Hrustljav muesli s semeni in žitaricami za hrčke.', N'Crispy Muesli je hrustljava mešanica za hrčke vseh vrst, tudi za pritlikave hrčke. Vsebuje semena, žitarice, kosmiče in koščke zelenjave. Dodane so beljakovine, ki so pomembne za aktivne nočne živali. Raznolika sestava spodbuja naravno nabiranje in skrivanje hrane. Hrana je obogatena z vitamini in minerali. Hrčku dnevno ponudite približno eno žlico mešanice, najbolje zvečer. Ostanke hrane iz kletke redno odstranjujte, da ne postanejo plesnivi.', N'Crunchy muesli with seeds and grains for hamsters.', N'Crispy Muesli is a crunchy mix for hamsters of all kinds, including dwarf hamsters. It contains seeds, grains, flakes and pieces of vegetables. Proteins are added, which are important for active nocturnal animals. The varied composition encourages natural gathering and hoarding of food. The food is enriched with vitamins and minerals. Offer your hamster about one tablespoon of the mix a day, preferably in the evening. Regularly remove leftover food from the cage so that it does not go mouldy.', N'Knuspriges Müsli mit Saaten und Getreide für Hamster.', N'Crispy Muesli ist eine knusprige Mischung für Hamster aller Art, auch für Zwerghamster. Sie enthält Saaten, Getreide, Flocken und Gemüsestückchen. Zugesetzt sind Proteine, die für aktive nachtaktive Tiere wichtig sind. Die abwechslungsreiche Zusammensetzung fördert das natürliche Sammeln und Verstecken von Futter. Das Futter ist mit Vitaminen und Mineralstoffen angereichert. Bieten Sie Ihrem Hamster täglich etwa einen Esslöffel der Mischung an, am besten am Abend. Entfernen Sie Futterreste regelmäßig aus dem Käfig, damit sie nicht schimmeln.', N'https://www.versele.com/en/vl', 0, 45,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Versele-Laga'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Suha hrana'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   3.90, 4.76, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'JR Farm seno z ognjičem 500 g', N'Gorsko seno s cvetovi ognjiča.', N'Gorsko seno JR Farm je nabrano na višje ležečih travnikih, kjer rastejo številna zelišča. Obogateno je s cvetovi ognjiča, ki so znani po blagodejnem učinku na prebavila. Cvetovi dodajo senu barvo in vonj, zato ga živali rade jedo. Primerno je za zajce, morske prašičke, činčile in degue. Seno je naravno posušeno in skrbno očiščeno prahu. Ponudite ga kot glavni vir vlaknin ali kot popestritev običajnega sena. Pakiranje vsebuje 500 g.', N'Mountain hay with marigold flowers.', N'JR Farm mountain hay is gathered on higher-lying meadows where many herbs grow. It is enriched with marigold flowers, known for their soothing effect on the digestive tract. The flowers add colour and scent to the hay, so animals love to eat it. It is suitable for rabbits, guinea pigs, chinchillas and degus. The hay is naturally dried and carefully cleaned of dust. Offer it as the main source of fibre or as a change from regular hay. The pack contains 500 g.', N'Bergheu mit Ringelblumenblüten.', N'JR Farm Bergheu wird auf höher gelegenen Wiesen gesammelt, auf denen zahlreiche Kräuter wachsen. Es ist mit Ringelblumenblüten angereichert, die für ihre wohltuende Wirkung auf den Verdauungstrakt bekannt sind. Die Blüten verleihen dem Heu Farbe und Duft, deshalb fressen es die Tiere gerne. Es eignet sich für Kaninchen, Meerschweinchen, Chinchillas und Degus. Das Heu ist natürlich getrocknet und sorgfältig entstaubt. Bieten Sie es als Hauptquelle für Rohfaser oder als Abwechslung zum gewöhnlichen Heu an. Die Packung enthält 500 g.', N'https://www.jr-farm.de/en/', 0, 70,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'JR Farm'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Seno'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   3.80, 4.64, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Vitakraft Drops z jogurtom 75 g', N'Priljubljeni jogurtovi bonbončki za glodavce.', N'Drops z jogurtom so priljubljeni bonbončki za hrčke, zajce, morske prašičke in druge glodavce. Narejeni so iz jogurta in žitaric ter imajo kremast okus. Primerni so za nagrajevanje in za navajanje živali na roko. Ker gre za sladek priboljšek, jih ponudite le občasno. Manjšim glodavcem dajte največ dva do tri bonbončke na dan, večjim do pet. Vrečko po odprtju dobro zaprite in hranite na suhem. Pakiranje vsebuje 75 g.', N'Popular yoghurt drops for rodents.', N'Yoghurt drops are popular treats for hamsters, rabbits, guinea pigs and other rodents. They are made from yoghurt and grains and have a creamy taste. They are suitable as a reward and for getting animals used to your hand. As they are a sweet treat, offer them only occasionally. Give smaller rodents no more than two to three drops a day and larger ones up to five. Close the bag well after opening and store it in a dry place. The pack contains 75 g.', N'Beliebte Joghurt-Drops für Nager.', N'Joghurt-Drops sind beliebte Leckerbissen für Hamster, Kaninchen, Meerschweinchen und andere Nager. Sie werden aus Joghurt und Getreide hergestellt und haben einen cremigen Geschmack. Sie eignen sich zur Belohnung und zum Zahmmachen der Tiere. Da es sich um einen süßen Snack handelt, sollten Sie sie nur gelegentlich anbieten. Kleineren Nagern höchstens zwei bis drei Drops am Tag geben, größeren bis zu fünf. Den Beutel nach dem Öffnen gut verschließen und trocken lagern. Die Packung enthält 75 g.', N'https://www.vitakraft.com/si/sl/', 0, 120,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Vitakraft'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Priboljški'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   1.60, 1.95, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'JR Farm korenčkov čips 125 g', N'Posušeni koščki korenja brez dodanega sladkorja.', N'Korenčkov čips JR Farm je narejen iz kakovostnega korenja, ki je narezano in nežno posušeno. Ne vsebuje dodanega sladkorja, konzervansov ali umetnih arom. Hrustljavi koščki so naravna nagrada, ki ohrani okus svežega korenja. Primeren je za zajce, morske prašičke, činčile, hrčke in degue. Čips lahko ponudite v roki ali ga skrijete v seno, da žival spodbudite k iskanju. Zaradi naravnega sladkorja iz korenja ga dajajte zmerno. Pakiranje vsebuje 125 g in ima zapiralo.', N'Dried carrot pieces with no added sugar.', N'JR Farm carrot chips are made from high-quality carrots that are sliced and gently dried. They contain no added sugar, preservatives or artificial flavours. The crunchy pieces are a natural reward that keeps the taste of fresh carrots. They are suitable for rabbits, guinea pigs, chinchillas, hamsters and degus. You can offer the chips by hand or hide them in hay to encourage your animal to search. Because of the natural sugar in carrots, feed them in moderation. The pack contains 125 g and is reclosable.', N'Getrocknete Karottenstücke ohne Zuckerzusatz.', N'JR Farm Karotten-Chips werden aus hochwertigen Karotten hergestellt, die geschnitten und schonend getrocknet werden. Sie enthalten keinen zugesetzten Zucker, keine Konservierungsstoffe und keine künstlichen Aromen. Die knusprigen Stücke sind eine natürliche Belohnung, die den Geschmack frischer Karotten bewahrt. Sie eignen sich für Kaninchen, Meerschweinchen, Chinchillas, Hamster und Degus. Die Chips können aus der Hand gefüttert oder im Heu versteckt werden, um das Tier zur Suche anzuregen. Wegen des natürlichen Zuckers in Karotten sollten sie maßvoll gefüttert werden. Die Packung enthält 125 g und ist wiederverschließbar.', N'https://www.jr-farm.de/en/', 0, 55,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'JR Farm'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Priboljški'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   2.90, 3.54, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie vrbove palčke za glodanje, 3 kos', N'Naravne palčke za zdrave zobe.', N'Vrbove palčke Trixie so iz naravnega, neobdelanega vrbovega lesa. Glodanje palčk pomaga pri naravni obrabi zob, ki glodavcem stalno rastejo. Les je varen za živali in ne vsebuje lakov ali barv. Palčke zaposlijo žival in zmanjšajo dolgčas v kletki. Primerne so za zajce, morske prašičke, hrčke, podgane in činčile. Obrabljene ali umazane palčke občasno zamenjajte. Pakiranje vsebuje tri palčke.', N'Natural sticks for healthy teeth.', N'Trixie willow sticks are made from natural, untreated willow wood. Gnawing the sticks helps the natural wear of teeth, which grow constantly in rodents. The wood is safe for animals and contains no varnish or paint. The sticks keep the animal busy and reduce boredom in the cage. They are suitable for rabbits, guinea pigs, hamsters, rats and chinchillas. Replace worn or dirty sticks from time to time. The pack contains three sticks.', N'Natürliche Stäbchen für gesunde Zähne.', N'Trixie Weidenstäbchen bestehen aus natürlichem, unbehandeltem Weidenholz. Das Benagen der Stäbchen unterstützt den natürlichen Abrieb der Zähne, die bei Nagern ständig nachwachsen. Das Holz ist für Tiere unbedenklich und enthält weder Lack noch Farbe. Die Stäbchen beschäftigen das Tier und verringern Langeweile im Käfig. Sie eignen sich für Kaninchen, Meerschweinchen, Hamster, Ratten und Chinchillas. Abgenutzte oder verschmutzte Stäbchen gelegentlich austauschen. Die Packung enthält drei Stäbchen.', N'https://www.trixie.de/en', 0, 90,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Priboljški'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   2.40, 2.93, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie kletka za hrčke 50 cm', N'Kompaktna kletka z dvema nadstropjema in kolesom.', N'Kompaktna kletka Trixie dolžine 50 cm je zasnovana posebej za hrčke. Dve nadstropji povezuje lestev, kar poveča uporabno površino kletke. Priloženo tekalno kolo omogoča hrčku dovolj gibanja tudi ponoči. Kletka vsebuje tudi hišico, skledico in napajalnik. Ozek razmik med rešetkami preprečuje pobeg manjših živali. Plastično dno se enostavno sname, kar olajša čiščenje. Za večje vrste hrčkov priporočamo večjo kletko.', N'Compact two-level cage with an exercise wheel.', N'The compact 50 cm Trixie cage is designed specifically for hamsters. A ladder connects the two levels, increasing the usable area of the cage. The included running wheel gives the hamster enough exercise, even at night. The cage also includes a little house, a bowl and a water bottle. The narrow bar spacing prevents smaller animals from escaping. The plastic base is easy to remove, which makes cleaning easier. For larger hamster species we recommend a bigger cage.', N'Kompakter Käfig mit zwei Etagen und Laufrad.', N'Der kompakte Trixie Käfig mit 50 cm Länge ist speziell für Hamster konzipiert. Eine Leiter verbindet die zwei Etagen und vergrößert so die nutzbare Fläche des Käfigs. Das beiliegende Laufrad bietet dem Hamster auch nachts genügend Bewegung. Zum Käfig gehören außerdem ein Häuschen, ein Napf und eine Trinkflasche. Der enge Gitterabstand verhindert das Entkommen kleinerer Tiere. Die Kunststoffwanne lässt sich leicht abnehmen, was die Reinigung erleichtert. Für größere Hamsterarten empfehlen wir einen größeren Käfig.', N'https://www.trixie.de/en', 2, 15,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Kletke'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   29.00, 35.38, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie lesena hišica za hrčke', N'Hišica iz neobdelanega lesa za počitek in skrivanje.', N'Lesena hišica Trixie hrčku nudi varno zatočišče za počitek in spanje. Narejena je iz neobdelanega lesa, ki je varen tudi, če ga žival gloda. Hišica ima vhod in okence, ki zagotavljata dobro zračenje. Streha se lahko odstrani, kar olajša čiščenje in preverjanje zalog, ki jih hrček skriva. Primerna je tudi za miši in pritlikave hrčke. Hišico postavite na stran kletke, kjer ni prepiha. Po potrebi jo očistite le s suho krpo, brez čistil.', N'House made of untreated wood for resting and hiding.', N'The Trixie wooden house gives your hamster a safe retreat for resting and sleeping. It is made of untreated wood that is safe even if the animal gnaws on it. The house has an entrance and a window that provide good ventilation. The roof can be removed, which makes cleaning and checking the hamster''s hidden supplies easier. It is also suitable for mice and dwarf hamsters. Place the house on a side of the cage without draughts. If necessary, clean it only with a dry cloth, without detergents.', N'Häuschen aus unbehandeltem Holz zum Ausruhen und Verstecken.', N'Das Trixie Holzhäuschen bietet dem Hamster einen sicheren Rückzugsort zum Ausruhen und Schlafen. Es besteht aus unbehandeltem Holz, das auch dann unbedenklich ist, wenn das Tier daran nagt. Das Häuschen hat einen Eingang und ein Fenster, die für gute Belüftung sorgen. Das Dach ist abnehmbar, was die Reinigung und die Kontrolle der vom Hamster versteckten Vorräte erleichtert. Es eignet sich auch für Mäuse und Zwerghamster. Stellen Sie das Häuschen an eine zugfreie Seite des Käfigs. Bei Bedarf nur mit einem trockenen Tuch und ohne Reinigungsmittel säubern.', N'https://www.trixie.de/en', 1, 25,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Kletke'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   8.50, 10.37, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Vitakraft kletka za morske prašičke 120 cm', N'Velika kletka z ograjo in dvema vhodoma.', N'Velika kletka Vitakraft dolžine 120 cm nudi dovolj prostora za dva morska prašička. Kletko lahko razširite s priloženo ograjo in tako ustvarite dodatno tekalno površino. Dva vhoda omogočata enostaven dostop do živali in hranjenje. Globoko dno preprečuje raztresanje stelje izven kletke. Kletka je sestavljena iz trpežne plastike in kovinske rešetke, odporne na glodanje. Priložene so skledica, jasli za seno in napajalnik. Sestavljanje je preprosto in ne zahteva orodja. Izdelek je trenutno razprodan, a ga bomo kmalu ponovno naročili.', N'Large cage with a fence and two entrances.', N'The large 120 cm Vitakraft cage offers enough room for two guinea pigs. You can extend the cage with the included fence to create an additional run area. Two entrances allow easy access to the animals and for feeding. The deep base prevents bedding from spilling outside the cage. The cage is made of durable plastic and a gnaw-resistant metal grille. A bowl, a hay rack and a water bottle are included. Assembly is simple and requires no tools. The product is currently sold out, but we will reorder it soon.', N'Großer Käfig mit Gehege und zwei Eingängen.', N'Der große Vitakraft Käfig mit 120 cm Länge bietet genügend Platz für zwei Meerschweinchen. Mit dem beiliegenden Gitter lässt sich der Käfig erweitern und eine zusätzliche Auslauffläche schaffen. Zwei Eingänge ermöglichen einen einfachen Zugang zu den Tieren und zum Füttern. Die tiefe Wanne verhindert, dass Einstreu aus dem Käfig fällt. Der Käfig besteht aus robustem Kunststoff und einem nagefesten Metallgitter. Napf, Heuraufe und Trinkflasche sind enthalten. Der Aufbau ist einfach und ohne Werkzeug möglich. Der Artikel ist derzeit ausverkauft, wird aber bald nachbestellt.', N'https://www.vitakraft.com/si/sl/', 2, 0,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Vitakraft'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Kletke'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   79.00, 96.38, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system');

-- ---------------------------------------------------------------------------
-- ITEM (psi in mačke - Maribor)
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ITEM] ([TITLE], [SHORT_DESCRIPTION_SL], [LONG_DESCRIPTION_SL], [SHORT_DESCRIPTION_EN], [LONG_DESCRIPTION_EN], [SHORT_DESCRIPTION_DE], [LONG_DESCRIPTION_DE], [WEBSITE_URL], [WARRANTY], [STOCK], [ID_BRAND], [ID_CATEGORY], [ID_SUPPLIER], [ITEM_PRICE_NO_VAT], [ITEM_PRICE_VAT], [VAT], [IS_FAVORITE], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  (N'Versele-Laga Opti Life za odrasle pse 2,5 kg', N'Popolna suha hrana s piščancem za odrasle pse srednjih pasem.', N'Opti Life Adult Medium je popolna suha hrana za odrasle pse srednje velikih pasem. Glavna sestavina je piščanec, ki zagotavlja kakovostne in lahko prebavljive beljakovine. Hrana ne vsebuje pšenice, zato je primerna tudi za pse z občutljivo prebavo. Dodane omega-3 in omega-6 maščobne kisline skrbijo za zdravo kožo in sijočo dlako. Glukozamin in hondroitin podpirata gibljivost sklepov. Oblika briketov pomaga zmanjševati zobne obloge. Dnevni obrok je odvisen od teže in aktivnosti psa, podrobna tabela je navedena na embalaži. Pes mora imeti ves čas na voljo svežo vodo.', N'Complete dry food with chicken for adult medium-breed dogs.', N'Opti Life Adult Medium is a complete dry food for adult dogs of medium-sized breeds. The main ingredient is chicken, which provides high-quality and easily digestible protein. The food is wheat-free, so it is also suitable for dogs with sensitive digestion. Added omega-3 and omega-6 fatty acids keep the skin healthy and the coat shiny. Glucosamine and chondroitin support joint mobility. The kibble shape helps reduce dental plaque. The daily ration depends on the weight and activity of the dog; a detailed table is printed on the packaging. The dog must always have fresh water available.', N'Alleinfutter mit Huhn für ausgewachsene Hunde mittelgroßer Rassen.', N'Opti Life Adult Medium ist ein Trocken-Alleinfutter für ausgewachsene Hunde mittelgroßer Rassen. Die Hauptzutat ist Huhn, das hochwertiges und leicht verdauliches Eiweiß liefert. Das Futter ist weizenfrei und daher auch für Hunde mit empfindlicher Verdauung geeignet. Zugesetzte Omega-3- und Omega-6-Fettsäuren sorgen für gesunde Haut und glänzendes Fell. Glucosamin und Chondroitin unterstützen die Beweglichkeit der Gelenke. Die Form der Kroketten hilft, Zahnbelag zu reduzieren. Die Tagesration hängt von Gewicht und Aktivität des Hundes ab, eine ausführliche Tabelle befindet sich auf der Verpackung. Der Hund muss jederzeit Zugang zu frischem Wasser haben.', N'https://www.versele.com/en/vl', 0, 30,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Versele-Laga'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Suha hrana'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   15.00, 18.30, 0.22, 1, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Versele-Laga Opti Life za odrasle mačke 1 kg', N'Suha hrana z lososom za odrasle mačke.', N'Opti Life za odrasle mačke je popolna suha hrana z lososom kot glavno sestavino. Losos je bogat vir beljakovin in omega-3 maščobnih kislin za zdravo kožo in dlako. Sestava pomaga ohranjati zdrave sečne poti. Dodana vlaknina pomaga pri izločanju dlačnih kep. Hrana ne vsebuje umetnih barvil in arom. Za odraslo mačko s 4 kg priporočamo približno 50 do 60 g hrane dnevno. Obrok razdelite na več manjših delov čez dan.', N'Dry food with salmon for adult cats.', N'Opti Life for adult cats is a complete dry food with salmon as the main ingredient. Salmon is a rich source of protein and omega-3 fatty acids for healthy skin and coat. The recipe helps maintain a healthy urinary tract. Added fibre helps with the elimination of hairballs. The food contains no artificial colours or flavours. For an adult cat weighing 4 kg we recommend about 50 to 60 g of food a day. Divide the ration into several smaller portions throughout the day.', N'Trockenfutter mit Lachs für ausgewachsene Katzen.', N'Opti Life für ausgewachsene Katzen ist ein Trocken-Alleinfutter mit Lachs als Hauptzutat. Lachs ist eine reichhaltige Quelle für Eiweiß und Omega-3-Fettsäuren für gesunde Haut und schönes Fell. Die Rezeptur hilft, gesunde Harnwege zu erhalten. Zugesetzte Rohfaser unterstützt das Ausscheiden von Haarballen. Das Futter enthält keine künstlichen Farb- und Aromastoffe. Für eine erwachsene Katze mit 4 kg empfehlen wir etwa 50 bis 60 g Futter pro Tag. Die Ration auf mehrere kleinere Portionen über den Tag verteilen.', N'https://www.versele.com/en/vl', 0, 40,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Versele-Laga'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Suha hrana'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   7.50, 9.15, 0.22, 0,  'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Vitakraft Beef Stick za pse, 12 kos', N'Mesne palčke z govedino za nagrajevanje.', N'Beef Stick so mesne palčke z visokim deležem govedine. So mehke in sočne, zato so primerne za pse vseh velikosti in starosti. Posamezno pakirane palčke ostanejo sveže dlje časa. Odlične so za nagrajevanje med šolanjem ali na sprehodu. Palčko lahko po potrebi razlomite na manjše koščke. Psom priporočamo največ eno do dve palčki na dan, odvisno od velikosti. Pakiranje vsebuje 12 palčk.', N'Meat sticks with beef for rewarding.', N'Beef Sticks are meat sticks with a high proportion of beef. They are soft and juicy, so they are suitable for dogs of all sizes and ages. Individually wrapped sticks stay fresh for longer. They are excellent for rewarding during training or on a walk. If necessary, the stick can be broken into smaller pieces. We recommend no more than one to two sticks a day, depending on the size of the dog. The pack contains 12 sticks.', N'Fleischsticks mit Rind zur Belohnung.', N'Beef Sticks sind Fleischsticks mit einem hohen Anteil an Rindfleisch. Sie sind weich und saftig und eignen sich daher für Hunde jeder Größe und jeden Alters. Die einzeln verpackten Sticks bleiben länger frisch. Sie sind ideal zur Belohnung beim Training oder auf dem Spaziergang. Bei Bedarf kann der Stick in kleinere Stücke gebrochen werden. Wir empfehlen je nach Größe des Hundes höchstens ein bis zwei Sticks pro Tag. Die Packung enthält 12 Sticks.', N'https://www.vitakraft.com/si/sl/', 0, 100,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Vitakraft'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Priboljški'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   4.00, 4.88, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Vitakraft Cat Stick s piščancem, 6 kos', N'Mehke mesne palčke za mačke.', N'Cat Stick so mehke mesne palčke za mačke z okusom piščanca. Vsebujejo veliko mesa in so brez dodanega sladkorja. Mačke jih obožujejo, zato so primerne za nagrajevanje ali kot sredstvo za lažje dajanje tablet. Vsaka palčka je posebej zapakirana, kar ohranja svežino. Odrasli mački ponudite največ tri palčke na dan. Palčke niso nadomestilo za glavni obrok. Pakiranje vsebuje šest palčk.', N'Soft meat sticks for cats.', N'Cat Sticks are soft meat sticks for cats with a chicken flavour. They contain a lot of meat and no added sugar. Cats love them, so they are suitable as a reward or to make giving tablets easier. Each stick is wrapped individually, which keeps it fresh. Offer an adult cat no more than three sticks a day. The sticks are not a substitute for the main meal. The pack contains six sticks.', N'Weiche Fleischsticks für Katzen.', N'Cat Sticks sind weiche Fleischsticks für Katzen mit Hühnchengeschmack. Sie enthalten viel Fleisch und keinen zugesetzten Zucker. Katzen lieben sie, daher eignen sie sich zur Belohnung oder um die Tabletteneingabe zu erleichtern. Jeder Stick ist einzeln verpackt, was die Frische bewahrt. Einer erwachsenen Katze höchstens drei Sticks pro Tag anbieten. Die Sticks ersetzen keine Hauptmahlzeit. Die Packung enthält sechs Sticks.', N'https://www.vitakraft.com/si/sl/', 0, 90,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Vitakraft'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Priboljški'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   2.50, 3.05, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie povodec za pse 2 m', N'Najlonski povodec z ročajem in kovinsko zaponko.', N'Povodec Trixie je izdelan iz trpežnega najlonskega traku dolžine 2 m. Mehko oblazinjen ročaj omogoča udoben oprijem tudi na daljših sprehodih. Vrtljiva kovinska zaponka preprečuje zapletanje povodca. Primeren je za pse malih in srednjih pasem. Povodec je lahek, hitro se suši in je enostaven za čiščenje. Umazanijo odstranite z mlačno vodo in blagim milom. Na voljo v več barvah, ki se dobro ujemajo z ovratnicami Trixie.', N'Nylon lead with a handle and a metal snap hook.', N'The Trixie lead is made of durable 2 m nylon webbing. The softly padded handle provides a comfortable grip even on longer walks. A swivelling metal snap hook prevents the lead from tangling. It is suitable for dogs of small and medium breeds. The lead is light, dries quickly and is easy to clean. Remove dirt with lukewarm water and mild soap. Available in several colours that match Trixie collars well.', N'Nylonleine mit Griff und Metallkarabiner.', N'Die Trixie Leine besteht aus strapazierfähigem Nylonband mit 2 m Länge. Der weich gepolsterte Griff sorgt auch bei längeren Spaziergängen für angenehmen Halt. Ein drehbarer Metallkarabiner verhindert das Verdrehen der Leine. Sie eignet sich für Hunde kleiner und mittelgroßer Rassen. Die Leine ist leicht, trocknet schnell und lässt sich einfach reinigen. Schmutz mit lauwarmem Wasser und milder Seife entfernen. Erhältlich in mehreren Farben, die gut zu Trixie Halsbändern passen.', N'https://www.trixie.de/en', 1, 25,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Oprema'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   9.00, 10.98, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie praskalnik za mačke 60 cm', N'Praskalnik s sisalom in mehko ležalno ploščo.', N'Praskalnik Trixie višine 60 cm je idealen za manjša stanovanja. Steber je ovit s trpežno sisalno vrvjo, ki mački omogoča naravno brušenje krempljev. Na vrhu je mehko oblazinjena ploščad za počitek in opazovanje okolice. Viseča igrača na vrvici spodbuja igro. Stabilno podnožje preprečuje prevračanje. Praskalnik postavite blizu mesta, kjer mačka rada spi ali praska pohištvo. Sestavljanje je preprosto, vsi vijaki so priloženi.', N'Scratching post with sisal and a soft lying platform.', N'The 60 cm Trixie scratching post is ideal for smaller flats. The post is wrapped in durable sisal rope that lets the cat sharpen its claws naturally. On top there is a softly padded platform for resting and watching the surroundings. A toy hanging on a string encourages play. The stable base prevents tipping over. Place the scratching post near the spot where the cat likes to sleep or scratch furniture. Assembly is simple, all screws are included.', N'Kratzbaum mit Sisal und weicher Liegefläche.', N'Der Trixie Kratzbaum mit 60 cm Höhe ist ideal für kleinere Wohnungen. Der Stamm ist mit strapazierfähigem Sisalseil umwickelt, an dem die Katze ihre Krallen auf natürliche Weise schärfen kann. Oben befindet sich eine weich gepolsterte Plattform zum Ausruhen und Beobachten der Umgebung. Ein an einer Schnur hängendes Spielzeug lädt zum Spielen ein. Die stabile Bodenplatte verhindert ein Umkippen. Stellen Sie den Kratzbaum in die Nähe des Ortes, an dem die Katze gerne schläft oder an Möbeln kratzt. Der Aufbau ist einfach, alle Schrauben sind enthalten.', N'https://www.trixie.de/en', 2, 12,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Oprema'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   25.00, 30.50, 0.22, 1, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie gumijasta žoga za pse 6 cm', N'Trpežna žoga iz naravne gume za igro in metanje.', N'Žoga Trixie je narejena iz trpežne naravne gume. S premerom 6 cm je primerna za pse malih in srednjih pasem. Neenakomerno odbijanje naredi igro bolj zanimivo in psa spodbudi k teku. Guma je mehka do zob in dlesni. Žoga plava na vodi, zato je primerna tudi za igro ob jezeru ali morju. Igračo občasno preglejte in jo zamenjajte, če je poškodovana. Igre z žogo naj potekajo pod nadzorom.', N'Durable natural rubber ball for play and fetch.', N'The Trixie ball is made of durable natural rubber. With a diameter of 6 cm it is suitable for dogs of small and medium breeds. The irregular bounce makes play more interesting and encourages the dog to run. The rubber is gentle on teeth and gums. The ball floats on water, so it is also suitable for play by a lake or the sea. Check the toy from time to time and replace it if it is damaged. Ball games should take place under supervision.', N'Robuster Ball aus Naturgummi zum Spielen und Werfen.', N'Der Trixie Ball besteht aus strapazierfähigem Naturgummi. Mit einem Durchmesser von 6 cm eignet er sich für Hunde kleiner und mittelgroßer Rassen. Das unregelmäßige Springen macht das Spiel spannender und regt den Hund zum Laufen an. Das Gummi ist schonend zu Zähnen und Zahnfleisch. Der Ball schwimmt auf dem Wasser und eignet sich daher auch zum Spielen am See oder am Meer. Das Spielzeug gelegentlich überprüfen und bei Beschädigung ersetzen. Ballspiele sollten unter Aufsicht stattfinden.', N'https://www.trixie.de/en', 1, 60,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Oprema'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   3.00, 3.66, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie skledica iz nerjavnega jekla 0,75 l', N'Skledica za hrano ali vodo z gumijastim dnom proti drsenju.', N'Skledica Trixie je izdelana iz kakovostnega nerjavnega jekla, ki je higienično in dolgo zdrži. Prostornina 0,75 l zadostuje za hrano ali vodo za psa srednje velikosti ali za mačko. Gumijast obroč na dnu preprečuje drsenje po tleh. Jeklo ne zadržuje vonjav in ga je enostavno očistiti. Skledico lahko pomivate v pomivalnem stroju, prej odstranite gumijast obroč. Vodo v skledici menjajte vsak dan. Na voljo je tudi v drugih velikostih.', N'Food or water bowl with a non-slip rubber base.', N'The Trixie bowl is made of high-quality stainless steel that is hygienic and lasts a long time. A capacity of 0.75 l is enough for food or water for a medium-sized dog or a cat. A rubber ring on the bottom prevents the bowl from sliding on the floor. The steel does not retain odours and is easy to clean. The bowl is dishwasher-safe; remove the rubber ring first. Change the water in the bowl every day. Also available in other sizes.', N'Napf für Futter oder Wasser mit rutschfestem Gummiboden.', N'Der Trixie Napf besteht aus hochwertigem Edelstahl, der hygienisch und langlebig ist. Das Fassungsvermögen von 0,75 l reicht für Futter oder Wasser für einen mittelgroßen Hund oder eine Katze. Ein Gummiring am Boden verhindert das Verrutschen auf dem Boden. Der Stahl nimmt keine Gerüche an und ist leicht zu reinigen. Der Napf ist spülmaschinengeeignet, vorher den Gummiring entfernen. Das Wasser im Napf täglich wechseln. Auch in anderen Größen erhältlich.', N'https://www.trixie.de/en', 2, 45,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Oprema'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   5.50, 6.71, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system');


-- ---------------------------------------------------------------------------
-- ITEM (konji - Novo mesto)
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ITEM] ([TITLE], [SHORT_DESCRIPTION_SL], [LONG_DESCRIPTION_SL], [SHORT_DESCRIPTION_EN], [LONG_DESCRIPTION_EN], [SHORT_DESCRIPTION_DE], [LONG_DESCRIPTION_DE], [WEBSITE_URL], [WARRANTY], [STOCK], [ID_BRAND], [ID_CATEGORY], [ID_SUPPLIER], [ITEM_PRICE_NO_VAT], [ITEM_PRICE_VAT], [VAT], [IS_FAVORITE], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
VALUES
  (N'JR Farm travniško seno za konje 15 kg', N'Kakovostno seno prve košnje za vsakodnevno krmljenje.', N'Travniško seno JR Farm je seno prve košnje z naravnih travnikov. Vsebuje raznolike trave in zelišča, ki konju zagotavljajo potrebne vlaknine. Seno je posušeno na soncu in skrbno stisnjeno v bale. Je brez prahu in plesni, kar je pomembno za zdravje dihal. Primerno je za vsakodnevno krmljenje konjev, ponijev in oslov. Odrasel konj potrebuje približno 1,5 do 2 kg sena na 100 kg telesne teže na dan. Seno hranite na suhem in zračnem mestu, dvignjeno od tal. Bala tehta 15 kg.', N'High-quality first-cut hay for daily feeding.', N'JR Farm meadow hay is first-cut hay from natural meadows. It contains a variety of grasses and herbs that provide the horse with the fibre it needs. The hay is sun-dried and carefully pressed into bales. It is free of dust and mould, which is important for respiratory health. It is suitable for daily feeding of horses, ponies and donkeys. An adult horse needs about 1.5 to 2 kg of hay per 100 kg of body weight a day. Store the hay in a dry, well-ventilated place, raised off the ground. The bale weighs 15 kg.', N'Hochwertiges Heu aus dem ersten Schnitt für die tägliche Fütterung.', N'JR Farm Wiesenheu ist Heu aus dem ersten Schnitt von naturbelassenen Wiesen. Es enthält vielfältige Gräser und Kräuter, die dem Pferd die nötige Rohfaser liefern. Das Heu ist sonnengetrocknet und sorgfältig zu Ballen gepresst. Es ist staub- und schimmelfrei, was für die Gesundheit der Atemwege wichtig ist. Es eignet sich zur täglichen Fütterung von Pferden, Ponys und Eseln. Ein erwachsenes Pferd benötigt etwa 1,5 bis 2 kg Heu pro 100 kg Körpergewicht am Tag. Das Heu trocken, luftig und vom Boden erhöht lagern. Der Ballen wiegt 15 kg.', N'https://www.jr-farm.de/en/', 0, 20,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'JR Farm'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Seno'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   12.00, 14.64, 0.22, 1, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Versele-Laga müsli za konje 15 kg', N'Mešanica žitaric, zelišč in vitaminov za konje v rekreaciji.', N'Müsli Versele-Laga je mešanica žitaric, zelišč in vitaminov za konje v rekreaciji. Vsebuje kosmiče ovsa, ječmena in koruze ter koščke korenja. Dodano laneno olje skrbi za lepo dlako in zdravo kožo. Vitamini in minerali podpirajo kosti, kopita in odpornost. Mešanica ima nizek delež škroba, zato je primerna tudi za mirnejše konje. Priporočamo 0,5 do 1 kg na 100 kg telesne teže na dan, razdeljeno na več obrokov. Müsli naj bo dodatek k senu, ne njegova zamenjava. Vreča vsebuje 15 kg.', N'Mix of grains, herbs and vitamins for leisure horses.', N'Versele-Laga muesli is a mix of grains, herbs and vitamins for leisure horses. It contains oat, barley and maize flakes as well as pieces of carrot. Added linseed oil ensures a beautiful coat and healthy skin. Vitamins and minerals support bones, hooves and resistance. The mix is low in starch, so it is also suitable for calmer horses. We recommend 0.5 to 1 kg per 100 kg of body weight a day, divided into several meals. The muesli should supplement hay, not replace it. The bag contains 15 kg.', N'Mischung aus Getreide, Kräutern und Vitaminen für Freizeitpferde.', N'Versele-Laga Müsli ist eine Mischung aus Getreide, Kräutern und Vitaminen für Freizeitpferde. Es enthält Hafer-, Gersten- und Maisflocken sowie Karottenstückchen. Zugesetztes Leinöl sorgt für schönes Fell und gesunde Haut. Vitamine und Mineralstoffe unterstützen Knochen, Hufe und Abwehrkräfte. Die Mischung hat einen niedrigen Stärkegehalt und eignet sich daher auch für ruhigere Pferde. Wir empfehlen 0,5 bis 1 kg pro 100 kg Körpergewicht am Tag, verteilt auf mehrere Mahlzeiten. Das Müsli sollte das Heu ergänzen, nicht ersetzen. Der Sack enthält 15 kg.', N'https://www.versele.com/en/vl', 0, 15,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Versele-Laga'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Suha hrana'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   22.00, 26.84, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Vitakraft priboljški za konje z jabolkom 1 kg', N'Hrustljavi koščki z jabolkom za nagrajevanje.', N'Priboljški Vitakraft so hrustljavi koščki z okusom jabolka. Narejeni so iz žitaric, sadja in zelišč. Konji jih zaradi sadnega okusa zelo radi jedo. Primerni so za nagrajevanje med treningom, čiščenjem ali nakladanjem v prikolico. Koščki so dovolj veliki, da jih lahko ponudite na dlani. Dnevno konju dajte največ pest priboljškov. Vrečko po odprtju dobro zaprite.', N'Crunchy apple treats for rewarding.', N'Vitakraft treats are crunchy pieces with an apple flavour. They are made from grains, fruit and herbs. Horses love to eat them because of the fruity taste. They are suitable as a reward during training, grooming or loading into a trailer. The pieces are large enough to be offered on the palm of your hand. Give your horse no more than a handful of treats a day. Close the bag well after opening.', N'Knusprige Leckerlis mit Apfel zur Belohnung.', N'Vitakraft Leckerlis sind knusprige Stücke mit Apfelgeschmack. Sie werden aus Getreide, Obst und Kräutern hergestellt. Pferde fressen sie wegen des fruchtigen Geschmacks sehr gerne. Sie eignen sich zur Belohnung beim Training, beim Putzen oder beim Verladen in den Anhänger. Die Stücke sind groß genug, um sie auf der flachen Hand anzubieten. Geben Sie dem Pferd täglich höchstens eine Handvoll Leckerlis. Den Beutel nach dem Öffnen gut verschließen.', N'https://www.vitakraft.com/si/sl/', 0, 50,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Vitakraft'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Priboljški'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'ZooVeleprodaja d.o.o.'),
   4.50, 5.49, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'JR Farm korenčkovi koščki za konje 1 kg', N'Posušeno korenje brez dodatkov.', N'Korenčkovi koščki JR Farm so iz čistega posušenega korenja. Ne vsebujejo dodanega sladkorja, žitaric ali konzervansov. So naravna in zdrava nagrada, ki jo konji obožujejo. Korenje je bogato z beta karotenom, ki podpira vid in odpornost. Koščke lahko ponudite iz roke ali jih primešate obroku. Za razliko od svežega korenja se ne pokvarijo hitro, zato so primerni za v hlev ali na pot. Pakiranje vsebuje 1 kg.', N'Dried carrots with no additives.', N'JR Farm carrot pieces are made from pure dried carrots. They contain no added sugar, grains or preservatives. They are a natural and healthy reward that horses love. Carrots are rich in beta-carotene, which supports eyesight and resistance. The pieces can be offered by hand or mixed into a meal. Unlike fresh carrots, they do not spoil quickly, so they are suitable for the stable or for travelling. The pack contains 1 kg.', N'Getrocknete Karotten ohne Zusätze.', N'JR Farm Karottenstücke bestehen aus reinen getrockneten Karotten. Sie enthalten keinen zugesetzten Zucker, kein Getreide und keine Konservierungsstoffe. Sie sind eine natürliche und gesunde Belohnung, die Pferde lieben. Karotten sind reich an Beta-Carotin, das das Sehvermögen und die Abwehrkräfte unterstützt. Die Stücke können aus der Hand gefüttert oder unter das Futter gemischt werden. Im Gegensatz zu frischen Karotten verderben sie nicht schnell und eignen sich daher für den Stall oder unterwegs. Die Packung enthält 1 kg.', N'https://www.jr-farm.de/en/', 0, 40,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'JR Farm'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Priboljški'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   3.80, 4.64, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie solni kamen za konje 2 kg', N'Naravni kamen za lizanje z minerali.', N'Solni kamen Trixie je naravni kamen za lizanje, bogat z minerali. Konji z znojenjem izgubljajo sol in elektrolite, zato potrebujejo dodaten vir. Kamen pomaga ohranjati ravnovesje mineralov, zlasti v toplih mesecih in pri delu. Ima luknjo za vrvico, s katero ga obesite v boks ali na pašnik. Konj sam uravnava, koliko soli poliže. Ob kamnu mora biti vedno na voljo sveža voda. Teža kamna je 2 kg.', N'Natural mineral lick stone.', N'The Trixie salt stone is a natural lick stone rich in minerals. Horses lose salt and electrolytes through sweating, so they need an additional source. The stone helps maintain the mineral balance, especially in warm months and during work. It has a hole for a cord so you can hang it in the stall or on the pasture. The horse itself regulates how much salt it licks. Fresh water must always be available next to the stone. The stone weighs 2 kg.', N'Natürlicher Leckstein mit Mineralien.', N'Der Trixie Salzleckstein ist ein natürlicher Leckstein, der reich an Mineralien ist. Pferde verlieren beim Schwitzen Salz und Elektrolyte und benötigen daher eine zusätzliche Quelle. Der Stein hilft, das Mineralstoffgleichgewicht zu erhalten, besonders in warmen Monaten und bei Arbeit. Er hat ein Loch für eine Schnur, mit der er in der Box oder auf der Weide aufgehängt werden kann. Das Pferd reguliert selbst, wie viel Salz es leckt. Neben dem Stein muss immer frisches Wasser zur Verfügung stehen. Der Stein wiegt 2 kg.', N'https://www.trixie.de/en', 0, 35,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Priboljški'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   3.50, 4.27, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie krtača za konje', N'Mehka krtača za vsakodnevno nego dlake.', N'Mehka krtača Trixie je namenjena vsakodnevni negi dlake. Gosto nameščene ščetine odstranijo prah in drobno umazanijo. Krtača porazdeli naravno olje po dlaki, ki tako postane sijoča. Primerna je za občutljive dele telesa, kot sta glava in noge. Ergonomski lesen ročaj z ročnim trakom se udobno prilega roki. Po uporabi krtačo očistite z grebenom ali izperite z vodo. Redna nega krepi tudi vez med konjem in jezdecem.', N'Soft brush for daily coat care.', N'The soft Trixie brush is designed for daily coat care. The densely set bristles remove dust and fine dirt. The brush spreads natural oils through the coat, which makes it shiny. It is suitable for sensitive parts of the body such as the head and legs. The ergonomic wooden handle with a hand strap fits comfortably in the hand. After use, clean the brush with a curry comb or rinse it with water. Regular grooming also strengthens the bond between horse and rider.', N'Weiche Bürste für die tägliche Fellpflege.', N'Die weiche Trixie Bürste ist für die tägliche Fellpflege bestimmt. Die dicht gesetzten Borsten entfernen Staub und feinen Schmutz. Die Bürste verteilt das natürliche Fett im Fell, das dadurch glänzend wird. Sie eignet sich für empfindliche Körperstellen wie Kopf und Beine. Der ergonomische Holzgriff mit Handschlaufe liegt angenehm in der Hand. Nach dem Gebrauch die Bürste mit einem Striegel reinigen oder mit Wasser ausspülen. Regelmäßige Pflege stärkt auch die Bindung zwischen Pferd und Reiter.', N'https://www.trixie.de/en', 1, 30,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Oprema'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   6.00, 7.32, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie glavnik za grivo in rep', N'Aluminijast glavnik za razčesavanje grive.', N'Glavnik Trixie je iz lahkega in trpežnega aluminija. Namenjen je razčesavanju grive in repa. Zobje so zaobljeni, da ne poškodujejo kože in dlake. Glavnik je primeren tudi za pletenje grive pred tekmovanji. Ne rjavi in ga je enostavno očistiti. Grivo začnite česati pri konicah in počasi napredujte proti korenu, da preprečite trganje dlake. Zaradi majhne velikosti ga zlahka spravite v torbo za nego.', N'Aluminium comb for detangling the mane.', N'The Trixie comb is made of light and durable aluminium. It is designed for combing the mane and tail. The teeth are rounded so they do not damage the skin or hair. The comb is also suitable for braiding the mane before competitions. It does not rust and is easy to clean. Start combing the mane at the tips and slowly work towards the roots to prevent pulling out hair. Thanks to its small size, it fits easily into a grooming bag.', N'Aluminiumkamm zum Entwirren der Mähne.', N'Der Trixie Kamm besteht aus leichtem und robustem Aluminium. Er ist zum Kämmen von Mähne und Schweif bestimmt. Die Zähne sind abgerundet, damit sie Haut und Haare nicht verletzen. Der Kamm eignet sich auch zum Einflechten der Mähne vor Turnieren. Er rostet nicht und ist leicht zu reinigen. Beginnen Sie das Kämmen an den Haarspitzen und arbeiten Sie sich langsam zum Ansatz vor, um das Ausreißen von Haaren zu vermeiden. Dank seiner geringen Größe passt er leicht in die Putztasche.', N'https://www.trixie.de/en', 2, 30,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Oprema'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   4.00, 4.88, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system'),
  (N'Trixie vodilna vrv za konje 2,5 m', N'Trpežna vrv s karabinom za vodenje konja.', N'Vodilna vrv Trixie je izdelana iz trpežnega pletenega polipropilena. Dolžina 2,5 m omogoča varno vodenje konja in privezovanje. Na enem koncu je trden vrtljiv karabin, ki se zapne na oglavnik. Vrv je mehka na otip in ne reže v dlani. Odporna je na vlago in obrabo, zato je primerna za vsakodnevno uporabo. Pri privezovanju vedno uporabite varnostni vozel, ki ga lahko hitro razvežete. Vrv po potrebi operete v mlačni vodi.', N'Durable lead rope with a snap hook for leading a horse.', N'The Trixie lead rope is made of durable braided polypropylene. The length of 2.5 m allows safe leading and tying of the horse. At one end there is a sturdy swivel snap hook that attaches to the halter. The rope is soft to the touch and does not cut into your palms. It is resistant to moisture and wear, so it is suitable for everyday use. When tying up, always use a safety knot that can be released quickly. Wash the rope in lukewarm water if necessary.', N'Robuster Führstrick mit Karabiner zum Führen des Pferdes.', N'Der Trixie Führstrick besteht aus strapazierfähigem geflochtenem Polypropylen. Die Länge von 2,5 m ermöglicht ein sicheres Führen und Anbinden des Pferdes. An einem Ende befindet sich ein stabiler drehbarer Karabiner, der am Halfter eingehakt wird. Der Strick ist weich in der Hand und schneidet nicht in die Handflächen. Er ist feuchtigkeits- und abriebfest und daher für den täglichen Gebrauch geeignet. Beim Anbinden immer einen Sicherheitsknoten verwenden, der sich schnell lösen lässt. Den Strick bei Bedarf in lauwarmem Wasser waschen.', N'https://www.trixie.de/en', 1, 18,
   (SELECT ID FROM [dbo].[BRAND] WHERE NAME = N'Trixie'), (SELECT ID FROM [dbo].[CATEGORY] WHERE NAME_SI = N'Oprema'), (SELECT ID FROM [dbo].[SUPPLIER] WHERE NAME = N'PetDistribucija d.o.o.'),
   8.00, 9.76, 0.22, 0, 'system', '2026-12-11', '2026-12-11', 'system');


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

-- ---------------------------------------------------------------------------
-- ITEM_SPECIFICATION (tehnične podrobnosti izdelkov; vrstni red = vrstni red prikaza)
-- ---------------------------------------------------------------------------
INSERT INTO [dbo].[ITEM_SPECIFICATION] ([ID_ITEM], [KEY_SL], [KEY_EN], [KEY_DE], [VALUE], [LAST_MODIFIED_BY], [LAST_MODIFIED_DATE], [CREATED_DATE], [CREATED_BY])
SELECT i.ID, v.KEY_SL, v.KEY_EN, v.KEY_DE, v.VAL, 'system', '2026-12-11', '2026-12-11', 'system'
FROM (VALUES
  (1, N'JR Farm seno z regratom 1 kg', N'Neto teža', N'Net weight', N'Nettogewicht', N'1 kg'),
  (2, N'JR Farm seno z regratom 1 kg', N'Energijska vrednost', N'Energy value', N'Energiewert', N'205 kcal/100 g'),
  (3, N'JR Farm seno z regratom 1 kg', N'Surove beljakovine', N'Crude protein', N'Rohprotein', N'9,5 %'),
  (4, N'JR Farm seno z regratom 1 kg', N'Surove maščobe', N'Crude fat', N'Rohfett', N'2,1 %'),
  (5, N'JR Farm seno z regratom 1 kg', N'Surova vlaknina', N'Crude fibre', N'Rohfaser', N'28,0 %'),
  (6, N'JR Farm seno z regratom 1 kg', N'Surovi pepel', N'Crude ash', N'Rohasche', N'7,5 %'),
  (7, N'JR Farm seno z regratom 1 kg', N'Vlaga', N'Moisture', N'Feuchtigkeit', N'12,0 %'),
  (8, N'JR Farm seno z regratom 1 kg', N'Rok uporabe (meseci)', N'Shelf life (months)', N'Haltbarkeit (Monate)', N'18'),
  (9, N'Vitakraft Kracker z medom', N'Neto teža', N'Net weight', N'Nettogewicht', N'112 g (2 × 56 g)'),
  (10, N'Vitakraft Kracker z medom', N'Energijska vrednost', N'Energy value', N'Energiewert', N'345 kcal/100 g'),
  (11, N'Vitakraft Kracker z medom', N'Surove beljakovine', N'Crude protein', N'Rohprotein', N'13,0 %'),
  (12, N'Vitakraft Kracker z medom', N'Surove maščobe', N'Crude fat', N'Rohfett', N'6,5 %'),
  (13, N'Vitakraft Kracker z medom', N'Surova vlaknina', N'Crude fibre', N'Rohfaser', N'7,0 %'),
  (14, N'Vitakraft Kracker z medom', N'Surovi pepel', N'Crude ash', N'Rohasche', N'4,5 %'),
  (15, N'Vitakraft Kracker z medom', N'Vlaga', N'Moisture', N'Feuchtigkeit', N'11,0 %'),
  (16, N'Vitakraft Kracker z medom', N'Število kosov', N'Number of pieces', N'Stückzahl', N'2'),
  (17, N'Vitakraft Kracker z medom', N'Rok uporabe (meseci)', N'Shelf life (months)', N'Haltbarkeit (Monate)', N'12'),
  (18, N'Versele-Laga Cuni Nature 1,5 kg', N'Neto teža', N'Net weight', N'Nettogewicht', N'1,5 kg'),
  (19, N'Versele-Laga Cuni Nature 1,5 kg', N'Energijska vrednost', N'Energy value', N'Energiewert', N'260 kcal/100 g'),
  (20, N'Versele-Laga Cuni Nature 1,5 kg', N'Surove beljakovine', N'Crude protein', N'Rohprotein', N'14,0 %'),
  (21, N'Versele-Laga Cuni Nature 1,5 kg', N'Surove maščobe', N'Crude fat', N'Rohfett', N'3,5 %'),
  (22, N'Versele-Laga Cuni Nature 1,5 kg', N'Surova vlaknina', N'Crude fibre', N'Rohfaser', N'20,0 %'),
  (23, N'Versele-Laga Cuni Nature 1,5 kg', N'Surovi pepel', N'Crude ash', N'Rohasche', N'7,0 %'),
  (24, N'Versele-Laga Cuni Nature 1,5 kg', N'Vlaga', N'Moisture', N'Feuchtigkeit', N'10,0 %'),
  (25, N'Versele-Laga Cuni Nature 1,5 kg', N'Priporočen dnevni obrok', N'Recommended daily amount', N'Empfohlene Tagesmenge', N'25 g/kg'),
  (26, N'Versele-Laga Cuni Nature 1,5 kg', N'Rok uporabe (meseci)', N'Shelf life (months)', N'Haltbarkeit (Monate)', N'18'),
  (27, N'Trixie kletka za zajce 100 cm', N'Dolžina', N'Length', N'Länge', N'100 cm'),
  (28, N'Trixie kletka za zajce 100 cm', N'Širina', N'Width', N'Breite', N'54 cm'),
  (29, N'Trixie kletka za zajce 100 cm', N'Višina', N'Height', N'Höhe', N'43 cm'),
  (30, N'Trixie kletka za zajce 100 cm', N'Teža', N'Weight', N'Gewicht', N'6,2 kg'),
  (31, N'Trixie kletka za zajce 100 cm', N'Razmik med rešetkami', N'Bar spacing', N'Gitterabstand', N'25 mm'),
  (32, N'Trixie kletka za zajce 100 cm', N'Število nadstropij', N'Number of levels', N'Anzahl der Etagen', N'1'),
  (33, N'Vitakraft Menu Vital za zajce 1 kg', N'Neto teža', N'Net weight', N'Nettogewicht', N'1 kg'),
  (34, N'Vitakraft Menu Vital za zajce 1 kg', N'Energijska vrednost', N'Energy value', N'Energiewert', N'290 kcal/100 g'),
  (35, N'Vitakraft Menu Vital za zajce 1 kg', N'Surove beljakovine', N'Crude protein', N'Rohprotein', N'13,5 %'),
  (36, N'Vitakraft Menu Vital za zajce 1 kg', N'Surove maščobe', N'Crude fat', N'Rohfett', N'3,0 %'),
  (37, N'Vitakraft Menu Vital za zajce 1 kg', N'Surova vlaknina', N'Crude fibre', N'Rohfaser', N'16,5 %'),
  (38, N'Vitakraft Menu Vital za zajce 1 kg', N'Surovi pepel', N'Crude ash', N'Rohasche', N'6,5 %'),
  (39, N'Vitakraft Menu Vital za zajce 1 kg', N'Vlaga', N'Moisture', N'Feuchtigkeit', N'10,5 %'),
  (40, N'Vitakraft Menu Vital za zajce 1 kg', N'Priporočen dnevni obrok', N'Recommended daily amount', N'Empfohlene Tagesmenge', N'40 g'),
  (41, N'Vitakraft Menu Vital za zajce 1 kg', N'Rok uporabe (meseci)', N'Shelf life (months)', N'Haltbarkeit (Monate)', N'18'),
  (42, N'Versele-Laga Cavia Complete 1,75 kg', N'Neto teža', N'Net weight', N'Nettogewicht', N'1,75 kg'),
  (43, N'Versele-Laga Cavia Complete 1,75 kg', N'Energijska vrednost', N'Energy value', N'Energiewert', N'270 kcal/100 g'),
  (44, N'Versele-Laga Cavia Complete 1,75 kg', N'Surove beljakovine', N'Crude protein', N'Rohprotein', N'15,0 %'),
  (45, N'Versele-Laga Cavia Complete 1,75 kg', N'Surove maščobe', N'Crude fat', N'Rohfett', N'3,5 %'),
  (46, N'Versele-Laga Cavia Complete 1,75 kg', N'Surova vlaknina', N'Crude fibre', N'Rohfaser', N'17,0 %'),
  (47, N'Versele-Laga Cavia Complete 1,75 kg', N'Surovi pepel', N'Crude ash', N'Rohasche', N'7,5 %'),
  (48, N'Versele-Laga Cavia Complete 1,75 kg', N'Vlaga', N'Moisture', N'Feuchtigkeit', N'10,0 %'),
  (49, N'Versele-Laga Cavia Complete 1,75 kg', N'Vitamin C', N'Vitamin C', N'Vitamin C', N'650 mg/kg'),
  (50, N'Versele-Laga Cavia Complete 1,75 kg', N'Priporočen dnevni obrok', N'Recommended daily amount', N'Empfohlene Tagesmenge', N'30–40 g'),
  (51, N'Versele-Laga Cavia Complete 1,75 kg', N'Rok uporabe (meseci)', N'Shelf life (months)', N'Haltbarkeit (Monate)', N'18'),
  (52, N'Versele-Laga Crispy Muesli za hrčke 1 kg', N'Neto teža', N'Net weight', N'Nettogewicht', N'1 kg'),
  (53, N'Versele-Laga Crispy Muesli za hrčke 1 kg', N'Energijska vrednost', N'Energy value', N'Energiewert', N'370 kcal/100 g'),
  (54, N'Versele-Laga Crispy Muesli za hrčke 1 kg', N'Surove beljakovine', N'Crude protein', N'Rohprotein', N'17,0 %'),
  (55, N'Versele-Laga Crispy Muesli za hrčke 1 kg', N'Surove maščobe', N'Crude fat', N'Rohfett', N'7,0 %'),
  (56, N'Versele-Laga Crispy Muesli za hrčke 1 kg', N'Surova vlaknina', N'Crude fibre', N'Rohfaser', N'6,5 %'),
  (57, N'Versele-Laga Crispy Muesli za hrčke 1 kg', N'Surovi pepel', N'Crude ash', N'Rohasche', N'4,5 %'),
  (58, N'Versele-Laga Crispy Muesli za hrčke 1 kg', N'Vlaga', N'Moisture', N'Feuchtigkeit', N'10,0 %'),
  (59, N'Versele-Laga Crispy Muesli za hrčke 1 kg', N'Priporočen dnevni obrok', N'Recommended daily amount', N'Empfohlene Tagesmenge', N'10–15 g'),
  (60, N'Versele-Laga Crispy Muesli za hrčke 1 kg', N'Rok uporabe (meseci)', N'Shelf life (months)', N'Haltbarkeit (Monate)', N'18'),
  (61, N'JR Farm seno z ognjičem 500 g', N'Neto teža', N'Net weight', N'Nettogewicht', N'500 g'),
  (62, N'JR Farm seno z ognjičem 500 g', N'Energijska vrednost', N'Energy value', N'Energiewert', N'200 kcal/100 g'),
  (63, N'JR Farm seno z ognjičem 500 g', N'Surove beljakovine', N'Crude protein', N'Rohprotein', N'9,0 %'),
  (64, N'JR Farm seno z ognjičem 500 g', N'Surove maščobe', N'Crude fat', N'Rohfett', N'2,0 %'),
  (65, N'JR Farm seno z ognjičem 500 g', N'Surova vlaknina', N'Crude fibre', N'Rohfaser', N'29,0 %'),
  (66, N'JR Farm seno z ognjičem 500 g', N'Surovi pepel', N'Crude ash', N'Rohasche', N'7,0 %'),
  (67, N'JR Farm seno z ognjičem 500 g', N'Vlaga', N'Moisture', N'Feuchtigkeit', N'12,0 %'),
  (68, N'JR Farm seno z ognjičem 500 g', N'Rok uporabe (meseci)', N'Shelf life (months)', N'Haltbarkeit (Monate)', N'18'),
  (69, N'Vitakraft Drops z jogurtom 75 g', N'Neto teža', N'Net weight', N'Nettogewicht', N'75 g'),
  (70, N'Vitakraft Drops z jogurtom 75 g', N'Energijska vrednost', N'Energy value', N'Energiewert', N'420 kcal/100 g'),
  (71, N'Vitakraft Drops z jogurtom 75 g', N'Surove beljakovine', N'Crude protein', N'Rohprotein', N'10,0 %'),
  (72, N'Vitakraft Drops z jogurtom 75 g', N'Surove maščobe', N'Crude fat', N'Rohfett', N'18,0 %'),
  (73, N'Vitakraft Drops z jogurtom 75 g', N'Surova vlaknina', N'Crude fibre', N'Rohfaser', N'1,5 %'),
  (74, N'Vitakraft Drops z jogurtom 75 g', N'Surovi pepel', N'Crude ash', N'Rohasche', N'4,0 %'),
  (75, N'Vitakraft Drops z jogurtom 75 g', N'Vlaga', N'Moisture', N'Feuchtigkeit', N'5,0 %'),
  (76, N'Vitakraft Drops z jogurtom 75 g', N'Rok uporabe (meseci)', N'Shelf life (months)', N'Haltbarkeit (Monate)', N'12'),
  (77, N'JR Farm korenčkov čips 125 g', N'Neto teža', N'Net weight', N'Nettogewicht', N'125 g'),
  (78, N'JR Farm korenčkov čips 125 g', N'Energijska vrednost', N'Energy value', N'Energiewert', N'330 kcal/100 g'),
  (79, N'JR Farm korenčkov čips 125 g', N'Surove beljakovine', N'Crude protein', N'Rohprotein', N'7,5 %'),
  (80, N'JR Farm korenčkov čips 125 g', N'Surove maščobe', N'Crude fat', N'Rohfett', N'1,5 %'),
  (81, N'JR Farm korenčkov čips 125 g', N'Surova vlaknina', N'Crude fibre', N'Rohfaser', N'9,0 %'),
  (82, N'JR Farm korenčkov čips 125 g', N'Surovi pepel', N'Crude ash', N'Rohasche', N'6,0 %'),
  (83, N'JR Farm korenčkov čips 125 g', N'Vlaga', N'Moisture', N'Feuchtigkeit', N'8,0 %'),
  (84, N'JR Farm korenčkov čips 125 g', N'Rok uporabe (meseci)', N'Shelf life (months)', N'Haltbarkeit (Monate)', N'12'),
  (85, N'Trixie vrbove palčke za glodanje, 3 kos', N'Število kosov', N'Number of pieces', N'Stückzahl', N'3'),
  (86, N'Trixie vrbove palčke za glodanje, 3 kos', N'Dolžina', N'Length', N'Länge', N'15 cm'),
  (87, N'Trixie vrbove palčke za glodanje, 3 kos', N'Premer', N'Diameter', N'Durchmesser', N'1,5–2 cm'),
  (88, N'Trixie vrbove palčke za glodanje, 3 kos', N'Teža', N'Weight', N'Gewicht', N'60 g'),
  (89, N'Trixie kletka za hrčke 50 cm', N'Dolžina', N'Length', N'Länge', N'50 cm'),
  (90, N'Trixie kletka za hrčke 50 cm', N'Širina', N'Width', N'Breite', N'30 cm'),
  (91, N'Trixie kletka za hrčke 50 cm', N'Višina', N'Height', N'Höhe', N'36 cm'),
  (92, N'Trixie kletka za hrčke 50 cm', N'Teža', N'Weight', N'Gewicht', N'2,4 kg'),
  (93, N'Trixie kletka za hrčke 50 cm', N'Razmik med rešetkami', N'Bar spacing', N'Gitterabstand', N'8 mm'),
  (94, N'Trixie kletka za hrčke 50 cm', N'Število nadstropij', N'Number of levels', N'Anzahl der Etagen', N'2'),
  (95, N'Trixie lesena hišica za hrčke', N'Dolžina', N'Length', N'Länge', N'15 cm'),
  (96, N'Trixie lesena hišica za hrčke', N'Širina', N'Width', N'Breite', N'12 cm'),
  (97, N'Trixie lesena hišica za hrčke', N'Višina', N'Height', N'Höhe', N'11 cm'),
  (98, N'Trixie lesena hišica za hrčke', N'Premer vhoda', N'Entrance diameter', N'Eingangsdurchmesser', N'5 cm'),
  (99, N'Trixie lesena hišica za hrčke', N'Teža', N'Weight', N'Gewicht', N'350 g'),
  (100, N'Vitakraft kletka za morske prašičke 120 cm', N'Dolžina', N'Length', N'Länge', N'120 cm'),
  (101, N'Vitakraft kletka za morske prašičke 120 cm', N'Širina', N'Width', N'Breite', N'60 cm'),
  (102, N'Vitakraft kletka za morske prašičke 120 cm', N'Višina', N'Height', N'Höhe', N'45 cm'),
  (103, N'Vitakraft kletka za morske prašičke 120 cm', N'Teža', N'Weight', N'Gewicht', N'8,5 kg'),
  (104, N'Vitakraft kletka za morske prašičke 120 cm', N'Razmik med rešetkami', N'Bar spacing', N'Gitterabstand', N'25 mm'),
  (105, N'Vitakraft kletka za morske prašičke 120 cm', N'Število nadstropij', N'Number of levels', N'Anzahl der Etagen', N'1'),
  (106, N'Versele-Laga Opti Life za odrasle pse 2,5 kg', N'Neto teža', N'Net weight', N'Nettogewicht', N'2,5 kg'),
  (107, N'Versele-Laga Opti Life za odrasle pse 2,5 kg', N'Energijska vrednost', N'Energy value', N'Energiewert', N'375 kcal/100 g'),
  (108, N'Versele-Laga Opti Life za odrasle pse 2,5 kg', N'Surove beljakovine', N'Crude protein', N'Rohprotein', N'24,0 %'),
  (109, N'Versele-Laga Opti Life za odrasle pse 2,5 kg', N'Surove maščobe', N'Crude fat', N'Rohfett', N'14,0 %'),
  (110, N'Versele-Laga Opti Life za odrasle pse 2,5 kg', N'Surova vlaknina', N'Crude fibre', N'Rohfaser', N'2,5 %'),
  (111, N'Versele-Laga Opti Life za odrasle pse 2,5 kg', N'Surovi pepel', N'Crude ash', N'Rohasche', N'7,0 %'),
  (112, N'Versele-Laga Opti Life za odrasle pse 2,5 kg', N'Vlaga', N'Moisture', N'Feuchtigkeit', N'8,0 %'),
  (113, N'Versele-Laga Opti Life za odrasle pse 2,5 kg', N'Priporočen dnevni obrok', N'Recommended daily amount', N'Empfohlene Tagesmenge', N'150–250 g'),
  (114, N'Versele-Laga Opti Life za odrasle pse 2,5 kg', N'Rok uporabe (meseci)', N'Shelf life (months)', N'Haltbarkeit (Monate)', N'18'),
  (115, N'Versele-Laga Opti Life za odrasle mačke 1 kg', N'Neto teža', N'Net weight', N'Nettogewicht', N'1 kg'),
  (116, N'Versele-Laga Opti Life za odrasle mačke 1 kg', N'Energijska vrednost', N'Energy value', N'Energiewert', N'390 kcal/100 g'),
  (117, N'Versele-Laga Opti Life za odrasle mačke 1 kg', N'Surove beljakovine', N'Crude protein', N'Rohprotein', N'32,0 %'),
  (118, N'Versele-Laga Opti Life za odrasle mačke 1 kg', N'Surove maščobe', N'Crude fat', N'Rohfett', N'15,0 %'),
  (119, N'Versele-Laga Opti Life za odrasle mačke 1 kg', N'Surova vlaknina', N'Crude fibre', N'Rohfaser', N'2,0 %'),
  (120, N'Versele-Laga Opti Life za odrasle mačke 1 kg', N'Surovi pepel', N'Crude ash', N'Rohasche', N'7,5 %'),
  (121, N'Versele-Laga Opti Life za odrasle mačke 1 kg', N'Vlaga', N'Moisture', N'Feuchtigkeit', N'8,0 %'),
  (122, N'Versele-Laga Opti Life za odrasle mačke 1 kg', N'Priporočen dnevni obrok', N'Recommended daily amount', N'Empfohlene Tagesmenge', N'50–60 g'),
  (123, N'Versele-Laga Opti Life za odrasle mačke 1 kg', N'Rok uporabe (meseci)', N'Shelf life (months)', N'Haltbarkeit (Monate)', N'18'),
  (124, N'Vitakraft Beef Stick za pse, 12 kos', N'Neto teža', N'Net weight', N'Nettogewicht', N'144 g (12 × 12 g)'),
  (125, N'Vitakraft Beef Stick za pse, 12 kos', N'Energijska vrednost', N'Energy value', N'Energiewert', N'360 kcal/100 g'),
  (126, N'Vitakraft Beef Stick za pse, 12 kos', N'Surove beljakovine', N'Crude protein', N'Rohprotein', N'30,0 %'),
  (127, N'Vitakraft Beef Stick za pse, 12 kos', N'Surove maščobe', N'Crude fat', N'Rohfett', N'25,0 %'),
  (128, N'Vitakraft Beef Stick za pse, 12 kos', N'Surova vlaknina', N'Crude fibre', N'Rohfaser', N'1,0 %'),
  (129, N'Vitakraft Beef Stick za pse, 12 kos', N'Surovi pepel', N'Crude ash', N'Rohasche', N'5,0 %'),
  (130, N'Vitakraft Beef Stick za pse, 12 kos', N'Vlaga', N'Moisture', N'Feuchtigkeit', N'23,0 %'),
  (131, N'Vitakraft Beef Stick za pse, 12 kos', N'Število kosov', N'Number of pieces', N'Stückzahl', N'12'),
  (132, N'Vitakraft Beef Stick za pse, 12 kos', N'Rok uporabe (meseci)', N'Shelf life (months)', N'Haltbarkeit (Monate)', N'12'),
  (133, N'Vitakraft Cat Stick s piščancem, 6 kos', N'Neto teža', N'Net weight', N'Nettogewicht', N'36 g (6 × 6 g)'),
  (134, N'Vitakraft Cat Stick s piščancem, 6 kos', N'Energijska vrednost', N'Energy value', N'Energiewert', N'340 kcal/100 g'),
  (135, N'Vitakraft Cat Stick s piščancem, 6 kos', N'Surove beljakovine', N'Crude protein', N'Rohprotein', N'26,0 %'),
  (136, N'Vitakraft Cat Stick s piščancem, 6 kos', N'Surove maščobe', N'Crude fat', N'Rohfett', N'22,0 %'),
  (137, N'Vitakraft Cat Stick s piščancem, 6 kos', N'Surova vlaknina', N'Crude fibre', N'Rohfaser', N'1,0 %'),
  (138, N'Vitakraft Cat Stick s piščancem, 6 kos', N'Surovi pepel', N'Crude ash', N'Rohasche', N'4,5 %'),
  (139, N'Vitakraft Cat Stick s piščancem, 6 kos', N'Vlaga', N'Moisture', N'Feuchtigkeit', N'25,0 %'),
  (140, N'Vitakraft Cat Stick s piščancem, 6 kos', N'Število kosov', N'Number of pieces', N'Stückzahl', N'6'),
  (141, N'Vitakraft Cat Stick s piščancem, 6 kos', N'Rok uporabe (meseci)', N'Shelf life (months)', N'Haltbarkeit (Monate)', N'12'),
  (142, N'Trixie povodec za pse 2 m', N'Dolžina', N'Length', N'Länge', N'2 m'),
  (143, N'Trixie povodec za pse 2 m', N'Širina traku', N'Strap width', N'Gurtbreite', N'15 mm'),
  (144, N'Trixie povodec za pse 2 m', N'Teža', N'Weight', N'Gewicht', N'110 g'),
  (145, N'Trixie praskalnik za mačke 60 cm', N'Višina', N'Height', N'Höhe', N'60 cm'),
  (146, N'Trixie praskalnik za mačke 60 cm', N'Velikost ležalne plošče', N'Platform size', N'Liegeflächengröße', N'40 × 30 cm'),
  (147, N'Trixie praskalnik za mačke 60 cm', N'Premer stebra', N'Post diameter', N'Stammdurchmesser', N'9 cm'),
  (148, N'Trixie praskalnik za mačke 60 cm', N'Teža', N'Weight', N'Gewicht', N'3,2 kg'),
  (149, N'Trixie gumijasta žoga za pse 6 cm', N'Premer', N'Diameter', N'Durchmesser', N'6 cm'),
  (150, N'Trixie gumijasta žoga za pse 6 cm', N'Teža', N'Weight', N'Gewicht', N'90 g'),
  (151, N'Trixie skledica iz nerjavnega jekla 0,75 l', N'Prostornina', N'Volume', N'Volumen', N'0,75 l'),
  (152, N'Trixie skledica iz nerjavnega jekla 0,75 l', N'Premer', N'Diameter', N'Durchmesser', N'16 cm'),
  (153, N'Trixie skledica iz nerjavnega jekla 0,75 l', N'Višina', N'Height', N'Höhe', N'5 cm'),
  (154, N'Trixie skledica iz nerjavnega jekla 0,75 l', N'Teža', N'Weight', N'Gewicht', N'220 g'),
  (155, N'JR Farm travniško seno za konje 15 kg', N'Neto teža', N'Net weight', N'Nettogewicht', N'15 kg'),
  (156, N'JR Farm travniško seno za konje 15 kg', N'Energijska vrednost', N'Energy value', N'Energiewert', N'195 kcal/100 g'),
  (157, N'JR Farm travniško seno za konje 15 kg', N'Surove beljakovine', N'Crude protein', N'Rohprotein', N'8,5 %'),
  (158, N'JR Farm travniško seno za konje 15 kg', N'Surove maščobe', N'Crude fat', N'Rohfett', N'2,0 %'),
  (159, N'JR Farm travniško seno za konje 15 kg', N'Surova vlaknina', N'Crude fibre', N'Rohfaser', N'30,0 %'),
  (160, N'JR Farm travniško seno za konje 15 kg', N'Surovi pepel', N'Crude ash', N'Rohasche', N'7,0 %'),
  (161, N'JR Farm travniško seno za konje 15 kg', N'Vlaga', N'Moisture', N'Feuchtigkeit', N'13,0 %'),
  (162, N'JR Farm travniško seno za konje 15 kg', N'Priporočen dnevni obrok', N'Recommended daily amount', N'Empfohlene Tagesmenge', N'1,5–2 kg/100 kg'),
  (163, N'JR Farm travniško seno za konje 15 kg', N'Rok uporabe (meseci)', N'Shelf life (months)', N'Haltbarkeit (Monate)', N'12'),
  (164, N'Versele-Laga müsli za konje 15 kg', N'Neto teža', N'Net weight', N'Nettogewicht', N'15 kg'),
  (165, N'Versele-Laga müsli za konje 15 kg', N'Energijska vrednost', N'Energy value', N'Energiewert', N'320 kcal/100 g'),
  (166, N'Versele-Laga müsli za konje 15 kg', N'Surove beljakovine', N'Crude protein', N'Rohprotein', N'11,0 %'),
  (167, N'Versele-Laga müsli za konje 15 kg', N'Surove maščobe', N'Crude fat', N'Rohfett', N'4,5 %'),
  (168, N'Versele-Laga müsli za konje 15 kg', N'Surova vlaknina', N'Crude fibre', N'Rohfaser', N'11,0 %'),
  (169, N'Versele-Laga müsli za konje 15 kg', N'Surovi pepel', N'Crude ash', N'Rohasche', N'7,5 %'),
  (170, N'Versele-Laga müsli za konje 15 kg', N'Vlaga', N'Moisture', N'Feuchtigkeit', N'12,0 %'),
  (171, N'Versele-Laga müsli za konje 15 kg', N'Priporočen dnevni obrok', N'Recommended daily amount', N'Empfohlene Tagesmenge', N'0,5–1 kg/100 kg'),
  (172, N'Versele-Laga müsli za konje 15 kg', N'Rok uporabe (meseci)', N'Shelf life (months)', N'Haltbarkeit (Monate)', N'12'),
  (173, N'Vitakraft priboljški za konje z jabolkom 1 kg', N'Neto teža', N'Net weight', N'Nettogewicht', N'1 kg'),
  (174, N'Vitakraft priboljški za konje z jabolkom 1 kg', N'Energijska vrednost', N'Energy value', N'Energiewert', N'300 kcal/100 g'),
  (175, N'Vitakraft priboljški za konje z jabolkom 1 kg', N'Surove beljakovine', N'Crude protein', N'Rohprotein', N'9,5 %'),
  (176, N'Vitakraft priboljški za konje z jabolkom 1 kg', N'Surove maščobe', N'Crude fat', N'Rohfett', N'3,0 %'),
  (177, N'Vitakraft priboljški za konje z jabolkom 1 kg', N'Surova vlaknina', N'Crude fibre', N'Rohfaser', N'10,0 %'),
  (178, N'Vitakraft priboljški za konje z jabolkom 1 kg', N'Surovi pepel', N'Crude ash', N'Rohasche', N'7,0 %'),
  (179, N'Vitakraft priboljški za konje z jabolkom 1 kg', N'Vlaga', N'Moisture', N'Feuchtigkeit', N'11,0 %'),
  (180, N'Vitakraft priboljški za konje z jabolkom 1 kg', N'Rok uporabe (meseci)', N'Shelf life (months)', N'Haltbarkeit (Monate)', N'12'),
  (181, N'JR Farm korenčkovi koščki za konje 1 kg', N'Neto teža', N'Net weight', N'Nettogewicht', N'1 kg'),
  (182, N'JR Farm korenčkovi koščki za konje 1 kg', N'Energijska vrednost', N'Energy value', N'Energiewert', N'335 kcal/100 g'),
  (183, N'JR Farm korenčkovi koščki za konje 1 kg', N'Surove beljakovine', N'Crude protein', N'Rohprotein', N'7,0 %'),
  (184, N'JR Farm korenčkovi koščki za konje 1 kg', N'Surove maščobe', N'Crude fat', N'Rohfett', N'1,5 %'),
  (185, N'JR Farm korenčkovi koščki za konje 1 kg', N'Surova vlaknina', N'Crude fibre', N'Rohfaser', N'9,5 %'),
  (186, N'JR Farm korenčkovi koščki za konje 1 kg', N'Surovi pepel', N'Crude ash', N'Rohasche', N'6,0 %'),
  (187, N'JR Farm korenčkovi koščki za konje 1 kg', N'Vlaga', N'Moisture', N'Feuchtigkeit', N'8,0 %'),
  (188, N'JR Farm korenčkovi koščki za konje 1 kg', N'Rok uporabe (meseci)', N'Shelf life (months)', N'Haltbarkeit (Monate)', N'12'),
  (189, N'Trixie solni kamen za konje 2 kg', N'Teža', N'Weight', N'Gewicht', N'2 kg'),
  (190, N'Trixie solni kamen za konje 2 kg', N'Natrij', N'Sodium', N'Natrium', N'38 %'),
  (191, N'Trixie solni kamen za konje 2 kg', N'Rok uporabe (meseci)', N'Shelf life (months)', N'Haltbarkeit (Monate)', N'36'),
  (192, N'Trixie krtača za konje', N'Dolžina', N'Length', N'Länge', N'22 cm'),
  (193, N'Trixie krtača za konje', N'Širina', N'Width', N'Breite', N'7 cm'),
  (194, N'Trixie krtača za konje', N'Dolžina ščetin', N'Bristle length', N'Borstenlänge', N'4 cm'),
  (195, N'Trixie krtača za konje', N'Teža', N'Weight', N'Gewicht', N'180 g'),
  (196, N'Trixie glavnik za grivo in rep', N'Dolžina', N'Length', N'Länge', N'18 cm'),
  (197, N'Trixie glavnik za grivo in rep', N'Število zob', N'Number of teeth', N'Anzahl der Zinken', N'20'),
  (198, N'Trixie glavnik za grivo in rep', N'Teža', N'Weight', N'Gewicht', N'45 g'),
  (199, N'Trixie vodilna vrv za konje 2,5 m', N'Dolžina', N'Length', N'Länge', N'2,5 m'),
  (200, N'Trixie vodilna vrv za konje 2,5 m', N'Debelina vrvi', N'Rope thickness', N'Seilstärke', N'14 mm'),
  (201, N'Trixie vodilna vrv za konje 2,5 m', N'Teža', N'Weight', N'Gewicht', N'320 g')
) AS v (ORD, TITLE, KEY_SL, KEY_EN, KEY_DE, VAL)
JOIN [dbo].[ITEM] i ON i.TITLE = v.TITLE
ORDER BY v.ORD;
