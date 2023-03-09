using DATA.COMMON;
using System;
using DATA.ImportarConexion;
using MySql.Data.MySqlClient;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using MODEL;

namespace DATA.DAOS
{
    public class DaoGeneracional
    {
        /* Trae las consultas de la BD*/
        //Recupera los semestres que tiene el combo
        public List<String> getSemestres()
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<String> lstSemestres = new List<String>();
            try
            {
                objAccesoDatos.consulta = "SELECT periodo FROM `tray-acad`.vw_reticula_periodos WHERE periodo <> 'VERANO' and periodo <> 'INVIERNO';";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {

                    while (reader.Read())
                    {

                        lstSemestres.Add(reader.GetString(0).ToString());
                    }
                }
                return lstSemestres;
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

        //Recupera los años que tiene el combo
        public List<String> getAnio()
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<String> lstAnio = new List<String>();
            try
            {
                //objAccesoDatos.consulta = "select distinct anio_ingreso from `tray-acad`.vw_reticula_alumnos_academico where anio_ingreso != 0 and anio_ingreso  <= year(now())order by anio_ingreso asc;";
                objAccesoDatos.consulta = "select distinct anio_ingreso from `tray-acad`.vw_reticula_alumnos_academico where anio_ingreso >= 1998 and anio_ingreso  <= year(now())order by anio_ingreso asc;";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {

                    while (reader.Read())
                    {

                        lstAnio.Add(reader.GetInt16(0).ToString());
                    }
                }
                return lstAnio;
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

        //Recupera las carreras que tiene el combo
        public List<String> getCarrera()
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<String> lstCarrera = new List<String>();
            try
            {
                objAccesoDatos.consulta = "select  distinct carrera_nombre from `tray-acad`.vw_reticula_alumnos_academico where carrera_nombre != ('PENDIENTE') and carrera_nombre != ('INGENIERIA TECNICA INDUSTRIAL') and carrera_nombre != 'INGENIERIA TECNICA ELECTRONICA' and carrera_nombre != 'INGENIERIA INFORMATICA' and carrera_nombre != 'LICENCIATURA EN INFORMATICA' and carrera_nombre != 'INGENIERIA INDUSTRIAL TEXTIL'; ";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {

                    while (reader.Read())
                    {

                        lstCarrera.Add(reader.GetString(0).ToString());
                    }
                }
                return lstCarrera;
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

        //Recupera los alumnos dados de baja temporal(BAJAS TEMPORALES)
        public int getBTxSemestre(string carrera, int ingreso, int periodo, int anio, int semestre)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);

            try
            {
                objAccesoDatos.consulta = "call BTxSemestre('" + carrera + "'," + ingreso + "," + periodo + "," + anio + "," + semestre + ");";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        return int.Parse(reader.GetString(0).ToString());
                    }
                }
                return -1;
            }

            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return -1;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }

