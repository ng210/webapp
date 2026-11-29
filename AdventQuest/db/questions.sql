-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Gép: 127.0.0.1:3307
-- Létrehozás ideje: 2026. Nov 29. 19:58
-- Kiszolgáló verziója: 10.4.32-MariaDB
-- PHP verzió: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Adatbázis: `advent`
--

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `questions`
--

CREATE TABLE `questions` (
  `id` int(11) NOT NULL,
  `game_id` int(11) NOT NULL,
  `question_date` date NOT NULL,
  `title` varchar(255) NOT NULL DEFAULT 'Új kérdés',
  `image_path` varchar(255) DEFAULT NULL,
  `question_text` text NOT NULL DEFAULT 'A kérdés még nincs megadva.',
  `question_type` varchar(30) NOT NULL DEFAULT 'multiple_choice',
  `options` text DEFAULT '1. válasz\r\n2. válasz\r\n3. válasz\r\n4. válasz',
  `correct_answer` text NOT NULL DEFAULT '1'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- A tábla adatainak kiíratása `questions`
--

INSERT INTO `questions` (`id`, `game_id`, `question_date`, `title`, `image_path`, `question_text`, `question_type`, `options`, `correct_answer`) VALUES
(13, 1, '2026-11-30', '', '01wbaum.png', 'Wo gab es vor über 400 Jahren die ersten geschmückten Weihnachtsbäume?', 'multiple_choice', 'Im Elsass (eine Region zwischen Deutschland und Frankreich);In England;In Italien;In Schweden', 'A'),
(14, 1, '2026-12-01', '', '02zuckerl.png', 'Früher hängte man Äpfel, Nüsse und Süßigkeiten (wie das ungarische Szaloncukor / Salonzuckerl) an den Baum. Heute benutzt man oft glänzende Silberstreifen (Lametta). Was bedeuten diese Streifen?', 'multiple_choice', 'Sterne;Eiszapfen;Kerzen;Schnee', 'B'),
(15, 1, '2026-12-02', '', '03nikolaus.png', 'Wann kommt in Deutschland und Österreich der Nikolaus? Und wie heißt sein gruseliger Begleiter in den Alpen?', 'multiple_choice', 'Am 6. Dezember; der Krampus;Am 24. Dezember; das Christkind;Am 1. Dezember; der Nussknacker;Am 6. Januar; der Weihnachtsmann', 'A'),
(16, 1, '2026-12-03', '', '04zwige.png', 'Am 4. Dezember stellt man Zweige von einem Kirschbaum oder Apfelbaum in eine Vase mit Wasser. Warum macht man das?', 'multiple_choice', 'Man macht daraus einen Tee.;Man verbrennt sie an Heiligabend.;Wenn die Zweige an Weihnachten blühen, bringen sie Glück.;Sie sind ein Geschenk für den Nikolaus.', 'C'),
(17, 1, '2026-12-04', '', '05kuchen.png', 'Aus welcher Stadt kommt der bekannte Weihnachtskuchen „Christstollen“? Und wie sieht er aus?', 'multiple_choice', 'Aus München – wie ein hoher Berg;Aus Dresden – wie das Jesuskind in weißen Tüchern;Aus Hamburg – wie ein Schiff;Aus Berlin – wie ein Stern', 'B'),
(18, 1, '2026-12-07', '', '06pyramide.png', 'Aus welcher Region in Deutschland kommen die „Weihnachtspyramide“ und der Lichterbogen („Schwibbogen“)? Und was zeigt der Bogen?', 'multiple_choice', 'Aus dem Erzgebirge – den Eingang zu einem Bergwerk;Aus dem Schwarzwald – eine große Uhr;Vom Meer – einen Regenbogen;Aus Bayern – ein großes Stadttor', 'A'),
(19, 1, '2026-12-08', '', '07nussknacker.png', 'Die Nussknacker aus Holz schauen oft sehr streng. Wen zeigen diese Figuren?', 'multiple_choice', 'Kinder aus Märchen;Piraten und Seeleute;Könige, Soldaten und Polizisten;Bäcker und Köche', 'C'),
(20, 1, '2026-12-09', '', '08lebkuchen.png', 'In welchem Land steht das größte Lebkuchenhaus der Welt (ein Nachbau aus dem Film Kevin – Allein zu Haus)?', 'multiple_choice', 'In Deutschland;In Schweden;In Österreich;In den USA', 'D'),
(21, 1, '2026-12-10', '', '09punsch.png', 'Woher kommt das Wort „Punsch“ (für die Zahl 5, weil das Getränk fünf Zutaten hat)? Und wie heißt der bekannte deutsche Punsch mit brennendem Zucker?', 'multiple_choice', 'Aus Indien; Feuerzangenbowle;Aus Schweden; Glögg;Aus Frankreich; Kakao;Aus Italien; Espresso', 'A'),
(22, 1, '2026-12-11', '', '10wmarkt.png', 'In welcher Stadt in England gibt es den größten deutschen Weihnachtsmarkt außerhalb von Deutschland und Österreich?', 'multiple_choice', 'In Birmingham („Frankfurt Christmas Market“);In London;In Manchester;In Liverpool', 'A'),
(23, 1, '2026-12-14', '', '11rodeln.png', 'Wann und wo wurde das Schlittenfahren (Rodeln) zum offiziellen Sport mit einem großen Rennen?', 'multiple_choice', '1924 in Frankreich;1896 in Griechenland;1883 in der Schweiz (in Davos);1905 in Österreich', 'C'),
(24, 1, '2026-12-15', '', '12glück.png', 'Auf dem Weihnachtsmarkt in Nürnberg kauft man kleine, lustige Figuren (zum Beispiel Schornsteinfeger) als Glücksbringer. Woraus sind diese Figuren gemacht?', 'multiple_choice', 'Aus getrockneten Pflaumen (Zwetschgen);Aus frischen Äpfeln;Aus Orangen;Aus Bananen', 'A'),
(25, 1, '2026-11-28', '', '11rodeln.png', 'Lorem ipsum dolor sit amet consectetur, adipisicing elit. Ratione sit fugiat corrupti porro neque, quo doloribus? Itaque veritatis nesciunt repellat consequatur mollitia voluptate ad fuga architecto amet quasi, facilis nemo.', 'multiple_choice', 'Fel;Be;Ki;Le', '2'),
(26, 1, '2026-11-29', '', '12glück.png', 'Mennyi?', 'multiple_choice', '30!;Mi mennyi?;30 tonna;42', '1'),
(52, 2, '2026-11-30', '', '01pudding.jpg', 'What is traditionally hidden inside a British Christmas pudding?', 'multiple_choice', 'A small silver bell;A silver coin;A golden button;A tiny wooden star', 'B'),
(53, 2, '2026-12-01', '', '02cracker.jpg', 'What is the traditional meaning of pulling Christmas crackers at the dinner table?', 'multiple_choice', 'To decide who serves the next course;To make a wish for the New Year;To enjoy a small surprise, a paper crown, a joke and a bang;To announce the beginning of Christmas dinner', 'C'),
(54, 2, '2026-12-02', '', '03turkey.jpg', 'Why do British people traditionally eat turkey on Christmas Day?', 'multiple_choice', 'It was introduced as a Christmas tradition by Queen Victoria.;It became popular as a more affordable alternative to beef.;It gradually replaced goose as a popular festive dish.;It was originally brought to Britain by the Romans.', 'C'),
(55, 2, '2026-12-03', '', '04boxing.jpg', 'What is Boxing Day, celebrated on 26 December, traditionally associated with?', 'multiple_choice', 'Returning unwanted Christmas presents;Giving gifts or money to servants, workers and people in need;Taking part in boxing competitions;Decorating Christmas trees for the first time', 'B'),
(56, 2, '2026-12-04', '', '05dessert.png', 'Which of these is a traditional British Christmas dessert?', 'multiple_choice', 'Banoffee pie;Sticky toffee pudding;Christmas pudding;Apple crumble', 'C'),
(57, 2, '2026-12-07', '', '06King.png', 'What is the main purpose of the King\'s Christmas Broadcast?', 'multiple_choice', 'To announce new laws and political decisions;To deliver a Christmas message to the nation and the Commonwealth;To present the year\'s most successful British celebrities;To announce the date of the next general election', 'B'),
(58, 2, '2026-12-08', '', '07pantomime.jpg', 'What are pantomimes, which are especially popular in British theatres at Christmas?', 'multiple_choice', 'Traditional religious performances based on the Nativity story;Silent performances in which actors never speak;Comic family shows involving audience participation, music and exaggerated characters;Historical dramas about British kings and queens', 'C'),
(59, 2, '2026-12-09', '', '08treetop.png', 'What is traditionally placed on top of a British Christmas tree?', 'multiple_choice', 'A Union Jack;A snowman;An angel or a star;A Christmas cracker', 'C'),
(60, 2, '2026-12-10', '', '09mince.jpg', 'What are mince pies traditionally filled with?', 'multiple_choice', 'Minced beef and vegetables;A mixture of dried fruits, spices and sometimes alcohol;Fresh apples and custard;Chocolate and chopped nuts', 'B'),
(61, 2, '2026-12-11', '', '10kiss.png', 'What is the meaning of the Christmas tradition of kissing under the mistletoe?', 'multiple_choice', 'It symbolises good luck in business.;It is believed to bring good health.;It is a romantic tradition in which people exchange a kiss.;It represents forgiveness between family members.', 'C'),
(62, 2, '2026-12-14', '', '11credit.png', 'Which country is traditionally credited with introducing the Christmas tree to Britain?', 'multiple_choice', 'France;Germany;Italy;Norway', 'B'),
(63, 2, '2026-12-15', '', '12stirup.png', 'What is the British Christmas tradition of “Stir-up Sunday”?', 'multiple_choice', 'The day when families decorate their Christmas tree;The Sunday when people traditionally prepare their Christmas pudding;The day when children write letters to Father Christmas;The Sunday when Christmas presents are exchanged', 'B'),
(64, 2, '2026-11-29', 'Test', '01pudding.jpg', 'What is the airspeed of an unladen swallow?', 'multiple_choice', '20mph!;European or African?;How should I know?;Yes!', 'B');

--
-- Indexek a kiírt táblákhoz
--

--
-- A tábla indexei `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_questions_game_date` (`game_id`,`question_date`);

--
-- A kiírt táblák AUTO_INCREMENT értéke
--

--
-- AUTO_INCREMENT a táblához `questions`
--
ALTER TABLE `questions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- Megkötések a kiírt táblákhoz
--

--
-- Megkötések a táblához `questions`
--
ALTER TABLE `questions`
  ADD CONSTRAINT `fk_questions_game` FOREIGN KEY (`game_id`) REFERENCES `games` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
