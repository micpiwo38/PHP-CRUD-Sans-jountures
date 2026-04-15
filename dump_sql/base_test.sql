-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : mer. 21 jan. 2026 à 14:39
-- Version du serveur : 9.1.0
-- Version de PHP : 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `base_test`
--

-- --------------------------------------------------------

--
-- Structure de la table `categories`
--

DROP TABLE IF EXISTS `categories`;
CREATE TABLE IF NOT EXISTS `categories` (
  `categorie_id` int NOT NULL AUTO_INCREMENT,
  `categorie_nom` varchar(255) NOT NULL,
  PRIMARY KEY (`categorie_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `categories`
--

INSERT INTO `categories` (`categorie_id`, `categorie_nom`) VALUES
(1, 'Livres'),
(2, 'Informatiques'),
(3, 'Jeux Vidéo'),
(4, 'Electro-menager'),
(5, 'Mode'),
(6, 'Jardin');

-- --------------------------------------------------------

--
-- Structure de la table `images`
--

DROP TABLE IF EXISTS `images`;
CREATE TABLE IF NOT EXISTS `images` (
  `image_id` int NOT NULL AUTO_INCREMENT,
  `images_nom` varchar(255) NOT NULL,
  PRIMARY KEY (`image_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `images`
--

INSERT INTO `images` (`image_id`, `images_nom`) VALUES
(1, '../assets/images/php.jpg'),
(2, 'assets/images/img_693a9d046c7236.98520277.webp'),
(3, 'assets/images/img_693aa7c59f7e78.32502163.webp'),
(4, 'assets/images/img_693aa7f6984555.21651143.jpg'),
(5, 'assets/images/img_693b063f00b840.27014746.webp'),
(6, 'assets/images/img_69444050abc631.80656274.jpg');

-- --------------------------------------------------------

--
-- Structure de la table `produits`
--

DROP TABLE IF EXISTS `produits`;
CREATE TABLE IF NOT EXISTS `produits` (
  `id_produit` int NOT NULL AUTO_INCREMENT,
  `nom_produit` varchar(255) NOT NULL,
  `description_produit` text NOT NULL,
  `prix_produit` float NOT NULL,
  `produit_categorie` int NOT NULL,
  `produit_reference` int NOT NULL,
  PRIMARY KEY (`id_produit`),
  UNIQUE KEY `produit_reference` (`produit_reference`),
  KEY `produit_categorie` (`produit_categorie`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `produits`
--

INSERT INTO `produits` (`id_produit`, `nom_produit`, `description_produit`, `prix_produit`, `produit_categorie`, `produit_reference`) VALUES
(9, 'Produits 1', 'Description du produit', 785.25, 6, 2),
(18, 'Produit n°2', 'Description du Produit n°2', 523.25, 6, 4),
(19, 'Produit n°3', 'Description du Produit n°3', 1256.25, 1, 5);

-- --------------------------------------------------------

--
-- Structure de la table `produits_images`
--

DROP TABLE IF EXISTS `produits_images`;
CREATE TABLE IF NOT EXISTS `produits_images` (
  `produits_id` int NOT NULL,
  `image_id` int NOT NULL,
  PRIMARY KEY (`produits_id`,`image_id`),
  KEY `image_id` (`image_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Structure de la table `produit_reference`
--

DROP TABLE IF EXISTS `produit_reference`;
CREATE TABLE IF NOT EXISTS `produit_reference` (
  `reference_id` int NOT NULL AUTO_INCREMENT,
  `reference_nom` varchar(255) NOT NULL,
  PRIMARY KEY (`reference_id`,`reference_nom`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Structure de la table `produit_references`
--

DROP TABLE IF EXISTS `produit_references`;
CREATE TABLE IF NOT EXISTS `produit_references` (
  `reference_id` int NOT NULL AUTO_INCREMENT,
  `reference_nom` varchar(255) NOT NULL,
  PRIMARY KEY (`reference_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `produit_references`
--

INSERT INTO `produit_references` (`reference_id`, `reference_nom`) VALUES
(1, 'info-1'),
(2, 'Livre-001'),
(3, 'Infos-001'),
(4, 'JAR-001'),
(5, 'zdzdz');

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id_user` int NOT NULL AUTO_INCREMENT,
  `email_user` varchar(255) NOT NULL,
  `password_user` varchar(255) NOT NULL,
  `role_user` int NOT NULL,
  PRIMARY KEY (`id_user`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `produits`
--
ALTER TABLE `produits`
  ADD CONSTRAINT `fk_produit_categorie` FOREIGN KEY (`produit_categorie`) REFERENCES `categories` (`categorie_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `fk_produit_reference` FOREIGN KEY (`produit_reference`) REFERENCES `produit_references` (`reference_id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  ADD CONSTRAINT `fk_reference` FOREIGN KEY (`produit_reference`) REFERENCES `produit_references` (`reference_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `produits_images`
--
ALTER TABLE `produits_images`
  ADD CONSTRAINT `fk_pi_image` FOREIGN KEY (`image_id`) REFERENCES `images` (`image_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pi_produit` FOREIGN KEY (`produits_id`) REFERENCES `produits` (`id_produit`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `produit_reference`
--
ALTER TABLE `produit_reference`
  ADD CONSTRAINT `produit_reference_ibfk_1` FOREIGN KEY (`reference_id`) REFERENCES `produits` (`produit_reference`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