        //Recupera materias aprobadas
        public int getMateriasAprobacionSuma(string carrera, int ingreso, int perin, int anio, int periodo, int periodo2)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);

            try
            {
                objAccesoDatos.consulta = "call CalifAprob('" + carrera + "'," + ingreso + "," + perin + "," + anio + "," + periodo + "," + periodo2 + ");";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        return int.Parse(reader.GetString(0).ToString());
                    }
                }
                return -1;
            }
            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return 0;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }

        }

        //Recupera la eficiencia terminal(EFICIENCIA TERMINAL)
        public int getEficienciaTerminal(string carrera, int ingreso, int perin, int anio, int peri)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            try
            {
                objAccesoDatos.consulta = "call EficienciaTerminal('" + carrera + "'," + ingreso + "," + perin + "," + anio + "," + peri + ");";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        return int.Parse(reader.GetString(0).ToString());
                    }
                }
                return -1;
            }
            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return -1;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }

        }

        //Recupera LAS bajas definitivas(BAJAS DEFINITIVAS)
        public int getBD(string carrera, int ingreso, int periodoIng, int per, int anio)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            try
            {
                objAccesoDatos.consulta = "call BD('" + carrera + "'," + ingreso + "," + periodoIng + "," + per + "," + anio + " );";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);
                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        return int.Parse(reader.GetString(0).ToString());
                    }
                }
                return -1;
            }
            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return -2;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }

        }

        //Recupera el promedio de las calificaciones aprobatorias(CALIF FIN APROBACION PROMEDIO)
        public double getCalificacionFinAprob(string carreraAnio, int per, int anio, int semestre)

        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);

            try
            {
                objAccesoDatos.consulta = "call caliFinAprob('" + carreraAnio + "'," + per + "," + anio + "," + semestre + " );";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {

                    while (reader.Read())
                    {

                        return double.Parse(reader.GetString(0).ToString());
                    }
                }
                return -1;
            }
            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return 0;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }

        }

        //Tabla de alumnos generacionales
        public List<clsAlumnos> getTablaAlumnos(int anio, int periodo, string carrera)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<clsAlumnos> lstSemestres = new List<clsAlumnos>();
            try
            {
                objAccesoDatos.consulta = "call AlumnosGeneracional('" + anio + "'," + periodo + ",'" + carrera + " ');";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        clsAlumnos objAlumno = new clsAlumnos(
                            reader.GetString(0),
                            reader.GetString(1),
                            reader.GetString(2),
                            reader.GetString(3)
                        );

                        lstSemestres.Add(objAlumno);
                    }
                }
                return lstSemestres;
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

        //Recupera la Aprobacion
        public int getAprobacion(string carrera, int ingreso, int perin, int anio, int periodo, int periodo2)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);

            try
            {
                objAccesoDatos.consulta = "call Aprobacion('" + carrera + "'," + ingreso + "," + perin + "," + anio + "," + periodo + "," + periodo2 + ");";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        return int.Parse(reader.GetString(0).ToString());
                    }
                }
                return 0;
            }
            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return 0;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }

        }

        //Recupera la Reprobacion
        public int getReprobacion(string carrera, int ingreso, int perin, int anio, int periodo, int periodo2)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            try
            {
                objAccesoDatos.consulta = "call Reprobacion('" + carrera + "'," + ingreso + "," + perin + "," + anio + "," + periodo + "," + periodo2 + ");";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        return int.Parse(reader.GetString(0).ToString());
                    }
                }
                return 0;
            }
            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return 0;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }

        //Recupera todas las materias inscritas
        public int getTMI(string carrera, int ingreso, int perin, int anio, int periodo, int periodo2)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            try
            {
                objAccesoDatos.consulta = "call TMIG('" + carrera + "'," + ingreso + "," + perin + "," + anio + "," + periodo + "," + periodo2 + ");";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        return int.Parse(reader.GetString(0).ToString());
                    }
                }
                return 0;
            }
            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return 0;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }

        //Recupera todas las materias reprobadas
        public int getTMR(string carrera, int ingreso, int perin, int anio, int periodo, int periodo2)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            try
            {
                objAccesoDatos.consulta = "call TMRG('" + carrera + "'," + ingreso + "," + perin + "," + anio + "," + periodo + "," + periodo2 + ");";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        return int.Parse(reader.GetString(0).ToString());
                    }
                }
                return 0;
            }
            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return 0;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }

        //Tabla de alumnos generacionales
        public List<clsMateria> getTablaMaterias(string carrera, int ingreso, int perin, int anio, int per, int per2)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<clsMateria> lstMaterias = new List<clsMateria>();
            try
            {
                objAccesoDatos.consulta = "call TablaMaterias('" + carrera + "'," + ingreso + "," + perin + "," + anio + "," + per + "," + per2 + " );";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        clsMateria objMateria = new clsMateria(
                            reader.GetInt32(0),
                            reader.GetString(1),
                            reader.GetInt32(2)
                        );

                        lstMaterias.Add(objMateria);
                    }
                }
                return lstMaterias;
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

        //Recupera alumnos graduados
        public int getTAE(string carrera, int ingreso, int perin)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            try
            {
                objAccesoDatos.consulta = "call Egresados('" + carrera + "'," + ingreso + "," + perin + ");";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        return int.Parse(reader.GetString(0).ToString());
                    }
                }
                return 0;
            }
            catch (Exception ex)
            {
                Console.WriteLine(ex.Message);
                objAccesoDatos.CerrarConexion();
                return 0;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }

        //Tabla de aspirantes
        public clsAspirantes getTablaAspirantes(string carrera, int ingreso, int perin)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            clsAspirantes objAspirantes;
            try
            {
                objAccesoDatos.consulta = "call Aspirantes('" + carrera + "'," + ingreso + "," + perin + " );";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        return objAspirantes = new clsAspirantes(
                            reader.GetInt32(0),
                            reader.GetInt32(1),
                            reader.GetInt32(2),
                            reader.GetInt32(3),
                            reader.GetInt32(4),
                            reader.GetInt32(5),
                            reader.GetDouble(6)
                        );

                    }
                }
                return null;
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

        //guardar informacion de aspirantes si no existe
        public bool InsertarAspirantes(string carrera, int ingreso, int perin, int fichas, int prope, int acept, int insFicha, int insPrope, int total, double abs)
        {

            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            Int32 id = 0;
            try
            {
                objAccesoDatos.consulta = "Insert Into vw_reticula_aspirantes (carrera, anio_ingreso, periodo_ingreso, fichas, prope, aceptados, inscri_fichas," + 
                    "inscri_prope, total, absorcion) VALUES ('" + carrera + "'," + ingreso + "," + perin + "," + fichas + "," + prope + "," + acept + "," + insFicha + 
                    "," + insPrope + "," + total + "," + abs + ");";
                id = Convert.ToInt32(objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.SCALAR));
                return true;
            }
            catch
            {
                objAccesoDatos.CerrarConexion();
                return false;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }

        //guardar informacion de aspirantes si no existe
        public bool EditarAspirantes(string carrera, int ingreso, int perin, int fichas, int prope, int acept, int insFicha, int insPrope, int total, double abs)
        {

            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            Int32 id = 0;
            try
            {
                objAccesoDatos.consulta = "call EditarAspirantes('" + carrera + "'," + ingreso + "," + perin + "," + fichas + "," + prope + "," + acept +
                    "," + insFicha + "," + insPrope + "," + total + "," + abs + " );";
                id = Convert.ToInt32(objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.SCALAR));
                return true;
            }
            catch
            {
                objAccesoDatos.CerrarConexion();
                return false;
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
        }

    }
}



