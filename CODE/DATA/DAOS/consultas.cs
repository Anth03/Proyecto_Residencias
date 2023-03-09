using DATA.COMMON;
using MODEL;
using MySql.Data.MySqlClient;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DATA.ImportarConexion
{
    public class consultas
    {
        public List<clsAlumnos> getAlumnos()
        {
            AccesoDatosSQL objAccesoDatos = new AccesoDatosSQL(false);
            List<clsAlumnos> lstAlumnos = new List<clsAlumnos>();
            try
            {
                objAccesoDatos.consulta = "SELECT matricula, ape_materno, nombre, ape_paterno, sexo, car_Clave, pes_Clave, estatus_alu, "
                + "sem_actual_alu, periodo_ingreso, estaInscrito, anio_ingreso, moe_Clave, plan_clave_oficial, plan_creditos, "
                + "plan_estatus, plan_modeducativo, carrera_nombre, carrera_nomcorto, especialidad_clave_oficial, especialidad_nombre, "
                + "especialidad_creditos, pes_credtsmin, pes_credtsmax,  per_Clave_BajaTem, alu_AnioBajaTem, per_Clave_Termin, alu_AnioTermin, motideserc_clave, motivo_desercion  FROM vw_reticula_alumnos_academico;";
                SqlDataReader reader = (SqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);
                 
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

                        if (!reader.IsDBNull(23)){
                            objAlumno.pPes_credtsmax = reader.GetByte(23);
                        }


                        if (!reader.IsDBNull(24)){
                            objAlumno.pper_Clave_BajaTem = reader.GetByte(24);
                        }
                       
                        if (!reader.IsDBNull(25))
                        {
                            objAlumno.palu_AnioBajaTem = reader.GetInt32(25);
                        }
                        if (!reader.IsDBNull(26))
                        {
                            objAlumno.pper_Clave_Termin = reader.GetByte  (26);
                        }
                        if (!reader.IsDBNull(27))
                        {
                            objAlumno.palu_AnioTermin = reader.GetString(27);
                        }
                       
                        if (!reader.IsDBNull(28)){
                            objAlumno.motideserc_clave = reader.GetByte(28);
                        }
                        else
                        {
                            objAlumno.motideserc_clave = 0;
                        }

                        if (!reader.IsDBNull(29)){
                            objAlumno.motivo_desercion = reader.GetString(29);
                        }
                        else
                        {
                            objAlumno.motivo_desercion = "null";
                        }

                        InsertarAlumnos(objAlumno);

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



        public void InsertarAlumnos(clsAlumnos Alumno)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            Int32 id = 0;
            try{
                objAccesoDatos.consulta = "INSERT vw_reticula_alumnos_academico "+
                    "(matricula, ape_materno, nombre, ape_paterno, sexo, car_Clave, "+ 
                    "pes_Clave, estatus_alu, sem_actual_alu, periodo_ingreso, estaInscrito,"+
                    "anio_ingreso, moe_Clave, plan_clave_oficial, plan_creditos, plan_estatus, plan_modeducativo, " +
                    "carrera_nombre, carrera_nomcorto, especialidad_clave_oficial, especialidad_nombre,"+
                    "especialidad_creditos, pes_credtsmin, pes_credtsmax, per_Clave_BajaTem, alu_AnioBajaTem, "+
                    "per_Clave_Termin, alu_AnioTermin, motideserc_clave, motivo_desercion ) VALUES  " +
           
                    "('" + Alumno.pMatricula + "', '" + Alumno.pApe_mterno + "', '" + Alumno.pNombre + "', '"
               + Alumno.pApe_paterno + "', '" + Alumno.pSexo + "', '" + Alumno.pCar_clave + "', '" + Alumno.pPes_clave 
               + "' , '" + Alumno.pEstatus_alu + "', '" + Alumno.pSem_actual_alu
               + "', '" + Alumno.pPeriodo_ingreso + "', '" + Alumno.pEstainscrito
               + "', '" + Alumno.pAnio_ingreso + "', '" + Alumno.pMoe_clave 
               + "', '" + Alumno.pPlan_clave_oficial + "', '"
               + Alumno.pPlan_creditos + "', '" + Alumno.pPlan_estatus + "', '" 
               + Alumno.pPlan_modo_edducativo + "', '" + Alumno.pCarrera_mobre + "', '" + Alumno.pCarrera_nomcorto + "', '"
               + Alumno.pEspecialidad_clave_oficial + "', '" 
               + Alumno.pEspecialidad_nombre + "', '" + Alumno.pEspecialidad_creditos + "', '" + Alumno.pPes_credtsmin  
               +"', '" + Alumno.pPes_credtsmax
               +"', '" + Alumno.pper_Clave_BajaTem + "', '" + Alumno.palu_AnioBajaTem + "', '" 
               + Alumno.pper_Clave_Termin + "', '" + Alumno.palu_AnioTermin +  "', '" 
               + Alumno.motideserc_clave + "', '"+ Alumno.motivo_desercion + "');";
                id = Convert.ToInt32(objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.SCALAR));
            }
            catch
            {
                objAccesoDatos.CerrarConexion();
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }

        public void LimpiarTablas()
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            Int32 id = 0;
            try
            {
                objAccesoDatos.consulta = "set SQL_SAFE_UPDATES = 0;" +
                "delete from `tray-acad`.vw_reticula_alumnos_academico;" +
                "delete from `tray-acad`.vw_reticula_cardex;" +
                "delete from `tray-acad`.vw_reticula_materias;" +
                "delete from `tray-acad`.vw_reticula_periodos;" +
                "set SQL_SAFE_UPDATES = 1;";

                id = Convert.ToInt32(objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.SCALAR));
            }
            catch
            {
                objAccesoDatos.CerrarConexion();
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }

        }

        public List<clsMaterias> getMaterias()
        {
            AccesoDatosSQL objAccesoDatos = new AccesoDatosSQL(false);
            List<clsMaterias> lstAlumnos = new List<clsMaterias>();
            try
            {
                objAccesoDatos.consulta = "SELECT * FROM vw_reticula_materias;";
                SqlDataReader dr = (SqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);
                if (dr.HasRows)
                {
                    while (dr.Read())
                    {
                        clsMaterias objMaterias = new clsMaterias();

                        if (!dr.IsDBNull(0))
                        {
                            objMaterias.pRet_clave = dr.GetInt32(0);
                        }
                        if (!dr.IsDBNull(1))
                        {
                            objMaterias.pClave_interna = dr.GetString(1);
                        }
                        if (!dr.IsDBNull(2))
                        {
                            objMaterias.pNombre_corto = dr.GetString(2);
                        }
                        if (!dr.IsDBNull(3))
                        {
                            objMaterias.pClave_oficial = dr.GetString(3);
                        }
                        if (!dr.IsDBNull(4))
                        {
                            objMaterias.pCreditos_materia = dr.GetByte(4);
                        }
                        if (!dr.IsDBNull(5))
                        {
                            objMaterias.pPrerequisistos_materia = dr.GetString(5);
                        }
                        if (!dr.IsDBNull(6))
                        {
                            objMaterias.pSemestres_requeridos = dr.GetByte(6);
                        }
                        if (!dr.IsDBNull(7))
                        {
                            objMaterias.pHras_practica = dr.GetByte(7);
                        }
                        if (!dr.IsDBNull(8))
                        {
                            objMaterias.pHras_teoria = dr.GetByte(8);
                        }
                        if (!dr.IsDBNull(9))
                        {
                            objMaterias.pReticula_linea = dr.GetByte(9);
                        }
                        if (!dr.IsDBNull(10))
                        {
                            objMaterias.pReticula_columna = dr.GetByte(10);
                        }
                        if (!dr.IsDBNull(11))
                        {
                            objMaterias.pMoe_clave = dr.GetByte(11);
                        }
                        if (!dr.IsDBNull(12))
                        {
                            objMaterias.pEsextraescolar = dr.GetBoolean(12);
                        }
                        if (!dr.IsDBNull(13))
                        {
                            objMaterias.pPes_clave = dr.GetString(13);
                        }

                        InsertarMaterias(objMaterias);
                        lstAlumnos.Add(objMaterias);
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


        public List<clsPeriodos> getPeriodos()
        {
            AccesoDatosSQL objAccesoDatos = new AccesoDatosSQL(false);
            List<clsPeriodos> lstAlumnos = new List<clsPeriodos>();
            try
            {

                objAccesoDatos.consulta = "SELECT * FROM vw_reticula_periodos;";
                SqlDataReader dr = (SqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);
                if (dr.HasRows)
                {
                    while (dr.Read())
                {
                    clsPeriodos objPeriodo = new clsPeriodos();

                    if (!dr.IsDBNull(0))
                    {
                        objPeriodo.pPer_clave = dr.GetByte(0);
                    }
                    if (!dr.IsDBNull(1))
                    {
                        objPeriodo.pPeriodo = dr.GetString(1);
                    }

                        InsertarPeriodo(objPeriodo);
                    lstAlumnos.Add(objPeriodo);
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


        public void InsertarMaterias(clsMaterias Materia)
        {

            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            Int32 id = 0;
            try
            {

                int Ret_clave = Materia.pRet_clave;

                string Clave_interna = Materia.pClave_interna;

                string Nombre_corto = Materia.pNombre_corto;

                string Clave_oficial = Materia.pClave_oficial;

                byte Creditos_materia = Materia.pCreditos_materia;
                string PREREQUISITOSMATERIA = "";
                if (String.IsNullOrEmpty(Materia.pPrerequisistos_materia))
                {
                    PREREQUISITOSMATERIA = "Null";
                }
                else
                {
                    PREREQUISITOSMATERIA = Materia.pPrerequisistos_materia;
                }
                byte Semestres_requeridos = Materia.pSemestres_requeridos;

                byte Hras_practica = Materia.pHras_practica;

                byte Hras_teoria = Materia.pHras_teoria;

                byte Reticula_linea = Materia.pReticula_linea;

                byte Reticula_columna = Materia.pReticula_columna;

                byte Moe_clave = Materia.pMoe_clave;

                bool EEsextraescolar = Materia.pEsextraescolar;

                string Pes_clave = Materia.pPes_clave;

                objAccesoDatos.consulta = "Insert  vw_reticula_materias VALUES (" + Ret_clave + "," + "'" + Clave_interna + "'," + "'" + Nombre_corto + "'," + "'" + Clave_oficial + "'," + "'" + Creditos_materia
                    + "'," + "'" + PREREQUISITOSMATERIA + "', " + Semestres_requeridos + "," + Hras_practica + "," + Hras_teoria + "," + Reticula_linea + "," + Reticula_columna + "," + Moe_clave + "," + EEsextraescolar + ",'" + Pes_clave + "');";
                id = Convert.ToInt32(objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.SCALAR));
            }
            catch
            {
                objAccesoDatos.CerrarConexion();
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }



        public List<clsCardex> getCardex()
        {
            AccesoDatosSQL objAccesoDatos = new AccesoDatosSQL(false);
            List<clsCardex> lstAlumnos = new List<clsCardex>();
            try
            {

                objAccesoDatos.consulta = "SELECT * from vw_reticula_cardex;";
                SqlDataReader dr = (SqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);
                if (dr.HasRows)
                {

                    while (dr.Read())
                {
                    clsCardex objCardex = new clsCardex();

                    if (!dr.IsDBNull(0))
                    {
                        objCardex.pMatricula = dr.GetString(0);
                    }
                    if (!dr.IsDBNull(1))
                    {
                        objCardex.pRet_clave = dr.GetInt32(1);
                    }
                    if (!dr.IsDBNull(2))
                    {
                        objCardex.pCalif = dr.GetInt16(2);
                    }
                    if (!dr.IsDBNull(3))
                    {
                        objCardex.pPcion_acreditacion = dr.GetByte(3);
                    }
                    if (!dr.IsDBNull(4))
                    {
                        objCardex.pSemestre_primera = dr.GetByte(4);
                    }
                    if (!dr.IsDBNull(5))
                    {
                        objCardex.pPeriodo_primera = dr.GetByte(5);
                    }
                    if (!dr.IsDBNull(6))
                    {
                        objCardex.pAnio_primera = dr.GetInt16(6);
                    }
                    if (!dr.IsDBNull(7))
                    {
                        objCardex.pSemestre_segunda = dr.GetByte(7);
                    }
                    if (!dr.IsDBNull(8))
                    {
                        objCardex.pPeriodo_segunda = dr.GetByte(8);
                    }
                    if (!dr.IsDBNull(9))
                    {
                        objCardex.pAnio_segunda = dr.GetInt16(9);
                    }
                    if (!dr.IsDBNull(10))
                    {
                        objCardex.pAnio_tercera = dr.GetInt16(10);
                    }
                    if (!dr.IsDBNull(11))
                    {
                        objCardex.pPeriodo_tercera = dr.GetByte(11);
                    }
                    if (!dr.IsDBNull(12))
                    {
                        objCardex.pSemestre_tercera = dr.GetByte(12);
                    }
                    if (!dr.IsDBNull(13))
                    {
                        objCardex.pFecha_exaespecial = dr.GetDateTime(13);
                        }

                        InsertarCardex(objCardex);
                        lstAlumnos.Add(objCardex);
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

        public void InsertarPeriodo(clsPeriodos Periodo)
        {

            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            Int32 id = 0;
            try
            {

                byte Per_clave = Periodo.pPer_clave;
                string periodova = Periodo.pPeriodo;

                objAccesoDatos.consulta = "Insert Into vw_reticula_periodos VALUES (" + Per_clave + "," + "'" + periodova + "');";
                id = Convert.ToInt32(objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.SCALAR));

            }
            catch
            {
                objAccesoDatos.CerrarConexion();
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }


        public void InsertarCardex(clsCardex Cardex)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            Int32 id = 0;
            try
            {
               
                string Matricula = Cardex.pMatricula;

                int Ret_clave = Cardex.pRet_clave;

                int Calif = Cardex.pCalif;

                byte Pcion_acreditacion = Cardex.pPcion_acreditacion;

                byte Semestre_primera = Cardex.pSemestre_primera;

                byte Periodo_primera = Cardex.pPeriodo_primera;

                int Anio_primera = Cardex.pAnio_primera;




                string Semestre_segunda = "";
                string Periodo_segunda = "";
                string Anio_segunda = "";
                string Anio_tercera = "";
                string Periodo_tercera = "";
                string Semestre_tercera = "";
                string fechaa = "";
                if (Cardex.pSemestre_segunda != 0)
                {
                    Semestre_segunda = "" + Cardex.pSemestre_segunda;
                }
                else
                {
                    Semestre_segunda = "Null";
                }
                if (Cardex.pPeriodo_segunda != 0)
                {

                    Periodo_segunda = "" + Cardex.pPeriodo_segunda;

                }
                else
                {


                    Periodo_segunda = "Null";
                }
                if (Cardex.pAnio_segunda != 0)
                {
                    Anio_segunda = "" + Cardex.pAnio_segunda;
                }
                else
                {
                    Anio_segunda = "Null";
                }
                if (Cardex.pAnio_tercera != 0)
                {
                    Anio_tercera = "" + Cardex.pAnio_tercera;
                }
                else
                {
                    Anio_tercera = "Null";
                }
                if (Cardex.pPeriodo_tercera != 0)
                {
                    Periodo_tercera = "" + Cardex.pPeriodo_tercera;
                }
                else
                {
                    //cm.Parameters.AddWithValue(Periodo_tercera, null);
                    Periodo_tercera = "Null";
                }
                if (Cardex.pSemestre_tercera != 0)
                {
                    Semestre_tercera = "" + Cardex.pSemestre_tercera;
                }
                else
                {
                    Semestre_tercera = "Null";
                }

                DateTime fechaF = Convert.ToDateTime("1/1/1753 12:00:00 AM").Date;
                if (Cardex.pFecha_exaespecial < fechaF)
                {

                    fechaa = "Null";
                }
                else
                {
                    string test = "" + Cardex.pFecha_exaespecial.Year + "-" + Cardex.pFecha_exaespecial.Month + "-" + Cardex.pFecha_exaespecial.Day + " " + Cardex.pFecha_exaespecial.Hour
                        + ":" + Cardex.pFecha_exaespecial.Minute + ":" + Cardex.pFecha_exaespecial.Second;

                    fechaa = " CAST(" + "'" + test + "'" + " AS datetime)";

                }
                objAccesoDatos.consulta = "Insert vw_reticula_cardex VALUES ('" + Matricula + "', " + "" + Ret_clave + ", " + "" + Calif + ", " + "" + Pcion_acreditacion + ", " + "" + Semestre_primera + ", " +
            "" + Periodo_primera + ", " + "" + Anio_primera + ", " + "" + Semestre_segunda + ", " + "" + Periodo_segunda + ", " + "" + Anio_segunda + ", " + "" + Anio_tercera + ", " + ""
            + Periodo_tercera + ", " + "" + Semestre_tercera + ", " + "" + fechaa + "" + ");";
                id = Convert.ToInt32(objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.SCALAR));

            }
            catch
            {
                objAccesoDatos.CerrarConexion();
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }
        ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
        //codigo para traer los datos la base de datos local

    }
}

//mover














































