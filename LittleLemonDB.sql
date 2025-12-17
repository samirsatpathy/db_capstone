-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema LittleLemonDB
-- -----------------------------------------------------
DROP SCHEMA IF EXISTS `LittleLemonDB` ;

-- -----------------------------------------------------
-- Schema LittleLemonDB
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `LittleLemonDB` DEFAULT CHARACTER SET utf8 ;
USE `LittleLemonDB` ;

-- -----------------------------------------------------
-- Table `LittleLemonDB`.`StaffDetails`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `LittleLemonDB`.`StaffDetails` ;

CREATE TABLE IF NOT EXISTS `LittleLemonDB`.`StaffDetails` (
  `staffId` INT NOT NULL,
  `name` VARCHAR(45) NULL,
  `phone` INT NULL,
  PRIMARY KEY (`staffId`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `LittleLemonDB`.`Orders`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `LittleLemonDB`.`Orders` ;

CREATE TABLE IF NOT EXISTS `LittleLemonDB`.`Orders` (
  `idOrders` INT NOT NULL,
  `OrderDate` DATETIME NULL,
  `TotalCost` INT NULL,
  `StaffiD` INT NULL,
  PRIMARY KEY (`idOrders`),
  INDEX `staffFk_idx` (`StaffiD` ASC) VISIBLE,
  CONSTRAINT `staffFk`
    FOREIGN KEY (`StaffiD`)
    REFERENCES `LittleLemonDB`.`StaffDetails` (`staffId`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `LittleLemonDB`.`CustomerDetails`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `LittleLemonDB`.`CustomerDetails` ;

CREATE TABLE IF NOT EXISTS `LittleLemonDB`.`CustomerDetails` (
  `customerID` INT NOT NULL,
  `CustomerName` VARCHAR(45) NULL,
  `PhoneNo` INT NULL,
  `email` VARCHAR(45) NULL,
  PRIMARY KEY (`customerID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `LittleLemonDB`.`Bookings`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `LittleLemonDB`.`Bookings` ;

CREATE TABLE IF NOT EXISTS `LittleLemonDB`.`Bookings` (
  `idBookings` INT NOT NULL,
  `bookingDate` DATETIME NULL,
  `tableNum` INT NULL,
  `OrderId` INT NULL,
  `customerid` INT NULL,
  PRIMARY KEY (`idBookings`),
  INDEX `orderFk_idx` (`OrderId` ASC) VISIBLE,
  INDEX `customerFK_idx` (`customerid` ASC) VISIBLE,
  CONSTRAINT `orderFk`
    FOREIGN KEY (`OrderId`)
    REFERENCES `LittleLemonDB`.`Orders` (`idOrders`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `customerFK`
    FOREIGN KEY (`customerid`)
    REFERENCES `LittleLemonDB`.`CustomerDetails` (`customerID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `LittleLemonDB`.`OrderDeliveryStatus`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `LittleLemonDB`.`OrderDeliveryStatus` ;

CREATE TABLE IF NOT EXISTS `LittleLemonDB`.`OrderDeliveryStatus` (
  `orderid` INT NOT NULL,
  `deliveryStatus` VARCHAR(45) NULL,
  `deliveryDate` DATETIME NULL,
  CONSTRAINT `orderFk`
    FOREIGN KEY (`orderid`)
    REFERENCES `LittleLemonDB`.`Orders` (`idOrders`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `LittleLemonDB`.`Menu`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `LittleLemonDB`.`Menu` ;

CREATE TABLE IF NOT EXISTS `LittleLemonDB`.`Menu` (
  `idItem` INT NOT NULL,
  `itemName` VARCHAR(45) NULL,
  `itemType` VARCHAR(45) NULL,
  `Price` INT NULL,
  PRIMARY KEY (`idItem`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `LittleLemonDB`.`OrderDetails`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `LittleLemonDB`.`OrderDetails` ;

CREATE TABLE IF NOT EXISTS `LittleLemonDB`.`OrderDetails` (
  `idOrder` INT NOT NULL,
  `Quantity` INT NULL,
  `idItem` INT NULL,
  INDEX `menuFk_idx` (`idItem` ASC) VISIBLE,
  INDEX `orderFk_idx` (`idOrder` ASC) VISIBLE,
  CONSTRAINT `menuFk`
    FOREIGN KEY (`idItem`)
    REFERENCES `LittleLemonDB`.`Menu` (`idItem`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `orderFk`
    FOREIGN KEY (`idOrder`)
    REFERENCES `LittleLemonDB`.`Orders` (`idOrders`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
