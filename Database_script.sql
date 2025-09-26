-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema sp2025bis698g8s
-- -----------------------------------------------------
DROP SCHEMA IF EXISTS `sp2025bis698g8s` ;

-- -----------------------------------------------------
-- Schema sp2025bis698g8s
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `sp2025bis698g8s` DEFAULT CHARACTER SET utf8mb4 ;
USE `sp2025bis698g8s` ;

-- -----------------------------------------------------
-- Table `sp2025bis698g8s`.`USER`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `sp2025bis698g8s`.`USER` ;

CREATE TABLE IF NOT EXISTS `sp2025bis698g8s`.`USER` (
  `UserID` INT(11) NOT NULL AUTO_INCREMENT,
  `FirstName` VARCHAR(50) NOT NULL,
  `LastName` VARCHAR(50) NOT NULL,
  `Email` VARCHAR(100) NOT NULL,
  `Password` VARCHAR(255) NOT NULL,
  `PhoneNumber` VARCHAR(20) NULL DEFAULT NULL,
  `Role` ENUM('admin', 'veterinarian', 'groomer', 'petowner') NOT NULL,
  PRIMARY KEY (`UserID`),
  UNIQUE INDEX `Email` (`Email` ASC) VISIBLE)
ENGINE = InnoDB
AUTO_INCREMENT = 2
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sp2025bis698g8s`.`ADMIN`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `sp2025bis698g8s`.`ADMIN` ;

CREATE TABLE IF NOT EXISTS `sp2025bis698g8s`.`ADMIN` (
  `AdminID` INT(11) NOT NULL AUTO_INCREMENT,
  `UserID` INT(11) NOT NULL,
  PRIMARY KEY (`AdminID`),
  INDEX `UserID` (`UserID` ASC) VISIBLE,
  CONSTRAINT `ADMIN_ibfk_1`
    FOREIGN KEY (`UserID`)
    REFERENCES `sp2025bis698g8s`.`USER` (`UserID`))
ENGINE = InnoDB
AUTO_INCREMENT = 2
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sp2025bis698g8s`.`PETOWNER`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `sp2025bis698g8s`.`PETOWNER` ;

