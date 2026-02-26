using DATA.COMMON;
using DATA.ImportarConexion;
using MODEL;
using MySql.Data.MySqlClient;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DATA.DAOS
{
    public class DaoTrayectoria
    {
        // Recupera el kardex del alumno
        public List<clsKardex
            > getKardexAlumno(string NoControl)
        {

            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<clsKardex> lstObjetos  = new List<clsKardex>();
            try
            {
                objAccesoDatos.consulta = "call kardex_alumno('" + NoControl + "');";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);
                
                if (reader.HasRows)
                {

                    while (reader.Read())
                    {
                        clsKardex objAlumno = new clsKardex();

                        objAlumno.pCve = reader.GetString(0);
                        objAlumno.pOficial = reader.GetString(1);
                        objAlumno.pMateria = reader.GetString(2);
                        objAlumno.pCdts = reader.GetByte(3);
                        objAlumno.pCalif = reader.GetInt16(4);
                        objAlumno.pAcreditacion = reader.GetString(5);
                        objAlumno.pSemestrePrimera = reader.GetByte(6);
                        objAlumno.pPeriodoPrimera = reader.GetString(7);
                        objAlumno.pAnioPrimera = reader.GetInt16(8);
                        //if (!reader.IsDBNull(9))
                        //{
                        //    objAlumno.pSemestreSegunda = reader.GetByte(9);
                        //}

                        if (!reader.IsDBNull(9))
                        {
                            objAlumno.pSemestreSegunda = reader.GetString(9);
                        }
                        else
                        {
                            objAlumno.pSemestreSegunda = "-";
                        }


                        if (!reader.IsDBNull(10))
                        {
                            objAlumno.pPeriodoSegunda = reader.GetString(10);
                        }
                        else
                        {
                            objAlumno.pPeriodoSegunda = "-";
                        }
                        //if (!reader.IsDBNull(11))
                        //{
                        //    objAlumno.pAnioSegunda = reader.GetInt16(11);
                        //}


                        if (!reader.IsDBNull(11))
                        {
                            objAlumno.pAnioSegunda = reader.GetString(11);
                        }
                        else
                        {
                            objAlumno.pAnioSegunda = "-";
                        }

                        //if (!reader.IsDBNull(12))
                        //{
                        //    objAlumno.pSemestreTercera = reader.GetByte(12);
                        //}

                        if (!reader.IsDBNull(12))
                        {
                            objAlumno.pSemestreTercera = reader.GetString(12);
                        }
                        else
                        {
                            objAlumno.pSemestreTercera = "-";
                        }


                        if (!reader.IsDBNull(13))
                        {
                            objAlumno.pPeriodoTercera = reader.GetString(13);
                        }
                        else
                        {
                            objAlumno.pPeriodoTercera = "-";
                        }
                      


                        if (!reader.IsDBNull(14))
                        {
                            objAlumno.pAnioTercera = reader.GetString(14);
                        }
                        else
                        {
                            objAlumno.pAnioTercera = "-";
                        }


                        lstObjetos.Add(objAlumno);
                    }
                }
                return lstObjetos;
            }

            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return null;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }


      //Recupera los cursos incritos del alumno
        public List<clsTrayectoriaActualCursos> getCursos(string NoControl)
        {

            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<clsTrayectoriaActualCursos> lstCursos = new List<clsTrayectoriaActualCursos>();
            try
            {
                objAccesoDatos.consulta = "call CursosDelSemestre('" + NoControl + "');";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {

                    while (reader.Read())
                    {
                        clsTrayectoriaActualCursos objCurso = new clsTrayectoriaActualCursos();

                        objCurso.pSem1 = reader.GetInt16(0);
                        objCurso.pSem2 = reader.GetInt16(1);
                        objCurso.pSem3 = reader.GetInt16(2);
                        objCurso.pSem4 = reader.GetInt16(3);
                        objCurso.pSem5 = reader.GetInt16(4);
                        objCurso.pSem6 = reader.GetInt16(5);
                        objCurso.pSem7 = reader.GetInt16(6);
                        objCurso.pSem8 = reader.GetInt16(7);
                        objCurso.pSem9 = reader.GetInt16(8);
                        objCurso.pSem10 = reader.GetInt16(9);
                        objCurso.pSem11 = reader.GetInt16(10);
                        objCurso.pSem12 = reader.GetInt16(11);
                        objCurso.pSem13 = reader.GetInt16(12);


                        //if (!reader.IsDBNull(0))
                        //{
                        //    objCurso.pSem1 = reader.GetByte(1);
                        //}
                        //else
                        //{
                        //    objCurso.pSem1 = 0;
                        //}


                        //if (!reader.IsDBNull(1))
                        //{
                        //    objCurso.pSem2 = reader.GetByte(1);
                        //}
                        //else
                        //{
                        //    objCurso.pSem2 = 0;
                        //}


                        //if (!reader.IsDBNull(2))
                        //{
                        //    objCurso.pSem3 = reader.GetByte(2);
                        //}
                        //else
                        //{
                        //    objCurso.pSem3 = 0;
                        //}


                        //if (!reader.IsDBNull(3))
                        //{
                        //    objCurso.pSem4 = reader.GetByte(3);
                        //}
                        //else
                        //{
                        //    objCurso.pSem4 = 0;
                        //}

                        //if (!reader.IsDBNull(4))
                        //{
                        //    objCurso.pSem5 = reader.GetByte(4);
                        //}
                        //else
                        //{
                        //    objCurso.pSem5 = 0;
                        //}


                        //if (!reader.IsDBNull(5))
                        //{
                        //    objCurso.pSem6 = reader.GetByte(5);
                        //}
                        //else
                        //{
                        //    objCurso.pSem6 = 0;
                        //}


                        //if (!reader.IsDBNull(6))
                        //{
                        //    objCurso.pSem7 = reader.GetByte(6);
                        //}
                        //else
                        //{
                        //    objCurso.pSem7 = 0;
                        //}


                        //if (!reader.IsDBNull(7))
                        //{
                        //    objCurso.pSem8 = reader.GetByte(7);
                        //}
                        //else
                        //{
                        //    objCurso.pSem8 = 0;
                        //}



                        //if (!reader.IsDBNull(8))
                        //{
                        //    objCurso.pSem9 = reader.GetByte(8);
                        //}
                        //else
                        //{
                        //    objCurso.pSem9 = 0;
                        //}



                        //if (!reader.IsDBNull(9))
                        //{
                        //    objCurso.pSem10 = reader.GetByte(9);
                        //}
                        //else
                        //{
                        //    objCurso.pSem10 = 0;
                        //}

                        //if (!reader.IsDBNull(10))
                        //{
                        //    objCurso.pSem11 = reader.GetByte(10);
                        //}
                        //else
                        //{
                        //    objCurso.pSem11 = 0;
                        //}


                        //if (!reader.IsDBNull(11))
                        //{
                        //    objCurso.pSem12 = reader.GetByte(11);
                        //}
                        //else
                        //{
                        //    objCurso.pSem12 = 0;
                        //}



                        //if (!reader.IsDBNull(12))
                        //{
                        //    objCurso.pSem13 = reader.GetByte(12);
                        //}
                        //else
                        //{
                        //    objCurso.pSem13 = 0;
                        //}






                        lstCursos.Add(objCurso);
                    }
                }
                return lstCursos;
            }

            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return null;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }


        //Recupera las materias aprobadas por el alumno
        public List<clsMatAprobadas> getMateriasAprobadas(string NoControl)
        {

            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<clsMatAprobadas> lstCursadas = new List<clsMatAprobadas>();
            try
            {
                objAccesoDatos.consulta = "call MateriasAprobadas('" + NoControl + "');";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {

                    while (reader.Read())
                    {
                        clsMatAprobadas objMat = new clsMatAprobadas();

                        objMat.pSemestre = reader.GetInt16(0);
                        objMat.pcantidad = reader.GetInt16(1);



                        if (!reader.IsDBNull(0))
                        {
                            objMat.pSemestre = reader.GetInt16(0);
                        }
                        else
                        {
                            objMat.pSemestre = 0;
                        }


                        if (!reader.IsDBNull(1))
                        {
                            objMat.pcantidad = reader.GetInt16(1);
                        }
                        else
                        {
                            objMat.pcantidad = 0;
                        }




                        lstCursadas.Add(objMat);
                    }
                }
                return lstCursadas;
            }

            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return null;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }


        //Recupera los datos del alumno
        public List<clsAlumnos> getAlumnos(string matricula)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<clsAlumnos> lstAlumnos = new List<clsAlumnos>();
            try
            {

                objAccesoDatos.consulta = "SELECT matricula, ape_materno, nombre, ape_paterno, sexo, car_Clave, pes_Clave, estatus_alu, "
            + "sem_actual_alu, periodo_ingreso, estaInscrito, anio_ingreso, moe_Clave, plan_clave_oficial, plan_creditos, "
            + "plan_estatus, plan_modeducativo, carrera_nombre, carrera_nomcorto, especialidad_clave_oficial, especialidad_nombre, "
            + "especialidad_creditos,pes_credtsmin, pes_credtsmax FROM vw_reticula_alumnos_academico  where matricula=\"" + matricula+"\"";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);
                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        clsAlumnos objAlumno = new clsAlumnos();

                        if (!reader.IsDBNull(0))
                        {
                            objAlumno.pMatricula = reader.GetString(0);
                        }
                        if (!reader.IsDBNull(1))
                        {
                            objAlumno.pApe_mterno = reader.GetString(1);
                        }
                        if (!reader.IsDBNull(2))
                        {
                            objAlumno.pNombre = reader.GetString(2);
                        }
                        if (!reader.IsDBNull(3))
                        {
                            objAlumno.pApe_paterno = reader.GetString(3);
                        }
                        if (!reader.IsDBNull(4))
                        {
                            objAlumno.pSexo = reader.GetString(4);
                        }
                        if (!reader.IsDBNull(5))
                        {
                            objAlumno.pCar_clave = reader.GetByte(5);
                        }
                        if (!reader.IsDBNull(6))
                        {
                            objAlumno.pPes_clave = reader.GetString(6);
                        }
                        if (!reader.IsDBNull(7))
                        {
                            objAlumno.pEstatus_alu = reader.GetString(7);
                        }
                        if (!reader.IsDBNull(8))
                        {
                            objAlumno.pSem_actual_alu = reader.GetByte(8);
                        }
                        if (!reader.IsDBNull(9))
                        {
                            objAlumno.pPeriodo_ingreso = reader.GetByte(9);
                        }
                        if (!reader.IsDBNull(10))
                        {
                            objAlumno.pEstainscrito = reader.GetString(10);
                        }
                        if (!reader.IsDBNull(11))
                        {
                            objAlumno.pAnio_ingreso = reader.GetString(11);
                        }
                        if (!reader.IsDBNull(12))
                        {
                            objAlumno.pMoe_clave = reader.GetByte(12);
                        }
                        if (!reader.IsDBNull(13))
                        {
                            objAlumno.pPlan_clave_oficial = reader.GetString(13);
                        }
                        if (!reader.IsDBNull(14))
                        {
                            objAlumno.pPlan_creditos = reader.GetInt16(14);
                        }
                        if (!reader.IsDBNull(15))
                        {
                            objAlumno.pPlan_estatus = reader.GetString(15);
                        }
                        if (!reader.IsDBNull(16))
                        {
                            objAlumno.pPlan_modo_edducativo = reader.GetByte(16);
                        }
                        if (!reader.IsDBNull(17))
                        {
                            objAlumno.pCarrera_mobre = reader.GetString(17);
                        }
                        if (!reader.IsDBNull(18))
                        {
                            objAlumno.pCarrera_nomcorto = reader.GetString(18);
                        }
                        if (!reader.IsDBNull(19))
                        {
                            objAlumno.pEspecialidad_clave_oficial = reader.GetString(19);
                        }
                        if (!reader.IsDBNull(20))
                        {
                            objAlumno.pEspecialidad_nombre = reader.GetString(20);
                        }
                        if (!reader.IsDBNull(21))
                        {
                            objAlumno.pEspecialidad_creditos = reader.GetInt16(21);
                        }
                        if (!reader.IsDBNull(22))
                        {
                            objAlumno.pPes_credtsmin = reader.GetByte(22);
                        }
                        if (!reader.IsDBNull(23))
                        {
                            objAlumno.pPes_credtsmax = reader.GetByte(23);
                        }

                        lstAlumnos.Add(objAlumno);
                    }
                }
                return lstAlumnos;
            }

            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return null;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }

        
        //Recupera el promedio por semestre de un alumno
        public List<clspromedio> getSumaCalf(string NoControl)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<clspromedio> lstPromedio = new List<clspromedio>();
            try
            {
                objAccesoDatos.consulta = "call PromedioMateria('" + NoControl + "');";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        clspromedio objProm = new clspromedio();
                        objProm.pSemestre = reader.GetInt16(0);
                        objProm.pSumaCal = reader.GetInt16(1);
                        if (!reader.IsDBNull(0))
                        {
                            objProm.pSemestre = reader.GetInt16(0);
                        }
                        else
                        {
                            objProm.pSemestre = 0;
                        }
                        if (!reader.IsDBNull(1))
                        {
                            objProm.pSumaCal = reader.GetInt16(1);
                        }
                        else
                        {
                            objProm.pSumaCal = 0;
                        }
                        lstPromedio.Add(objProm);
                    }
                }
                return lstPromedio;
            }
            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return null;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }

        
        //Regresa los creditos de la reticula por semestre
        public List<clsCreditosReticula> getReticulaCreditos(string NoControl)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<clsCreditosReticula> Reticula = new List<clsCreditosReticula>();
            try
            {
                //objAccesoDatos.consulta = "SELECT a.PES_CLAVE,a.semestre_requerido, SUM(a.CREDITOS_MATERIA) as Creditos FROM vw_reticula_materias a inner join vw_reticula_alumnos_academico p WHERE a.PES_CLAVE = p.pes_Clave and matricula = '" + NoControl + "'" + "and(a.moe_Clave = 0 or a.moe_Clave = p.moe_Clave)  GROUP BY PES_CLAVE, semestre_requerido; ";
                objAccesoDatos.consulta = "CALL Materias_reticula('" + NoControl + "');";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);
                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        clsCreditosReticula objRet = new clsCreditosReticula();
                        objRet.pPES_CLAVE = reader.GetInt16(0);
                        objRet.pSemestre_requerido = reader.GetInt16(1);
                        objRet.pCreditos = reader.GetInt16(2);
                        if (!reader.IsDBNull(0))
                        {
                            objRet.pPES_CLAVE = reader.GetInt16(0);
                        }
                        else
                        {
                            objRet.pPES_CLAVE = 0;
                        }
                        if (!reader.IsDBNull(1))
                        {
                            objRet.pSemestre_requerido = reader.GetInt16(1);
                        }
                        else
                        {
                            objRet.pSemestre_requerido = 0;
                        }
                        if (!reader.IsDBNull(2))
                        {
                            objRet.pCreditos = reader.GetInt16(2);
                        }
                        else
                        {
                            objRet.pCreditos = 0;
                        }
                        Reticula.Add(objRet);
                    }
                }
                return Reticula;
            }
            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return null;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }


        //Recupera el numero de creditos obtenidos por el alumno durante cada semestre
        public List<clsCreditosContabilizados> getCreditosContabilizados(string NoControl)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<clsCreditosContabilizados> ReticulaContador = new List<clsCreditosContabilizados>();
            try
            {
                objAccesoDatos.consulta = "call Creditos_contabilizados('" + NoControl + "');";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);
                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        clsCreditosContabilizados objRet = new clsCreditosContabilizados();
                        
                        if (!reader.IsDBNull(0))
                        {
                            objRet.pSemestre = reader.GetInt16(0);
                        }
                        else
                        {
                            objRet.pSemestre = 0;
                        }
                        if (!reader.IsDBNull(1))
                        {
                            objRet.pCreditos= reader.GetInt16(1);
                        }
                        else
                        {
                            objRet.pCreditos = 0;
                        }
                        ReticulaContador.Add(objRet);
                    }
                }
                return ReticulaContador;
            }
            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return null;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }

        
        //Recupera el numero de creditos totales por semestre
        public List<clsCreditosContabilizados> getCreditosContabilizados_totales(string NoControl)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<clsCreditosContabilizados> ReticulaContador = new List<clsCreditosContabilizados>();
            try
            {
                objAccesoDatos.consulta = "call Creditos_contabilizados_Totales('" + NoControl + "');";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);
                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        clsCreditosContabilizados objRet = new clsCreditosContabilizados();

                        if (!reader.IsDBNull(0))
                        {
                            objRet.pSemestre = reader.GetInt16(0);
                        }
                        else
                        {
                            objRet.pSemestre = 0;
                        }
                        if (!reader.IsDBNull(1))
                        {
                            objRet.pCreditos = reader.GetInt16(1);
                        }
                        else
                        {
                            objRet.pCreditos = 0;
                        }
                        ReticulaContador.Add(objRet);
                    }
                }
                return ReticulaContador;
            }
            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return null;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }
        

        //Recupera el numero de repeticiones totales durante la carrera
        public List<clsAcumuladosyPendientes> getRepeacumulada(string matricula)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<clsAcumuladosyPendientes> lstAlumnos = new List<clsAcumuladosyPendientes>();
            try
            {

                objAccesoDatos.consulta = "call Repeticion_acumuladas(\"" + matricula + "\");";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);
                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        clsAcumuladosyPendientes objAlumno = new clsAcumuladosyPendientes();

                        if (!reader.IsDBNull(0))
                        {
                            objAlumno.PConcepto = reader.GetString(0);
                        }
                      
                        lstAlumnos.Add(objAlumno);
                    }
                }
                return lstAlumnos;
            }

            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return null;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }


        //Recupera el numero de repes por pasar
        public List<clsAcumuladosyPendientes> getPendientes(string matricula)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<clsAcumuladosyPendientes> lstAlumnos = new List<clsAcumuladosyPendientes>();
            try
            {

                objAccesoDatos.consulta = "call Repeticion_pendientes(\"" + matricula + "\");";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);
                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        clsAcumuladosyPendientes objAlumno = new clsAcumuladosyPendientes();

                        if (!reader.IsDBNull(0))
                        {
                            objAlumno.PConcepto = reader.GetString(0);
                        }

                        lstAlumnos.Add(objAlumno);
                    }
                }
                return lstAlumnos;
            }

            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return null;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }


        //Recupera el numero de especiales totales durante la carrera
        public List<clsAcumuladosyPendientes> getEspecialesAcumuladas(string matricula)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<clsAcumuladosyPendientes> lstAlumnos = new List<clsAcumuladosyPendientes>();
            try
            {

                objAccesoDatos.consulta = "call Escpeciales_acumuladas(\"" + matricula + "\");";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);
                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        clsAcumuladosyPendientes objAlumno = new clsAcumuladosyPendientes();

                        if (!reader.IsDBNull(0))
                        {
                            objAlumno.PConcepto = reader.GetString(0);
                        }

                        lstAlumnos.Add(objAlumno);
                    }
                }
                return lstAlumnos;
            }

            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return null;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }


        //Recupera el numero de especiales por pasar
        public List<clsAcumuladosyPendientes> getEspPendientes(string matricula)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<clsAcumuladosyPendientes> lstAlumnos = new List<clsAcumuladosyPendientes>();
            try
            {

                objAccesoDatos.consulta = "call Especiales_pendientes(\"" + matricula + "\");";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);
                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        clsAcumuladosyPendientes objAlumno = new clsAcumuladosyPendientes();

                        if (!reader.IsDBNull(0))
                        {
                            objAlumno.PConcepto = reader.GetString(0);
                        }

                        lstAlumnos.Add(objAlumno);
                    }
                }
                return lstAlumnos;
            }

            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return null;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }

    }
}