
SELECT * FROM siatema_segumiento_reticula_alumnos.vw_reticula_alumnos_academico;

create database Siatema_Segumiento_Reticula_Alumnos;

use Siatema_Segumiento_Reticula_Alumnos;

CREATE TABLE Usuarios(
	Tipo_Usuario varchar(13) NOT NULL,
	Usuario varchar(50) NOT NULL,
	Contraseña varchar(50) NOT NULL,
	Carrera varchar(30) NOT NULL
);

CREATE TABLE vw_reticula_alumnos_academico(
	matricula char(9) NOT NULL,
	ape_materno varchar(15) NULL,
	nombre varchar(60) NULL,
	ape_paterno varchar(15) NULL,
	sexo char(1) NULL,
	car_Clave tinyint NULL,
	pes_Clave varchar(2) NULL,
	estatus_alu char(2) NULL,
	sem_actual_alu tinyint NULL,
	periodo_ingreso tinyint NULL,
	estaInscrito char(1) NULL,
	anio_ingreso char(4) NULL,
	moe_Clave tinyint NULL,
	plan_clave_oficial varchar(15) NOT NULL,
	plan_creditos smallint NULL,
	plan_estatus varchar(15) NULL,
	plan_modeducativo tinyint NULL,
	carrera_nombre nvarchar(50) NOT NULL,
	carrera_nomcorto nvarchar(50) NOT NULL,
	especialidad_clave_oficial char(20) NULL,
	especialidad_nombre varchar(40) NULL,
	especialidad_creditos smallint NULL,
	
    pes_credtsmin tinyint NULL ,
    pes_credtsmax tinyint NULL,
    per_Clave_BajaTem varchar(10)null,
    alu_AnioBajaTem char(4)null,
    per_Clave_Termin varchar(10)null,
    alu_AnioTermin char(4) null
  );
 
CREATE TABLE vw_reticula_cardex(
	matricula char(9) NOT NULL,
	ret_Clave int NULL,
	calif smallint NULL,
	opcion_acreditacion tinyint NULL,
	semestre_primera tinyint NULL,
	periodo_primera tinyint NULL,
	anio_primera smallint NULL,
	semestre_segunda tinyint NULL,
	periodo_segunda tinyint NULL,
	anio_segunda smallint NULL,
	anio_tercera smallint NULL,
	periodo_tercera tinyint NULL,
	semestre_tercera tinyint NULL,
	fecha_exaespecial DATETIME NULL
);

CREATE TABLE vw_reticula_materias(
	ret_Clave int NOT NULL,
	clave_interna varchar(10) NULL,
	nombre_corto varchar(15) NULL,
	clave_oficial char(7) NULL,
	creditos_materia tinyint NULL,
	prerequisitos_materia varchar(12) NULL,
	semestre_requerido tinyint NULL,
	hras_practica tinyint NULL,
	hras_teorica tinyint NULL,
	reticula_linea tinyint NULL,
	reticula_columna tinyint NULL,
	moe_Clave tinyint NULL,
	esExtraescolar bit NULL,
	pes_Clave varchar(2) NULL
) ;
CREATE TABLE vw_reticula_periodos(
	per_Clave tinyint NOT NULL,
	periodo varchar(10) NULL
) ;