CREATE TABLE IF NOT EXISTS `sp2025bis698g8s`.`PETOWNER` (
  `PetownerID` INT(11) NOT NULL AUTO_INCREMENT,
  `UserID` INT(11) NOT NULL,
  `Location` VARCHAR(100) NULL DEFAULT NULL,
  `Address` VARCHAR(255) NULL DEFAULT NULL,
  `City` VARCHAR(50) NULL DEFAULT NULL,
  `State` VARCHAR(50) NULL DEFAULT NULL,
  `ZipCode` VARCHAR(20) NULL DEFAULT NULL,
  `Subscription` ENUM('bronze', 'silver', 'gold') NULL DEFAULT 'bronze',
  PRIMARY KEY (`PetownerID`),
  INDEX `UserID` (`UserID` ASC) VISIBLE,
  CONSTRAINT `PETOWNER_ibfk_1`
    FOREIGN KEY (`UserID`)
    REFERENCES `sp2025bis698g8s`.`USER` (`UserID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sp2025bis698g8s`.`PET`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `sp2025bis698g8s`.`PET` ;

CREATE TABLE IF NOT EXISTS `sp2025bis698g8s`.`PET` (
  `PetID` INT(11) NOT NULL AUTO_INCREMENT,
  `PetownerID` INT(11) NOT NULL,
  `PetName` VARCHAR(50) NOT NULL,
  `Species` VARCHAR(50) NOT NULL,
  `Breed` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`PetID`),
  INDEX `PetownerID` (`PetownerID` ASC) VISIBLE,
  CONSTRAINT `PET_ibfk_1`
    FOREIGN KEY (`PetownerID`)
    REFERENCES `sp2025bis698g8s`.`PETOWNER` (`PetownerID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sp2025bis698g8s`.`SLOTAVAILABILITY`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `sp2025bis698g8s`.`SLOTAVAILABILITY` ;

CREATE TABLE IF NOT EXISTS `sp2025bis698g8s`.`SLOTAVAILABILITY` (
  `SlotID` INT(11) NOT NULL AUTO_INCREMENT,
  `SlotDate` DATE NOT NULL,
  `SlotTime` TIME NOT NULL,
  `SlotAvailabilityYN` TINYINT(1) NULL DEFAULT 1,
  PRIMARY KEY (`SlotID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sp2025bis698g8s`.`APPOINTMENT`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `sp2025bis698g8s`.`APPOINTMENT` ;

CREATE TABLE IF NOT EXISTS `sp2025bis698g8s`.`APPOINTMENT` (
  `AppointmentID` INT(11) NOT NULL AUTO_INCREMENT,
  `PetID` INT(11) NOT NULL,
  `SlotID` INT(11) NOT NULL,
  `ServiceID` INT(11) NOT NULL,
  `ServiceType` ENUM('vet', 'groomer') NOT NULL,
  `Status` ENUM('pending', 'confirmed', 'completed', 'cancelled') NULL DEFAULT 'pending',
  PRIMARY KEY (`AppointmentID`),
  INDEX `PetID` (`PetID` ASC) VISIBLE,
  INDEX `SlotID` (`SlotID` ASC) VISIBLE,
  CONSTRAINT `APPOINTMENT_ibfk_1`
    FOREIGN KEY (`PetID`)
    REFERENCES `sp2025bis698g8s`.`PET` (`PetID`),
  CONSTRAINT `APPOINTMENT_ibfk_2`
    FOREIGN KEY (`SlotID`)
    REFERENCES `sp2025bis698g8s`.`SLOTAVAILABILITY` (`SlotID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sp2025bis698g8s`.`GROOMER`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `sp2025bis698g8s`.`GROOMER` ;

CREATE TABLE IF NOT EXISTS `sp2025bis698g8s`.`GROOMER` (
  `GroomerID` INT(11) NOT NULL AUTO_INCREMENT,
  `UserID` INT(11) NOT NULL,
  `Specializations` VARCHAR(255) NULL DEFAULT NULL,
  `Experience` INT(11) NULL DEFAULT NULL,
  `Location` VARCHAR(100) NULL DEFAULT NULL,
  `Address` VARCHAR(255) NULL DEFAULT NULL,
  `City` VARCHAR(50) NULL DEFAULT NULL,
  `State` VARCHAR(50) NULL DEFAULT NULL,
  `ZipCode` VARCHAR(20) NULL DEFAULT NULL,
  PRIMARY KEY (`GroomerID`),
  INDEX `UserID` (`UserID` ASC) VISIBLE,
  CONSTRAINT `GROOMER_ibfk_1`
    FOREIGN KEY (`UserID`)
    REFERENCES `sp2025bis698g8s`.`USER` (`UserID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sp2025bis698g8s`.`GROOMERAVAILABILITY`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `sp2025bis698g8s`.`GROOMERAVAILABILITY` ;

CREATE TABLE IF NOT EXISTS `sp2025bis698g8s`.`GROOMERAVAILABILITY` (
  `GroomerAvailabilityID` INT(11) NOT NULL AUTO_INCREMENT,
  `GroomerID` INT(11) NOT NULL,
  `SlotID` INT(11) NOT NULL,
  PRIMARY KEY (`GroomerAvailabilityID`),
  INDEX `GroomerID` (`GroomerID` ASC) VISIBLE,
  INDEX `SlotID` (`SlotID` ASC) VISIBLE,
  CONSTRAINT `GROOMERAVAILABILITY_ibfk_1`
    FOREIGN KEY (`GroomerID`)
    REFERENCES `sp2025bis698g8s`.`GROOMER` (`GroomerID`),
  CONSTRAINT `GROOMERAVAILABILITY_ibfk_2`
    FOREIGN KEY (`SlotID`)
    REFERENCES `sp2025bis698g8s`.`SLOTAVAILABILITY` (`SlotID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sp2025bis698g8s`.`PETSTORE`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `sp2025bis698g8s`.`PETSTORE` ;

CREATE TABLE IF NOT EXISTS `sp2025bis698g8s`.`PETSTORE` (
  `StoreID` INT(11) NOT NULL AUTO_INCREMENT,
  `StoreName` VARCHAR(100) NOT NULL,
  `Address` VARCHAR(255) NULL DEFAULT NULL,
  `City` VARCHAR(50) NULL DEFAULT NULL,
  `State` VARCHAR(50) NULL DEFAULT NULL,
  `ZipCode` VARCHAR(20) NOT NULL,
  `PhoneNumber` VARCHAR(20) NULL DEFAULT NULL,
  `Email` VARCHAR(100) NULL DEFAULT NULL,
  `AdminID` INT(11) NOT NULL,
  PRIMARY KEY (`StoreID`),
  INDEX `AdminID` (`AdminID` ASC) VISIBLE,
  CONSTRAINT `PETSTORE_ibfk_1`
    FOREIGN KEY (`AdminID`)
    REFERENCES `sp2025bis698g8s`.`ADMIN` (`AdminID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sp2025bis698g8s`.`PETFOOD`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `sp2025bis698g8s`.`PETFOOD` ;

CREATE TABLE IF NOT EXISTS `sp2025bis698g8s`.`PETFOOD` (
  `PetFoodID` INT(11) NOT NULL AUTO_INCREMENT,
  `AdminID` INT(11) NOT NULL,
  `FoodType` VARCHAR(50) NOT NULL,
  `FoodName` VARCHAR(100) NOT NULL,
  `Quantity` INT(11) NOT NULL,
  `Price` DECIMAL(10,2) NOT NULL,
  `StoreID` INT(11) NULL DEFAULT NULL,
  PRIMARY KEY (`PetFoodID`),
  INDEX `AdminID` (`AdminID` ASC) VISIBLE,
  INDEX `StoreID` (`StoreID` ASC) VISIBLE,
  CONSTRAINT `PETFOOD_ibfk_1`
    FOREIGN KEY (`AdminID`)
    REFERENCES `sp2025bis698g8s`.`ADMIN` (`AdminID`),
  CONSTRAINT `PETFOOD_ibfk_2`
    FOREIGN KEY (`StoreID`)
    REFERENCES `sp2025bis698g8s`.`PETSTORE` (`StoreID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sp2025bis698g8s`.`ORDER`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `sp2025bis698g8s`.`ORDER` ;

CREATE TABLE IF NOT EXISTS `sp2025bis698g8s`.`ORDER` (
  `OrderID` INT(11) NOT NULL AUTO_INCREMENT,
  `PetFoodID` INT(11) NOT NULL,
  `PetownerID` INT(11) NOT NULL,
  `OrderDate` DATE NOT NULL,
  `Quantity` INT(11) NOT NULL,
  `TotalAmount` DECIMAL(10,2) NOT NULL,
  `OrderStatus` ENUM('pending', 'processing', 'completed', 'cancelled') NULL DEFAULT 'pending',
  PRIMARY KEY (`OrderID`),
  INDEX `PetFoodID` (`PetFoodID` ASC) VISIBLE,
  INDEX `PetownerID` (`PetownerID` ASC) VISIBLE,
  CONSTRAINT `ORDER_ibfk_1`
    FOREIGN KEY (`PetFoodID`)
    REFERENCES `sp2025bis698g8s`.`PETFOOD` (`PetFoodID`),
  CONSTRAINT `ORDER_ibfk_2`
    FOREIGN KEY (`PetownerID`)
    REFERENCES `sp2025bis698g8s`.`PETOWNER` (`PetownerID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sp2025bis698g8s`.`PAYMENT`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `sp2025bis698g8s`.`PAYMENT` ;

CREATE TABLE IF NOT EXISTS `sp2025bis698g8s`.`PAYMENT` (
  `PaymentID` INT(11) NOT NULL AUTO_INCREMENT,
  `Amount` DECIMAL(10,2) NOT NULL,
  `PaymentDate` DATE NOT NULL,
  `Status` ENUM('pending', 'completed', 'failed') NULL DEFAULT 'pending',
  `AppointmentID` INT(11) NULL DEFAULT NULL,
  PRIMARY KEY (`PaymentID`),
  INDEX `AppointmentID` (`AppointmentID` ASC) VISIBLE,
  CONSTRAINT `PAYMENT_ibfk_1`
    FOREIGN KEY (`AppointmentID`)
    REFERENCES `sp2025bis698g8s`.`APPOINTMENT` (`AppointmentID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sp2025bis698g8s`.`PETHEALTH`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `sp2025bis698g8s`.`PETHEALTH` ;

CREATE TABLE IF NOT EXISTS `sp2025bis698g8s`.`PETHEALTH` (
  `PetHealthID` INT(11) NOT NULL AUTO_INCREMENT,
  `PetID` INT(11) NOT NULL,
  `Symptoms` TEXT NULL DEFAULT NULL,
  PRIMARY KEY (`PetHealthID`),
  INDEX `PetID` (`PetID` ASC) VISIBLE,
  CONSTRAINT `PETHEALTH_ibfk_1`
    FOREIGN KEY (`PetID`)
    REFERENCES `sp2025bis698g8s`.`PET` (`PetID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sp2025bis698g8s`.`VETERINARIAN`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `sp2025bis698g8s`.`VETERINARIAN` ;

CREATE TABLE IF NOT EXISTS `sp2025bis698g8s`.`VETERINARIAN` (
  `VetID` INT(11) NOT NULL AUTO_INCREMENT,
  `UserID` INT(11) NOT NULL,
  `Certification` VARCHAR(100) NOT NULL,
  `Experience` INT(11) NULL DEFAULT NULL,
  `Location` VARCHAR(100) NULL DEFAULT NULL,
  `Address` VARCHAR(255) NULL DEFAULT NULL,
  `City` VARCHAR(50) NULL DEFAULT NULL,
  `State` VARCHAR(50) NULL DEFAULT NULL,
  `ZipCode` VARCHAR(20) NULL DEFAULT NULL,
  PRIMARY KEY (`VetID`),
  INDEX `UserID` (`UserID` ASC) VISIBLE,
  CONSTRAINT `VETERINARIAN_ibfk_1`
    FOREIGN KEY (`UserID`)
    REFERENCES `sp2025bis698g8s`.`USER` (`UserID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


-- -----------------------------------------------------
-- Table `sp2025bis698g8s`.`VETAVAILABILITY`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `sp2025bis698g8s`.`VETAVAILABILITY` ;

CREATE TABLE IF NOT EXISTS `sp2025bis698g8s`.`VETAVAILABILITY` (
  `VetAvailabilityID` INT(11) NOT NULL AUTO_INCREMENT,
  `VetID` INT(11) NOT NULL,
  `SlotID` INT(11) NOT NULL,
  PRIMARY KEY (`VetAvailabilityID`),
  INDEX `VetID` (`VetID` ASC) VISIBLE,
  INDEX `SlotID` (`SlotID` ASC) VISIBLE,
  CONSTRAINT `VETAVAILABILITY_ibfk_1`
    FOREIGN KEY (`VetID`)
    REFERENCES `sp2025bis698g8s`.`VETERINARIAN` (`VetID`),
  CONSTRAINT `VETAVAILABILITY_ibfk_2`
    FOREIGN KEY (`SlotID`)
    REFERENCES `sp2025bis698g8s`.`SLOTAVAILABILITY` (`SlotID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
