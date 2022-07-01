-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='TRADITIONAL,ALLOW_INVALID_DATES';

-- -----------------------------------------------------
-- Schema tray-acad
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema tray-acad
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `tray-acad` DEFAULT CHARACTER SET utf8 ;
USE `tray-acad` ;

-- -----------------------------------------------------
-- Table `tray-acad`.`usuarios`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `tray-acad`.`usuarios` (
  `id` BIGINT(20) NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(45) NOT NULL,
  `password` VARCHAR(42) NOT NULL,
  `rol` VARCHAR(15) NOT NULL,
  PRIMARY KEY (`id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = latin1;


-- -----------------------------------------------------
-- Table `tray-acad`.`vw_reticula_alumnos_academico`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `tray-acad`.`vw_reticula_alumnos_academico` (
  `matricula` CHAR(9) NOT NULL,
  `ape_materno` VARCHAR(15) NULL DEFAULT NULL,
  `nombre` VARCHAR(60) NULL DEFAULT NULL,
  `ape_paterno` VARCHAR(15) NULL DEFAULT NULL,
  `sexo` CHAR(1) NULL DEFAULT NULL,
  `car_Clave` TINYINT(4) NULL DEFAULT NULL,
  `pes_Clave` VARCHAR(2) NULL DEFAULT NULL,
  `estatus_alu` CHAR(2) NULL DEFAULT NULL,
  `sem_actual_alu` TINYINT(4) NULL DEFAULT NULL,
  `periodo_ingreso` TINYINT(4) NULL DEFAULT NULL,
  `estaInscrito` CHAR(1) NULL DEFAULT NULL,
  `anio_ingreso` CHAR(4) NULL DEFAULT NULL,
  `moe_Clave` TINYINT(4) NULL DEFAULT NULL,
  `plan_clave_oficial` VARCHAR(15) NOT NULL,
  `plan_creditos` SMALLINT(6) NULL DEFAULT NULL,
  `plan_estatus` VARCHAR(15) NULL DEFAULT NULL,
  `plan_modeducativo` TINYINT(4) NULL DEFAULT NULL,
  `carrera_nombre` VARCHAR(50) CHARACTER SET 'utf8' NOT NULL,
  `carrera_nomcorto` VARCHAR(50) CHARACTER SET 'utf8' NOT NULL,
  `especialidad_clave_oficial` CHAR(20) NULL DEFAULT NULL,
  `especialidad_nombre` VARCHAR(40) NULL DEFAULT NULL,
  `especialidad_creditos` SMALLINT(6) NULL DEFAULT NULL,
  `pes_credtsmin` TINYINT(4) NULL DEFAULT NULL,
  `pes_credtsmax` TINYINT(4) NULL DEFAULT NULL,
  `per_Clave_BajaTem` VARCHAR(10) NULL DEFAULT NULL,
  `alu_AnioBajaTem` CHAR(4) NULL DEFAULT NULL,
  `per_Clave_Termin` VARCHAR(10) NULL DEFAULT NULL,
  `alu_AnioTermin` CHAR(4) NULL DEFAULT NULL)
ENGINE = InnoDB
DEFAULT CHARACTER SET = latin1;


-- -----------------------------------------------------
-- Table `tray-acad`.`vw_reticula_cardex`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `tray-acad`.`vw_reticula_cardex` (
  `matricula` CHAR(9) NOT NULL,
  `ret_Clave` INT(11) NULL DEFAULT NULL,
  `calif` SMALLINT(6) NULL DEFAULT NULL,
  `opcion_acreditacion` TINYINT(4) NULL DEFAULT NULL,
  `semestre_primera` TINYINT(4) NULL DEFAULT NULL,
  `periodo_primera` TINYINT(4) NULL DEFAULT NULL,
  `anio_primera` SMALLINT(6) NULL DEFAULT NULL,
  `semestre_segunda` TINYINT(4) NULL DEFAULT NULL,
  `periodo_segunda` TINYINT(4) NULL DEFAULT NULL,
  `anio_segunda` SMALLINT(6) NULL DEFAULT NULL,
  `anio_tercera` SMALLINT(6) NULL DEFAULT NULL,
  `periodo_tercera` TINYINT(4) NULL DEFAULT NULL,
  `semestre_tercera` TINYINT(4) NULL DEFAULT NULL,
  `fecha_exaespecial` DATETIME NULL DEFAULT NULL)
ENGINE = InnoDB
DEFAULT CHARACTER SET = latin1;


-- -----------------------------------------------------
-- Table `tray-acad`.`vw_reticula_materias`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `tray-acad`.`vw_reticula_materias` (
  `ret_Clave` INT(11) NOT NULL,
  `clave_interna` VARCHAR(10) NULL DEFAULT NULL,
  `nombre_corto` VARCHAR(15) NULL DEFAULT NULL,
  `clave_oficial` CHAR(7) NULL DEFAULT NULL,
  `creditos_materia` TINYINT(4) NULL DEFAULT NULL,
  `prerequisitos_materia` VARCHAR(12) NULL DEFAULT NULL,
  `semestre_requerido` TINYINT(4) NULL DEFAULT NULL,
  `hras_practica` TINYINT(4) NULL DEFAULT NULL,
  `hras_teorica` TINYINT(4) NULL DEFAULT NULL,
  `reticula_linea` TINYINT(4) NULL DEFAULT NULL,
  `reticula_columna` TINYINT(4) NULL DEFAULT NULL,
  `moe_Clave` TINYINT(4) NULL DEFAULT NULL,
  `esExtraescolar` BIT(1) NULL DEFAULT NULL,
  `pes_Clave` VARCHAR(2) NULL DEFAULT NULL)
ENGINE = InnoDB
DEFAULT CHARACTER SET = latin1;


-- -----------------------------------------------------
-- Table `tray-acad`.`vw_reticula_periodos`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `tray-acad`.`vw_reticula_periodos` (
  `per_Clave` TINYINT(4) NOT NULL,
  `periodo` VARCHAR(10) NULL DEFAULT NULL)
ENGINE = InnoDB
DEFAULT CHARACTER SET = latin1;

USE `tray-acad` ;

-- -----------------------------------------------------
-- procedure Asignaturas_aprobadas
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Asignaturas_aprobadas`(IN Martricula varchar (9))
BEGIN
select COUNT(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and creditos_materia > 0 and k.matricula=Martricula and calif >= 70;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Asignaturas_cursadas
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Asignaturas_cursadas`(IN Martricula varchar (9))
BEGIN
select COUNT(m.creditos_materia) as "Asignaturas cursadas"
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and creditos_materia > 0 and k.matricula=Martricula;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Asignaturas_reprobadas
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Asignaturas_reprobadas`(IN Martricula varchar (9))
BEGIN
select COUNT(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and creditos_materia > 0 and k.matricula=Martricula and calif < 70;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Creditos_Faltantes
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Creditos_Faltantes`(IN Martricula varchar (9))
BEGIN
select 260- SUM(m.creditos_materia) as "Creditos faltantes"
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and k.matricula=Martricula;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Creditos_aprobados
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Creditos_aprobados`(IN Martricula varchar (9))
BEGIN
select SUM(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and k.matricula=Martricula;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Creditos_contabilizados
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Creditos_contabilizados`(IN Martricula varchar (9))
BEGIN
select semestre, sum(Crts) from(
select semestre_primera as semestre, SUM(m.creditos_materia) as Crts
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and k.matricula=Martricula and calif >= 70 and semestre_primera <= 13 and semestre_segunda is null
group by semestre_primera 
union all 
select semestre_segunda, SUM(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and  k.matricula=Martricula and calif >= 70 and semestre_segunda <= 13 and semestre_tercera is null 
group by semestre_segunda
union all
select semestre_tercera, SUM(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and k.matricula=Martricula and calif >= 70 and semestre_tercera <= 13
group by semestre_tercera)as a group by semestre order by semestre;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Creditos_contabilizados_Totales
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Creditos_contabilizados_Totales`(IN Martricula varchar (9))
BEGIN
select semestre, sum(Crts) from(
select semestre_primera as semestre, SUM(m.creditos_materia) as Crts
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and k.matricula=Martricula and semestre_primera <= 13
group by semestre_primera 
union all 
select semestre_segunda, SUM(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and  k.matricula=Martricula  and semestre_segunda <= 13 
group by semestre_segunda
union all
select semestre_tercera, SUM(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and k.matricula=Martricula and semestre_tercera <= 13
group by semestre_tercera)as a group by semestre order by semestre;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Creditos_primera
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Creditos_primera`(IN Martricula varchar (9))
BEGIN
select semestre_primera, SUM(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and k.matricula=Martricula and calif >= 70 and semestre_primera < 13 and semestre_segunda is null
group by semestre_primera;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Creditos_segunda
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Creditos_segunda`(IN Martricula varchar (9))
BEGIN
select semestre_segunda, SUM(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and k.matricula=Martricula and calif >= 70 and semestre_segunda < 13 and semestre_tercera is null 
group by semestre_segunda;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Creditos_tercera
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Creditos_tercera`(IN Martricula varchar (9))
BEGIN
select semestre_tercera, SUM(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and k.matricula=Martricula and calif >= 70 and semestre_tercera < 13
group by semestre_tercera;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure CursosDelSemestre
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `CursosDelSemestre`(IN Martricula varchar (9))
BEGIN
select Semestre1,Semestre2,Semestre3,Semestre4,Semestre5,Semestre6,Semestre7,Semestre8,Semestre9,Semestre10,Semestre11,Semestre12,Semestre13 from(
select count(semestre_primera)as Semestre1 from(
select o.semestre_primera from vw_reticula_cardex o  where matricula=Martricula
union all
select  o.semestre_segunda from vw_reticula_cardex o  where matricula=Martricula
union all
select o.semestre_tercera from vw_reticula_cardex o  where matricula=Martricula
)as contar where semestre_primera="1")as a 
inner join
(
select count(semestre_primera)as Semestre2 from(
select o.semestre_primera from vw_reticula_cardex o  where matricula=Martricula
union all
select  o.semestre_segunda from vw_reticula_cardex o  where matricula=Martricula
union all
select o.semestre_tercera from vw_reticula_cardex o  where matricula=Martricula
)as contar where semestre_primera="2")as b
inner join
(
select count(semestre_primera)as Semestre3 from(
select o.semestre_primera from vw_reticula_cardex o  where matricula=Martricula
union all
select  o.semestre_segunda from vw_reticula_cardex o  where matricula=Martricula
union all
select o.semestre_tercera from vw_reticula_cardex o  where matricula=Martricula
)as contar where semestre_primera="3")as c
inner join
(
select count(semestre_primera)as Semestre4 from(
select o.semestre_primera from vw_reticula_cardex o  where matricula=Martricula
union all
select  o.semestre_segunda from vw_reticula_cardex o  where matricula=Martricula
union all
select o.semestre_tercera from vw_reticula_cardex o  where matricula=Martricula
)as contar where semestre_primera="4")as d
inner join
(
select count(semestre_primera)as Semestre5 from(
select o.semestre_primera from vw_reticula_cardex o  where matricula=Martricula
union all
select  o.semestre_segunda from vw_reticula_cardex o  where matricula=Martricula
union all
select o.semestre_tercera from vw_reticula_cardex o  where matricula=Martricula
)as contar where semestre_primera="5")as e
inner join
(
select count(semestre_primera)as Semestre6 from(
select o.semestre_primera from vw_reticula_cardex o  where matricula=Martricula
union all
select  o.semestre_segunda from vw_reticula_cardex o  where matricula=Martricula
union all
select o.semestre_tercera from vw_reticula_cardex o  where matricula=Martricula
)as contar where semestre_primera="6")as f
inner join
(
select count(semestre_primera)as Semestre7 from(
select o.semestre_primera from vw_reticula_cardex o  where matricula=Martricula
union all
select  o.semestre_segunda from vw_reticula_cardex o  where matricula=Martricula
union all
select o.semestre_tercera from vw_reticula_cardex o  where matricula=Martricula
)as contar where semestre_primera="7")as g
inner join
(
select count(semestre_primera)as Semestre8 from(
select o.semestre_primera from vw_reticula_cardex o  where matricula=Martricula
union all
select  o.semestre_segunda from vw_reticula_cardex o  where matricula=Martricula
union all
select o.semestre_tercera from vw_reticula_cardex o  where matricula=Martricula
)as contar where semestre_primera="8")as h
inner join
(
select count(semestre_primera)as Semestre9 from(
select o.semestre_primera from vw_reticula_cardex o  where matricula=Martricula
union all
select  o.semestre_segunda from vw_reticula_cardex o  where matricula=Martricula
union all
select o.semestre_tercera from vw_reticula_cardex o  where matricula=Martricula
)as contar where semestre_primera="9")as i
inner join
(
select count(semestre_primera)as Semestre10 from(
select o.semestre_primera from vw_reticula_cardex o  where matricula=Martricula
union all
select  o.semestre_segunda from vw_reticula_cardex o  where matricula=Martricula
union all
select o.semestre_tercera from vw_reticula_cardex o  where matricula=Martricula
)as contar where semestre_primera="10")as j
inner join
(
select count(semestre_primera)as Semestre11 from(
select o.semestre_primera from vw_reticula_cardex o  where matricula=Martricula
union all
select  o.semestre_segunda from vw_reticula_cardex o  where matricula=Martricula
union all
select o.semestre_tercera from vw_reticula_cardex o  where matricula=Martricula
)as contar where semestre_primera="11")as k
inner join
(
select count(semestre_primera)as Semestre12 from(
select o.semestre_primera from vw_reticula_cardex o  where matricula=Martricula
union all
select  o.semestre_segunda from vw_reticula_cardex o  where matricula=Martricula
union all
select o.semestre_tercera from vw_reticula_cardex o  where matricula=Martricula
)as contar where semestre_primera="12")as l
inner join
(
select count(semestre_primera)as Semestre13 from(
select o.semestre_primera from vw_reticula_cardex o  where matricula=Martricula
union all
select  o.semestre_segunda from vw_reticula_cardex o  where matricula=Martricula
union all
select o.semestre_tercera from vw_reticula_cardex o  where matricula=Martricula
)as contar where semestre_primera="13")as m;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Cursos_aprobados
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Cursos_aprobados`(IN Martricula varchar (9))
BEGIN
select COUNT(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and creditos_materia = 0 and k.matricula=Martricula and calif >= 70;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Cursos_cursados
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Cursos_cursados`(IN Martricula varchar (9))
BEGIN
select COUNT(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and creditos_materia = 0 and k.matricula=Martricula;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Cursos_reprobados
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Cursos_reprobados`(IN Martricula varchar (9))
BEGIN
select COUNT(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and creditos_materia = 0 and k.matricula=Martricula and calif < 70;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Escpeciales_acumuladas
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Escpeciales_acumuladas`(IN Martricula varchar (9))
BEGIN
SELECT COUNT(calif) as 'Cursos Especiales Acumulados'
FROM vw_reticula_cardex
where matricula = Martricula and
((calif < 70 and semestre_segunda is not null) or (semestre_tercera is not null));
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Especiales_pendientes
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Especiales_pendientes`(IN Martricula varchar (9))
BEGIN
SELECT COUNT(calif) as 'Cursos Especiales Pendientes'
FROM vw_reticula_cardex
where matricula = Martricula and calif < 70 and semestre_segunda is not null and semestre_tercera is null;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure MateriasAprobadas
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `MateriasAprobadas`(IN Martricula varchar (9))
BEGIN

select semestre_primera ,sum(primera) from(
select semestre_primera, count(semestre_primera) primera
from vw_reticula_cardex
where matricula = Martricula and semestre_primera <= 13 and semestre_segunda is null and calif >= 70
group by semestre_primera
union all
select semestre_segunda, count(semestre_segunda) primera
from vw_reticula_cardex
where matricula = Martricula and semestre_segunda <= 13 and semestre_tercera is null and calif >= 70
group by semestre_segunda
union all
select semestre_tercera, count(semestre_tercera) primera
from vw_reticula_cardex
where matricula = Martricula and semestre_tercera <= 13 and calif >= 70
group by semestre_tercera
)as a group by semestre_primera order by semestre_primera;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Materias_primera
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Materias_primera`(IN Martricula varchar (9))
BEGIN
   select semestre_primera, count(semestre_primera) primera
from vw_reticula_cardex
where matricula = Martricula and semestre_primera <=  13 
group by semestre_primera;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Materias_primera_pasadas
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Materias_primera_pasadas`(IN Martricula varchar (9))
BEGIN
select semestre_primera, count(semestre_primera) primera
from vw_reticula_cardex
where matricula = Martricula and semestre_primera < 13 and semestre_segunda is null and calif >= 70
group by semestre_primera;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Materias_primera_reprobadas
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Materias_primera_reprobadas`(IN Martricula varchar (9))
BEGIN
select semestre_primera, count(semestre_primera) primera
from vw_reticula_cardex
where matricula = Martricula and semestre_primera < 13 and ((semestre_segunda is not null) or (semestre_segunda is null and calif < 70))
group by semestre_primera;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Materias_reticula
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Materias_reticula`(IN Martricula varchar (9))
BEGIN
SELECT a.PES_CLAVE,a.semestre_requerido, SUM(a.CREDITOS_MATERIA)as Creditos FROM vw_reticula_materias a
  inner join vw_reticula_alumnos_academico p
   WHERE a.PES_CLAVE=p.pes_Clave and matricula=Martricula and (a.moe_Clave = 0 or a.moe_Clave = p.moe_Clave)  
  GROUP BY PES_CLAVE, semestre_requerido;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Materias_segunda
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Materias_segunda`(IN Martricula varchar (9))
BEGIN
select semestre_segunda, count(semestre_segunda) segunda
from vw_reticula_cardex
where matricula = Martricula and semestre_segunda <=  13 
group by semestre_segunda;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Materias_segunda_pasadas
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Materias_segunda_pasadas`(IN Martricula varchar (9))
BEGIN
select semestre_segunda, count(semestre_segunda) segunda
from vw_reticula_cardex
where matricula = Martricula and semestre_segunda <= 13 and semestre_tercera is null and calif >= 70
group by semestre_segunda;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Materias_segunda_reprobadas
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Materias_segunda_reprobadas`(IN Martricula varchar (9))
BEGIN
 select semestre_segunda, count(semestre_segunda) segunda
from vw_reticula_cardex
where matricula = Martricula and semestre_segunda <= 13 and ((semestre_tercera is not null) or (semestre_tercera is null and calif < 70))
group by semestre_segunda;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Materias_tercera
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Materias_tercera`(IN Martricula varchar (9))
BEGIN
select semestre_tercera, count(semestre_tercera) tercera
from vw_reticula_cardex
where matricula = Martricula and semestre_tercera <=  13 
group by semestre_tercera;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Materias_tercera_pasadas
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Materias_tercera_pasadas`(IN Martricula varchar (9))
BEGIN
 select semestre_tercera, count(semestre_tercera) tercera
from vw_reticula_cardex
where matricula = Martricula and semestre_tercera <= 13 and calif >= 70
group by semestre_tercera;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Materias_tercera_reprobadas
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Materias_tercera_reprobadas`(IN Martricula varchar (9))
BEGIN
 select semestre_tercera, count(semestre_tercera) tercera
from vw_reticula_cardex
where matricula = Martricula and semestre_tercera <= 13 and calif < 70
group by semestre_tercera;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Materias_totales
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Materias_totales`(IN Martricula varchar (9))
BEGIN
select COUNT(calif) Cursos from vw_reticula_cardex
where matricula = Martricula;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure PromedioMateria
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `PromedioMateria`(IN Martricula varchar (9))
BEGIN
select semestre_primera, SUM(cal1)as cal1 from(
select semestre_primera, SUM(calif)as cal1
from vw_reticula_cardex
where matricula = Martricula and semestre_primera <= 13 and semestre_segunda is null
group by semestre_primera
union all
select semestre_segunda, SUM(calif)as cal1
from vw_reticula_cardex
where matricula = Martricula and semestre_segunda <= 13 and semestre_tercera is null
group by semestre_segunda
union all
select semestre_tercera, SUM(calif)as cal1
from vw_reticula_cardex
where matricula = Martricula and semestre_tercera <= 13
group by semestre_tercera)as a group by semestre_primera order by semestre_primera;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Promedio_primera
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Promedio_primera`(IN Martricula varchar (9))
BEGIN
select semestre_primera, SUM(calif)
from vw_reticula_cardex
where matricula = Martricula and semestre_primera <= 13 and semestre_segunda is null
group by semestre_primera;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Promedio_segunda
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Promedio_segunda`(IN Martricula varchar (9))
BEGIN
select semestre_segunda, SUM(calif)
from vw_reticula_cardex
where matricula = Martricula and semestre_segunda <= 13 and semestre_tercera is null
group by semestre_segunda;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Promedio_tercera
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Promedio_tercera`(IN Martricula varchar (9))
BEGIN
select semestre_tercera, SUM(calif)
from vw_reticula_cardex
where matricula = Martricula and semestre_tercera <=  13 
group by semestre_tercera;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Repeticion_acumuladas
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Repeticion_acumuladas`(IN Martricula varchar (9))
BEGIN
SELECT COUNT(calif) as 'Cursos Repeticion Acumulados'
FROM vw_reticula_cardex
where matricula = Martricula and
((calif < 70 and semestre_segunda is null) or (semestre_segunda is not null and semestre_tercera is null and calif >= 70));
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure Repeticion_pendientes
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `Repeticion_pendientes`(IN Martricula varchar (9))
BEGIN
SELECT COUNT(calif) as 'Cursos Repeticion Pendientes'
FROM vw_reticula_cardex
where matricula = Martricula and calif < 70 and semestre_segunda is null;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure getEstado
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `getEstado`(IN Martricula varchar (9))
BEGIN
select
 CASE 
   WHEN estaInscrito = 's'
               THEN 'SI'
   WHEN estaInscrito = 'n'
               THEN 'NO'
END as Incrito,
CASE 
   WHEN periodo_ingreso = '1'
               THEN 'AGO-DIC'
   WHEN periodo_ingreso = '2'
               THEN 'ENE-JUN'
   WHEN periodo_ingreso = '3'
               THEN 'VERANO'
   WHEN periodo_ingreso = '4'
               THEN 'INVIERNO'
END as Periodo,
anio_ingreso, sem_actual_alu
from vw_reticula_alumnos_academico
where matricula = Martricula;
END$$

DELIMITER ;

-- -----------------------------------------------------
-- procedure kardex_alumno
-- -----------------------------------------------------

DELIMITER $$
USE `tray-acad`$$
CREATE DEFINER=`root`@`localhost` PROCEDURE `kardex_alumno`(IN Martricula varchar (9))
BEGIN
select
  m.clave_interna as 'Cve.', m.clave_oficial as 'Oficial', m.nombre_corto as 'Materia', m.creditos_materia as 'Cdts', k.calif as 'Calif.',
CASE 
   WHEN opcion_acreditacion = '1'
               THEN 'Ordinario'
   WHEN opcion_acreditacion = '2'
               THEN 'Ord. Complemento'
   WHEN opcion_acreditacion = '3'
               THEN 'Repeticion'
   WHEN opcion_acreditacion = '4'
               THEN 'Rep. Complemento'
   WHEN opcion_acreditacion = '5'
               THEN 'Especial'
END 
as "Acreditacion",
k.semestre_primera 'Sem. 1era',
CASE 
   WHEN periodo_primera = '1'
               THEN 'AGO-DIC'
   WHEN periodo_primera = '2'
               THEN 'ENE-JUN'
   WHEN periodo_primera = '3'
               THEN 'VERANO'
   WHEN periodo_primera = '4'
               THEN 'INVIERNO'
END as Periodo1,
k.anio_primera 'Año',
k.semestre_segunda 'Sem. 2da',
CASE 
   WHEN periodo_segunda = '1'
               THEN 'AGO-DIC'
   WHEN periodo_segunda = '2'
               THEN 'ENE-JUN'
   WHEN periodo_segunda = '3'
               THEN 'VERANO'
   WHEN periodo_segunda = '4'
               THEN 'INVIERNO'
END as Periodo2,
k.anio_segunda 'Año',
k.semestre_tercera 'Sem. 3era',
CASE 
   WHEN periodo_tercera = '1'
               THEN 'AGO-DIC'
   WHEN periodo_tercera = '2'
               THEN 'ENE-JUN'
   WHEN periodo_tercera = '3'
               THEN 'VERANO'
   WHEN periodo_tercera = '4'
               THEN 'INVIERNO'
END as Periodo3,
k.anio_tercera 'Año'
from vw_reticula_cardex k join vw_reticula_materias m
on (k.ret_Clave = m.ret_Clave and k.matricula = Martricula)
ORDER BY clave_interna;
END$$

DELIMITER ;

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
