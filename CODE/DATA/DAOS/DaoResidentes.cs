using DATA.COMMON;
using DATA.ImportarConexion;
using MySql.Data.MySqlClient;
using System;
using System.Collections.Generic;

namespace DATA.DAOS
{
    public class DaoResidentes
    {
        // Alumnos en semestre 9 o superior (candidatos / en residencias)
        public List<clsAlumnos> getAlumnosEnResidencias(string carrera)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<clsAlumnos> lst = new List<clsAlumnos>();
            try
            {
                string sql = "SELECT matricula, nombre, ape_paterno, ape_materno, carrera_nombre, sem_actual_alu, estatus_alu, anio_ingreso " +
                             "FROM vw_reticula_alumnos_academico " +
                             "WHERE sem_actual_alu >= 9";

                if (!string.IsNullOrEmpty(carrera))
                    sql += " AND carrera_nombre = '" + carrera.Replace("'", "''") + "'";

                sql += " ORDER BY carrera_nombre, sem_actual_alu DESC, ape_paterno, nombre";

                objAccesoDatos.consulta = sql;
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        clsAlumnos obj = new clsAlumnos();
                        if (!reader.IsDBNull(0)) obj.pMatricula      = reader.GetString(0);
                        if (!reader.IsDBNull(1)) obj.pNombre         = reader.GetString(1);
                        if (!reader.IsDBNull(2)) obj.pApe_paterno    = reader.GetString(2);
                        if (!reader.IsDBNull(3)) obj.pApe_mterno     = reader.GetString(3);
                        if (!reader.IsDBNull(4)) obj.pCarrera_mobre  = reader.GetString(4);
                        if (!reader.IsDBNull(5)) obj.pSem_actual_alu = reader.GetByte(5);
                        if (!reader.IsDBNull(6)) obj.pEstatus_alu    = reader.GetString(6);
                        if (!reader.IsDBNull(7)) obj.pAnio_ingreso   = reader.GetString(7);
                        lst.Add(obj);
                    }
                }
                return lst;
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

        // Alumnos egresados
        public List<clsAlumnos> getEgresados(string carrera)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<clsAlumnos> lst = new List<clsAlumnos>();
            try
            {
                string sql = "SELECT matricula, nombre, ape_paterno, ape_materno, carrera_nombre, sem_actual_alu, estatus_alu, anio_ingreso " +
                             "FROM vw_reticula_alumnos_academico " +
                             "WHERE estatus_alu LIKE '%EGRES%'";

                if (!string.IsNullOrEmpty(carrera))
                    sql += " AND carrera_nombre = '" + carrera.Replace("'", "''") + "'";

                sql += " ORDER BY carrera_nombre, ape_paterno, nombre";

                objAccesoDatos.consulta = sql;
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {
                    while (reader.Read())
                    {
                        clsAlumnos obj = new clsAlumnos();
                        if (!reader.IsDBNull(0)) obj.pMatricula      = reader.GetString(0);
                        if (!reader.IsDBNull(1)) obj.pNombre         = reader.GetString(1);
                        if (!reader.IsDBNull(2)) obj.pApe_paterno    = reader.GetString(2);
                        if (!reader.IsDBNull(3)) obj.pApe_mterno     = reader.GetString(3);
                        if (!reader.IsDBNull(4)) obj.pCarrera_mobre  = reader.GetString(4);
                        if (!reader.IsDBNull(5)) obj.pSem_actual_alu = reader.GetByte(5);
                        if (!reader.IsDBNull(6)) obj.pEstatus_alu    = reader.GetString(6);
                        if (!reader.IsDBNull(7)) obj.pAnio_ingreso   = reader.GetString(7);
                        lst.Add(obj);
                    }
                }
                return lst;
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
