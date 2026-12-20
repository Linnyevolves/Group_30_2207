-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: campaign_management
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `budgets`
--

DROP TABLE IF EXISTS `budgets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `budgets` (
  `budgetID` int NOT NULL AUTO_INCREMENT,
  `campaignID` int NOT NULL,
  `budgetCategory` varchar(100) DEFAULT NULL,
  `allocatedAmount` decimal(12,2) NOT NULL,
  `spentAmount` decimal(12,2) DEFAULT '0.00',
  `currency` varchar(10) DEFAULT 'KES',
  `budgetDescription` text,
  `lastUpdated` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`budgetID`),
  KEY `campaignID` (`campaignID`),
  CONSTRAINT `budgets_ibfk_1` FOREIGN KEY (`campaignID`) REFERENCES `campaigns` (`campaignID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `campaign_results`
--

DROP TABLE IF EXISTS `campaign_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `campaign_results` (
  `resultID` int NOT NULL AUTO_INCREMENT,
  `campaignID` int NOT NULL,
  `targetAchieved` varchar(255) DEFAULT NULL,
  `totalParticipants` int DEFAULT '0',
  `totalEngagement` int DEFAULT '0',
  `leadsGenerated` int DEFAULT '0',
  `totalAmountSpent` decimal(12,2) DEFAULT '0.00',
  `resultSummary` text,
  `evaluationDate` date DEFAULT NULL,
  PRIMARY KEY (`resultID`),
  KEY `campaignID` (`campaignID`),
  CONSTRAINT `campaign_results_ibfk_1` FOREIGN KEY (`campaignID`) REFERENCES `campaigns` (`campaignID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `campaigns`
--

DROP TABLE IF EXISTS `campaigns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `campaigns` (
  `campaignID` int NOT NULL AUTO_INCREMENT,
  `campaignName` varchar(150) NOT NULL,
  `campaignDescription` text,
  `startDate` date NOT NULL,
  `endDate` date NOT NULL,
  `campaignStatus` enum('Planned','Ongoing','Completed','Cancelled') DEFAULT 'Planned',
  `createdBy` int NOT NULL,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`campaignID`),
  KEY `createdBy` (`createdBy`),
  CONSTRAINT `campaigns_ibfk_1` FOREIGN KEY (`createdBy`) REFERENCES `employees` (`employeeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `contributions`
--

DROP TABLE IF EXISTS `contributions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contributions` (
  `contributionID` int NOT NULL AUTO_INCREMENT,
  `campaignID` int NOT NULL,
  `contributorName` varchar(100) NOT NULL,
  `contributorType` varchar(50) DEFAULT NULL,
  `contributionType` enum('Volunteering','Talent','Promotion','Sponsorship','Community Support','Other') NOT NULL,
  `contributionDescription` text,
  `contributionDate` date DEFAULT NULL,
  PRIMARY KEY (`contributionID`),
  KEY `campaignID` (`campaignID`),
  CONSTRAINT `contributions_ibfk_1` FOREIGN KEY (`campaignID`) REFERENCES `campaigns` (`campaignID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `employeeID` int NOT NULL AUTO_INCREMENT,
  `employeeName` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `passwordHash` varchar(255) NOT NULL,
  `role` enum('Manager','Employee') NOT NULL,
  `assignedSection` varchar(100) DEFAULT NULL,
  `createdAt` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`employeeID`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `engagement`
--

DROP TABLE IF EXISTS `engagement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `engagement` (
  `engagementID` int NOT NULL AUTO_INCREMENT,
  `campaignID` int NOT NULL,
  `engagementType` enum('Online','Physical') NOT NULL,
  `participantGroup` enum('Fans','Team','Both') NOT NULL,
  `activityDescription` text,
  `engagementDate` date DEFAULT NULL,
  `engagementCount` int DEFAULT '0',
  PRIMARY KEY (`engagementID`),
  KEY `campaignID` (`campaignID`),
  CONSTRAINT `engagement_ibfk_1` FOREIGN KEY (`campaignID`) REFERENCES `campaigns` (`campaignID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `leads`
--

DROP TABLE IF EXISTS `leads`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `leads` (
  `leadID` int NOT NULL AUTO_INCREMENT,
  `campaignID` int NOT NULL,
  `leadName` varchar(100) DEFAULT NULL,
  `contactEmail` varchar(100) DEFAULT NULL,
  `contactPhone` varchar(30) DEFAULT NULL,
  `leadSource` varchar(100) DEFAULT NULL,
  `trendOrInterest` text,
  `leadStatus` enum('New','Contacted','Interested','Converted','Lost') DEFAULT 'New',
  `dateCreated` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`leadID`),
  KEY `campaignID` (`campaignID`),
  CONSTRAINT `leads_ibfk_1` FOREIGN KEY (`campaignID`) REFERENCES `campaigns` (`campaignID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `target_customers`
--

DROP TABLE IF EXISTS `target_customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `target_customers` (
  `targetID` int NOT NULL AUTO_INCREMENT,
  `campaignID` int NOT NULL,
  `targetAgeMinimum` int DEFAULT '15',
  `targetAgeMaximum` int DEFAULT NULL,
  `targetGender` varchar(30) DEFAULT NULL,
  `targetLocation` varchar(100) DEFAULT NULL,
  `targetInterests` text,
  `targetDescription` text,
  PRIMARY KEY (`targetID`),
  KEY `campaignID` (`campaignID`),
  CONSTRAINT `target_customers_ibfk_1` FOREIGN KEY (`campaignID`) REFERENCES `campaigns` (`campaignID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-21  1:12:22
