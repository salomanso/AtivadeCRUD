-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema restaurante
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema restaurante
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `restaurante` DEFAULT CHARACTER SET utf8 ;
USE `restaurante` ;

-- -----------------------------------------------------
-- Table `restaurante`.`cliente`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `restaurante`.`cliente` (
  `idcliente` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(50) NOT NULL,
  `telefone` VARCHAR(14) NOT NULL,
  `endereco` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`idcliente`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `restaurante`.`entregador`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `restaurante`.`entregador` (
  `identregador` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(45) NOT NULL,
  `placaVeiculo` VARCHAR(10) NOT NULL,
  `tipoVeiculo` VARCHAR(15) NOT NULL,
  `telefone` VARCHAR(14) NOT NULL,
  PRIMARY KEY (`identregador`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `restaurante`.`pedido`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `restaurante`.`pedido` (
  `idpedido` INT NOT NULL AUTO_INCREMENT,
  `dataPedido` DATE NOT NULL,
  `status` VARCHAR(12) NOT NULL,
  `valorTotal` FLOAT NOT NULL,
  `idcliente` INT NOT NULL,
  `identregador` INT NOT NULL,
  PRIMARY KEY (`idpedido`),
  INDEX `fk_pedido_cliente_idx` (`idcliente` ASC) VISIBLE,
  INDEX `fk_pedido_entregador1_idx` (`identregador` ASC) VISIBLE,
  CONSTRAINT `fk_pedido_cliente`
    FOREIGN KEY (`idcliente`)
    REFERENCES `restaurante`.`cliente` (`idcliente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_pedido_entregador1`
    FOREIGN KEY (`identregador`)
    REFERENCES `restaurante`.`entregador` (`identregador`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `restaurante`.`item`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `restaurante`.`item` (
  `iditem` INT NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(45) NULL,
  `descricao` VARCHAR(45) NULL,
  `valor` FLOAT NOT NULL,
  PRIMARY KEY (`iditem`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `restaurante`.`item_has_pedido`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `restaurante`.`item_has_pedido` (
  `iditem` INT NOT NULL,
  `idpedido` INT NOT NULL,
  PRIMARY KEY (`iditem`, `idpedido`),
  INDEX `fk_item_has_pedido_pedido1_idx` (`idpedido` ASC) VISIBLE,
  INDEX `fk_item_has_pedido_item1_idx` (`iditem` ASC) VISIBLE,
  CONSTRAINT `fk_item_has_pedido_item1`
    FOREIGN KEY (`iditem`)
    REFERENCES `restaurante`.`item` (`iditem`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_item_has_pedido_pedido1`
    FOREIGN KEY (`idpedido`)
    REFERENCES `restaurante`.`pedido` (`idpedido`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
