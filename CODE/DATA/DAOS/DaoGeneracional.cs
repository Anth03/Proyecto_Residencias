using DATA.COMMON;
using System;
using DATA.ImportarConexion;
using MySql.Data.MySqlClient;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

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
                objAccesoDatos.consulta = "SELECT periodo FROM `tray-acad`.vw_reticula_periodos;";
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
                objAccesoDatos.consulta = "select distinct anio_ingreso from `tray-acad`.vw_reticula_alumnos_academico where anio_ingreso != 0 and anio_ingreso  <= year(now())order by anio_ingreso asc;";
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
                objAccesoDatos.consulta = "select  distinct carrera_nombre from `tray-acad`.vw_reticula_alumnos_academico where carrera_nombre != ('PENDIENTE');";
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
        public int getBTxSemestre(string carreraAnio, int periodo, int anio, int semestre)

        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);

            try
            {
                objAccesoDatos.consulta = "call BTxSemestre('" + carreraAnio + "'," + periodo + "," + anio + "," + semestre + ");";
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



        //Recupera las calif aprobatorias(CALIF FIN APROBACION SUMA)
        public int getMateriasAprobacionSuma(string carreraAnio ,int anio,int periodo,int semestre)

        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);

            try
            {
                objAccesoDatos.consulta = "CalifAprob('" + carreraAnio + "'," + anio + "," + periodo + "," + semestre + ");";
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
        public int getEficienciaTerminal(string carreraAnio, int semestre, int anio, int peri)

        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);

            try
            {
                objAccesoDatos.consulta = "call EficienciaTerminal('" + carreraAnio + "'," + semestre + "," + anio + "," + peri + ");";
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
        public int getBD(string carreraAnio,int periodoIng, int anio, int per)

        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);

            try
            {
                objAccesoDatos.consulta = "call BD('" + carreraAnio + "',"+ periodoIng + ","+ anio + "," + per + " );";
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


        
        public List<String> getTablaAlumnos(int anio, int periodo, string carrera)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<String> lstSemestres = new List<String>();
            try
            {
                objAccesoDatos.consulta = "call AlumnosGeneracional('" + anio + "'," + periodo + ",'" + carrera + " ');";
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

        //Recupera el numero de deserciones por generacion
        public int getDeserciones(string carreraAnio,int periodo , int semestreTermino,int anioTermino )

        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);

            try
            {
                objAccesoDatos.consulta = "DesercionXSemestre('" + carreraAnio + "'," + periodo + "," + semestreTermino + "," + anioTermino + ");";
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





        //Aprobacion
        public int getAprobacion(string carreraAnio, int semestre, int anio, int periodo)

        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);

            try
            {
                objAccesoDatos.consulta = "call Aprobacion('" + carreraAnio + "'," + semestre + "," + anio + "," + periodo + ");";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {
                    //DataTable dt = new DataTable();
                    //dt.Load(reader);
                    //int numberOfResults = dt.Rows.Count;
                    int cont = 0; 
                    while (reader.Read()){
                        cont++;
                    }

                    return cont;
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

        //Reprobacion
        public int getReprobacion(string carreraAnio, int semestre, int anio, int periodo)

        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);

            try
            {
                objAccesoDatos.consulta = "call Reprobacion('" + carreraAnio + "'," + semestre + "," + anio + "," + periodo + ");";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {
                    //DataTable dt = new DataTable();
                    //dt.Load(reader);
                    //int numberOfResults = dt.Rows.Count;
                    int cont = 0;
                    while (reader.Read())
                    {
                        cont++;
                    }

                    return cont;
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


    }
}



