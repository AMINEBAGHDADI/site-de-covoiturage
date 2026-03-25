-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : jeu. 29 jan. 2026 à 18:30
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `covoituraget`
--

-- --------------------------------------------------------

--
-- Structure de la table `conducteur`
--

CREATE TABLE `conducteur` (
  `IdCond` int(11) NOT NULL,
  `NomCond` varchar(30) NOT NULL,
  `EmailCond` varchar(50) NOT NULL,
  `IdVoiture` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `conducteur`
--

INSERT INTO `conducteur` (`IdCond`, `NomCond`, `EmailCond`, `IdVoiture`) VALUES
(1, 'Ali Ben Salah', 'ali.salah@gmail.com', 1),
(2, 'Sarra Trabelsi', 'sarra.trabelsi@yahoo.com', 2),
(3, 'Mohamed Khelifa', 'mohamed.khelifa@outlook.com', 3),
(4, 'Fatma Gharbi', 'fatma.gharbi@gmail.com', 4),
(5, 'Omar Mansouri', 'omar.mansouri@yahoo.com', 5);

-- --------------------------------------------------------

--
-- Structure de la table `trajet`
--

CREATE TABLE `trajet` (
  `IdTraj` int(11) NOT NULL,
  `VilleDep` varchar(30) NOT NULL,
  `VilleArri` varchar(30) NOT NULL,
  `DateTraj` date NOT NULL,
  `HeureDep` time NOT NULL,
  `Prix` decimal(5,2) NOT NULL,
  `NbPDispo` int(11) NOT NULL,
  `IdCond` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `trajet`
--

INSERT INTO `trajet` (`IdTraj`, `VilleDep`, `VilleArri`, `DateTraj`, `HeureDep`, `Prix`, `NbPDispo`, `IdCond`) VALUES
(1, 'Tunis', 'Sousse', '2026-01-15', '08:00:00', 20.00, 4, 1),
(2, 'Sfax', 'Monastir', '2026-01-16', '09:30:00', 15.00, 3, 2),
(3, 'Gabes', 'Djerba', '2026-01-17', '07:00:00', 30.00, 5, 3),
(4, 'Bizerte', 'Tunis', '2026-01-18', '10:00:00', 18.00, 4, 4),
(5, 'Tunis', 'Sousse', '2026-01-15', '09:30:00', 18.00, 3, 4),
(6, 'Tunis', 'Sousse', '2026-01-15', '16:00:00', 23.00, 2, 5);

-- --------------------------------------------------------

--
-- Structure de la table `voiture`
--

CREATE TABLE `voiture` (
  `IdVoiture` int(11) NOT NULL,
  `Modele` varchar(30) NOT NULL,
  `TypeVoiture` varchar(15) NOT NULL,
  `NbPlaces` int(11) NOT NULL,
  `Categorie` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `voiture`
--

INSERT INTO `voiture` (`IdVoiture`, `Modele`, `TypeVoiture`, `NbPlaces`, `Categorie`) VALUES
(1, 'Clio', '5 places', 5, 'Citadine'),
(2, 'Toyota Corolla', '5 places', 5, 'Berline'),
(3, 'Dacia Duster', '5 places', 5, 'SUV'),
(4, 'Peugeot 208', '4 places', 4, 'Citadine'),
(5, 'Hyundai Tucson', '5 places', 5, 'SUV');

-- --------------------------------------------------------

--
-- Structure de la table `voyageur`
--

CREATE TABLE `voyageur` (
  `IdVoy` int(11) NOT NULL,
  `NomVoy` varchar(30) NOT NULL,
  `EmailVoy` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `voyageur`
--

INSERT INTO `voyageur` (`IdVoy`, `NomVoy`, `EmailVoy`) VALUES
(1, 'Amira Ben Youssef', 'amira.by@gmail.com'),
(2, 'Hamdi Bouazizi', 'hamdi.bouazizi@gmail.com'),
(3, 'Leila Triki', 'leila.triki@yahoo.com');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `conducteur`
--
ALTER TABLE `conducteur`
  ADD PRIMARY KEY (`IdCond`),
  ADD KEY `IdVoiture` (`IdVoiture`);

--
-- Index pour la table `trajet`
--
ALTER TABLE `trajet`
  ADD PRIMARY KEY (`IdTraj`),
  ADD KEY `IdCond` (`IdCond`);

--
-- Index pour la table `voiture`
--
ALTER TABLE `voiture`
  ADD PRIMARY KEY (`IdVoiture`);

--
-- Index pour la table `voyageur`
--
ALTER TABLE `voyageur`
  ADD PRIMARY KEY (`IdVoy`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `trajet`
--
ALTER TABLE `trajet`
  MODIFY `IdTraj` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `trajet`
--
ALTER TABLE `trajet`
  ADD CONSTRAINT `trajet_ibfk_1` FOREIGN KEY (`IdCond`) REFERENCES `conducteur` (`IdCond`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
