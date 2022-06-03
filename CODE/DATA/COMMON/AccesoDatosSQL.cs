using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using MySql.Data.MySqlClient;
using System.Data;
using System.Data.SqlClient;
//using CONEXION_DATOS;

namespace DATA.COMMON
{
    public class AccesoDatosSQL
    {
        private SqlTransaction sqlTransaccion; //Contiene la transacción que se ejecutará en la base de datos
        private SqlConnection sqlConexion= new SqlConnection();
        private Boolean blnUsarTransaccion = false; //Indica si se utilizará o no transacción al realizar una operación
                                                    //sobre la base de datos
        public List<SqlParameter> parametros { get; set; }

        //Variables para las propiedades
        private String _consulta;


        public String consulta
        {
            // Store the value in the field.
            set { _consulta = value; }
        }

    

        public AccesoDatosSQL(Boolean conTransaccion)
        {
            try
            {
                //Construye la cadena de conexion, con los parámetros de configuración
                sqlConexion = new SqlConnection(
                    "Data Source=" + ConfiguracionServidorSQL.G_SERVER + ";" +
                    "Initial Catalog=" + ConfiguracionServidorSQL.G_DATABASE + ";" +
                    "User ID=" + ConfiguracionServidorSQL.G_USER_ID + ";" +
                    "Password=" + ConfiguracionServidorSQL.G_USER_PWD+";");

                //Carga la variable local para indicar si se utilizará o no transacción
                //para el acceso a la base de datos.
                blnUsarTransaccion = conTransaccion;


                //Abre la conexión a la base de datos
                AbrirConexion();

                parametros = new List<SqlParameter>();
            }
            catch (Exception exceptionErr)
            {
                throw new System.Exception(exceptionErr.Message,
                exceptionErr.InnerException);
            }
        }
        private void AbrirConexion()
        {
            try
            {
                //Verifica que la conexión esté cerrada para que sea abierta
                if (sqlConexion.State == ConnectionState.Closed)
                {
                    sqlConexion.Open();
                    //Verifica si se establecerá la conexión con manejo de transacciones.
                    if (blnUsarTransaccion)
                    {
                        sqlTransaccion = sqlConexion.BeginTransaction(IsolationLevel.ReadCommitted);
                    }
                }
            }
            catch (SqlException OleDbExceptionErr)
            {
                throw new System.Exception(OleDbExceptionErr.Number + "-" + OleDbExceptionErr.Message, OleDbExceptionErr.InnerException);
            }
            catch (InvalidOperationException InvalidOperationExceptionErr)
            {
                throw new System.Exception(InvalidOperationExceptionErr.Message,
                InvalidOperationExceptionErr.InnerException);
            }


        }

        public void CerrarConexion()
        {
            if (sqlConexion.State == ConnectionState.Open)
            {
                if (blnUsarTransaccion)
                {
                    sqlTransaccion.Commit();
                    sqlConexion.Close();
                }
                else
                {
                    sqlConexion.Close();
                }
            }
        }

        public void rollBackTransaction()
        {
            if (!blnUsarTransaccion)
            {
                return;
            }
            if (sqlConexion.State == ConnectionState.Open)
            {
                sqlTransaccion.Rollback();
                sqlConexion.Close();
            }
        }

        private void commitTransaction()
        {
            if (!blnUsarTransaccion)
            {
                return;
            }
            if (sqlConexion.State == ConnectionState.Open)
            {
                sqlTransaccion.Commit();
                sqlConexion.Close();
            }
        }

        private SqlCommand inicializarCommand()
        {
            SqlCommand sqlComando;
            try
            {
                //Inicializa el comando con el valor actual de la consulta (propiedad)
                //y de acuerdo a la conexión activa
                sqlComando = new SqlCommand(_consulta, sqlConexion);
                if (blnUsarTransaccion)
                {
                    sqlComando.Transaction = sqlTransaccion;
                }

                if (parametros.Count > 0)
                {
                    sqlComando.Parameters.AddRange(parametros.ToArray());
                }
                return sqlComando;
            }
            catch (SqlException ExceptionErr)
            {
                //Deshace la transacción activa en caso de error
                if (blnUsarTransaccion)
                {
                    sqlTransaccion.Rollback();
                }
                throw new System.Exception(ExceptionErr.Number + "-" + ExceptionErr.Message, ExceptionErr.InnerException);
            }
        }

        public Object EjecutarCommand(ENUM_EXECUTECOMMAND tipoComando)
        {
            SqlCommand sqlComando = null;

            try
            {
                //Configura el comando
                sqlComando = inicializarCommand();

                //Ejecuta el comando de acuerdo al tipo que se indica en el parámetro
                if (tipoComando == ENUM_EXECUTECOMMAND.NONQUERY)
                {
                    return sqlComando.ExecuteNonQuery();
                }
                else if (tipoComando == ENUM_EXECUTECOMMAND.SCALAR)
                {
                    return sqlComando.ExecuteScalar();
                }
                else
                {
                    return sqlComando.ExecuteReader();
                }

            }
            catch (SqlException ExceptionErr)
            {
                //Deshace la transacción activa en caso de error
                if (blnUsarTransaccion)
                {
                    rollBackTransaction();
                }
                throw new System.Exception(ExceptionErr.Number + "-" + ExceptionErr.Message, ExceptionErr.InnerException);
            }
            finally
            {
                sqlComando.Dispose();
                sqlComando = null;
            }

        }
    }
}
