DELIMITER //
CREATE PROCEDURE kardex_alumno
(IN Martricula varchar (9))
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
END //
DELIMITER ;
CALL kardex_alumno('S16120249');



DELIMITER //
CREATE PROCEDURE getEstado
(IN Martricula varchar (9))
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
END //
DELIMITER ;
CALL getEstado('S16120249');



DELIMITER //
CREATE PROCEDURE Asignaturas_cursadas
(IN Martricula varchar (9))
BEGIN
select COUNT(m.creditos_materia) as "Asignaturas cursadas"
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and creditos_materia > 0 and k.matricula=Martricula;
END //
DELIMITER ;
CALL Asignaturas_cursadas('S16120249');



DELIMITER //
CREATE PROCEDURE Asignaturas_aprobadas
(IN Martricula varchar (9))
BEGIN
select COUNT(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and creditos_materia > 0 and k.matricula=Martricula and calif >= 70;
END //
DELIMITER ;
CALL Asignaturas_aprobadas('S16120249');



DELIMITER //
CREATE PROCEDURE Asignaturas_reprobadas
(IN Martricula varchar (9))
BEGIN
select COUNT(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and creditos_materia > 0 and k.matricula=Martricula and calif < 70;
END //
DELIMITER ;
CALL Asignaturas_reprobadas('S16120249');



DELIMITER //
CREATE PROCEDURE Creditos_aprobados
(IN Martricula varchar (9))
BEGIN
select SUM(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and k.matricula=Martricula;
END //
DELIMITER ;
CALL Creditos_aprobados('S16120249');



DELIMITER //
CREATE PROCEDURE Creditos_Faltantes
(IN Martricula varchar (9))
BEGIN
select 260- SUM(m.creditos_materia) as "Creditos faltantes"
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and k.matricula=Martricula;
END //
DELIMITER ;
CALL Creditos_Faltantes('S16120249');



DELIMITER //
CREATE PROCEDURE Cursos_cursados
(IN Martricula varchar (9))
BEGIN
select COUNT(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and creditos_materia = 0 and k.matricula=Martricula;
END //
DELIMITER ;
CALL Cursos_cursados('S16120249');



DELIMITER //
CREATE PROCEDURE Cursos_aprobados
(IN Martricula varchar (9))
BEGIN
select COUNT(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and creditos_materia = 0 and k.matricula=Martricula and calif >= 70;
END //
DELIMITER ;
CALL Cursos_aprobados('S16120249');



DELIMITER //
CREATE PROCEDURE Cursos_reprobados
(IN Martricula varchar (9))
BEGIN
select COUNT(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and creditos_materia = 0 and k.matricula=Martricula and calif < 70;
END //
DELIMITER ;
CALL Cursos_reprobados('S16120249');



DELIMITER //
CREATE PROCEDURE Materias_totales
(IN Martricula varchar (9))
BEGIN
select COUNT(calif) Cursos from vw_reticula_cardex
where matricula = Martricula;
END //
DELIMITER ;
CALL Materias_totales('S16120249');



DELIMITER //
CREATE PROCEDURE Repeticion_acumuladas
(IN Martricula varchar (9))
BEGIN
SELECT COUNT(calif) as 'Cursos Repeticion Acumulados'
FROM vw_reticula_cardex
where matricula = Martricula and
((calif < 70 and semestre_segunda is null) or (semestre_segunda is not null and semestre_tercera is null and calif >= 70));
END //
DELIMITER ;
CALL Repeticion_acumuladas('S16120249');



DELIMITER //
CREATE PROCEDURE Repeticion_pendientes
(IN Martricula varchar (9))
BEGIN
SELECT COUNT(calif) as 'Cursos Repeticion Pendientes'
FROM vw_reticula_cardex
where matricula = Martricula and calif < 70 and semestre_segunda is null;
END //
DELIMITER ;
CALL Repeticion_pendientes('S16120249');



DELIMITER //
CREATE PROCEDURE Escpeciales_acumuladas
(IN Martricula varchar (9))
BEGIN
SELECT COUNT(calif) as 'Cursos Especiales Acumulados'
FROM vw_reticula_cardex
where matricula = Martricula and
((calif < 70 and semestre_segunda is not null) or (semestre_tercera is not null));
END //
DELIMITER ;
CALL Escpeciales_acumuladas('S16120249');



DELIMITER //
CREATE PROCEDURE Especiales_pendientes
(IN Martricula varchar (9))
BEGIN
SELECT COUNT(calif) as 'Cursos Especiales Pendientes'
FROM vw_reticula_cardex
where matricula = Martricula and calif < 70 and semestre_segunda is not null and semestre_tercera is null;
END //
DELIMITER ;
CALL Especiales_pendientes('S16120249');



DELIMITER //
CREATE PROCEDURE Materias_primera
(IN Martricula varchar (9))
BEGIN
   select semestre_primera, count(semestre_primera) primera
from vw_reticula_cardex
where matricula = Martricula and semestre_primera <=  13 
group by semestre_primera;
END //
DELIMITER ;
CALL Materias_primera('S16120249');



DELIMITER //
CREATE PROCEDURE Materias_segunda
(IN Martricula varchar (9))
BEGIN
select semestre_segunda, count(semestre_segunda) segunda
from vw_reticula_cardex
where matricula = Martricula and semestre_segunda <=  13 
group by semestre_segunda;
END //
DELIMITER ;
CALL Materias_segunda('S16120249');



DELIMITER //
CREATE PROCEDURE Materias_tercera
(IN Martricula varchar (9))
BEGIN
select semestre_tercera, count(semestre_tercera) tercera
from vw_reticula_cardex
where matricula = Martricula and semestre_tercera <=  13 
group by semestre_tercera;
END //
DELIMITER ;
CALL Materias_tercera('S16120249');



DELIMITER //
CREATE PROCEDURE  Materias_primera_pasadas
(IN Martricula varchar (9))
BEGIN
select semestre_primera, count(semestre_primera) primera
from vw_reticula_cardex
where matricula = Martricula and semestre_primera < 13 and semestre_segunda is null and calif >= 70
group by semestre_primera;
END //
DELIMITER ;
CALL Materias_primera_pasadas('S16120249');



DELIMITER //
CREATE PROCEDURE Materias_segunda_pasadas
(IN Martricula varchar (9))
BEGIN
select semestre_segunda, count(semestre_segunda) segunda
from vw_reticula_cardex
where matricula = Martricula and semestre_segunda <= 13 and semestre_tercera is null and calif >= 70
group by semestre_segunda;
END //
DELIMITER ;
CALL Materias_segunda_pasadas('S16120249');



DELIMITER //
CREATE PROCEDURE Materias_tercera_pasadas
(IN Martricula varchar (9))
BEGIN
 select semestre_tercera, count(semestre_tercera) tercera
from vw_reticula_cardex
where matricula = Martricula and semestre_tercera <= 13 and calif >= 70
group by semestre_tercera;
END //
DELIMITER ;
CALL Materias_tercera_pasadas('S16120249');



DELIMITER //
CREATE PROCEDURE Materias_primera_reprobadas
(IN Martricula varchar (9))
BEGIN
select semestre_primera, count(semestre_primera) primera
from vw_reticula_cardex
where matricula = Martricula and semestre_primera < 13 and ((semestre_segunda is not null) or (semestre_segunda is null and calif < 70))
group by semestre_primera;
END //
DELIMITER ;
CALL Materias_primera_reprobadas('S16120249');



DELIMITER //
CREATE PROCEDURE Materias_segunda_reprobadas
(IN Martricula varchar (9))
BEGIN
 select semestre_segunda, count(semestre_segunda) segunda
from vw_reticula_cardex
where matricula = Martricula and semestre_segunda <= 13 and ((semestre_tercera is not null) or (semestre_tercera is null and calif < 70))
group by semestre_segunda;
END //
DELIMITER ;
CALL Materias_segunda_reprobadas('S16120249');



DELIMITER //
CREATE PROCEDURE Materias_tercera_reprobadas
(IN Martricula varchar (9))
BEGIN
 select semestre_tercera, count(semestre_tercera) tercera
from vw_reticula_cardex
where matricula = Martricula and semestre_tercera <= 13 and calif < 70
group by semestre_tercera;
END //
DELIMITER ;
CALL Materias_tercera_reprobadas('S16120249');



DELIMITER //
CREATE PROCEDURE Promedio_primera
(IN Martricula varchar (9))
BEGIN
select semestre_primera, SUM(calif)
from vw_reticula_cardex
where matricula = Martricula and semestre_primera <= 13 and semestre_segunda is null
group by semestre_primera;
END //
DELIMITER ;
CALL Promedio_primera('S16120249');



DELIMITER //
CREATE PROCEDURE Promedio_segunda
(IN Martricula varchar (9))
BEGIN
select semestre_segunda, SUM(calif)
from vw_reticula_cardex
where matricula = Martricula and semestre_segunda <= 13 and semestre_tercera is null
group by semestre_segunda;
END //
DELIMITER ;
CALL Promedio_segunda('S16120249');



DELIMITER //
CREATE PROCEDURE Promedio_tercera
(IN Martricula varchar (9))
BEGIN
select semestre_tercera, SUM(calif)
from vw_reticula_cardex
where matricula = Martricula and semestre_tercera <=  13 
group by semestre_tercera;
END //
DELIMITER ;
CALL Promedio_tercera('S16120249');



DELIMITER //
CREATE PROCEDURE Creditos_primera
(IN Martricula varchar (9))
BEGIN
select semestre_primera, SUM(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and k.matricula=Martricula and calif >= 70 and semestre_primera < 13 and semestre_segunda is null
group by semestre_primera;
END //
DELIMITER ;
CALL Creditos_primera('S16120249');



DELIMITER //
CREATE PROCEDURE Creditos_segunda
(IN Martricula varchar (9))
BEGIN
select semestre_segunda, SUM(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and k.matricula=Martricula and calif >= 70 and semestre_segunda < 13 and semestre_tercera is null 
group by semestre_segunda;
END //
DELIMITER ;
CALL Creditos_segunda('S16120249');



DELIMITER //
CREATE PROCEDURE Creditos_tercera
(IN Martricula varchar (9))
BEGIN
select semestre_tercera, SUM(m.creditos_materia) 
from vw_reticula_materias m join vw_reticula_cardex k
on m.ret_Clave = k.ret_Clave and k.matricula=Martricula and calif >= 70 and semestre_tercera < 13
group by semestre_tercera;
END //
DELIMITER ;
CALL Creditos_tercera('S16120249');



DELIMITER //
CREATE PROCEDURE CursosDelSemestre
(IN Martricula varchar (9))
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
END //
DELIMITER ;
CALL CursosDelSemestre('S16120249');



DELIMITER //
CREATE PROCEDURE PromedioMateria
(IN Martricula varchar (9))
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
END //
DELIMITER ;
CALL PromedioMateria('S16120249');



DELIMITER //
CREATE PROCEDURE MateriasAprobadas
(IN Martricula varchar (9))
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
END //
DELIMITER ;
CALL MateriasAprobadas('S16120249');

DELIMITER //
CREATE PROCEDURE Materias_reticula
(IN Martricula varchar (9))
BEGIN
SELECT a.PES_CLAVE,a.semestre_requerido, SUM(a.CREDITOS_MATERIA)as Creditos FROM vw_reticula_materias a
  inner join vw_reticula_alumnos_academico p
   WHERE a.PES_CLAVE=p.pes_Clave and matricula=Martricula
  GROUP BY PES_CLAVE, semestre_requerido;
END //
DELIMITER ;



DELIMITER //
CREATE PROCEDURE Creditos_contabilizados
(IN Martricula varchar (9))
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
END //
DELIMITER ;
CALL Creditos_contabilizados('S16120249');




DELIMITER //
CREATE PROCEDURE Creditos_contabilizados_Totales
(IN Martricula varchar (9))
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
END //
DELIMITER ;
CALL Creditos_contabilizados_Totales('S16120249');



DELIMITER //
CREATE PROCEDURE Materias_reticula
(IN Martricula varchar (9))
BEGIN
SELECT a.PES_CLAVE,a.semestre_requerido, SUM(a.CREDITOS_MATERIA)as Creditos FROM vw_reticula_materias a
  inner join vw_reticula_alumnos_academico p
   WHERE a.PES_CLAVE=p.pes_Clave and matricula=Martricula   and(a.moe_Clave=0 or a.moe_Clave=p.moe_Clave)
  GROUP BY PES_CLAVE, semestre_requerido;
END //
DELIMITER ;
call Materias_reticula("s16120249");





SELECT a.PES_CLAVE,a.semestre_requerido, SUM(a.CREDITOS_MATERIA)as Creditos FROM vw_reticula_materias a
  inner join vw_reticula_alumnos_academico p
   WHERE a.PES_CLAVE=p.pes_Clave and matricula="s16120249"  and(a.moe_Clave=0 or a.moe_Clave=p.moe_Clave)
  GROUP BY PES_CLAVE, semestre_requerido;
  