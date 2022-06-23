
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

using MySql.Data.MySqlClient;
using MODEL;
using DATA.COMMON;

namespace DATA.DAOS
{
    public class UsuarioDAO
    {

        public Usuario getUno(int id)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            Usuario pojo = null;
            try
            {
                objAccesoDatos.consulta = "SELECT id, username, AES_DECRYPT( password, rol ) as password, rol FROM usuarios WHERE id = @id;";
                objAccesoDatos.parametros.Add(new MySqlParameter("@id", id));

                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.Read())
                    pojo = new Usuario(reader.GetInt16("id"), 
                                       reader.GetString("username"), 
                                       reader.GetString("password"), 
                                       reader.GetString("rol"));
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
            return pojo;
        }

        public List<Usuario> getTodos()
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<Usuario> lstObjetos = null;

            try
            {
                objAccesoDatos.consulta = "SELECT id, username, password, rol FROM usuarios;";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);

                if (reader.HasRows)
                {
                    lstObjetos = new List<Usuario>();
                    while (reader.Read())
                    {
                        Usuario usr = new Usuario();
                        usr.Id = !reader.IsDBNull(reader.GetOrdinal("id")) ? reader.GetInt32("id") : 0;
                        usr.Username = !reader.IsDBNull(reader.GetOrdinal("username")) ? reader.GetString("username") : String.Empty;
                        usr.Password = !reader.IsDBNull(reader.GetOrdinal("password")) ? reader.GetString("password") : String.Empty;
                        usr.Rol = !reader.IsDBNull(reader.GetOrdinal("rol")) ? reader.GetString("rol") : String.Empty;
                        lstObjetos.Add(usr);
                    }
                }
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
            return lstObjetos;
        }

        public Int32 insertar(Usuario objPojo)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            Int32 id = 0;

            try
            {
                objAccesoDatos.consulta = "INSERT INTO usuarios (username, password, rol) " +
                "VALUES (@nom, AES_ENCRYPT( @pass,@key), @rol); SELECT LAST_INSERT_ID();";
                objAccesoDatos.parametros.Add(new MySqlParameter("@nom", objPojo.Username));
                objAccesoDatos.parametros.Add(new MySqlParameter("@pass", objPojo.Password));
                objAccesoDatos.parametros.Add(new MySqlParameter("@rol", objPojo.Rol));
                objAccesoDatos.parametros.Add(new MySqlParameter("@key", objPojo.Rol));
                id = Convert.ToInt32(objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.SCALAR));
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
            return id;
        }

        public bool actualizar(Usuario objPojo)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            int rowsAfected = 0;
            try
            {
                objAccesoDatos.consulta = "UPDATE usuarios " +
                     "SET username = @nom, " +
                        " password = AES_ENCRYPT( @pass,@key), " + 
                        " rol = @rol " +
                        " WHERE id = @id";

                objAccesoDatos.parametros.Add(new MySqlParameter("@nom", objPojo.Username));
                objAccesoDatos.parametros.Add(new MySqlParameter("@pass", objPojo.Password));
                objAccesoDatos.parametros.Add(new MySqlParameter("@rol", objPojo.Rol));
                objAccesoDatos.parametros.Add(new MySqlParameter("@key", objPojo.Rol));
                objAccesoDatos.parametros.Add(new MySqlParameter("@id", objPojo.Id));

                rowsAfected = (int)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.NONQUERY);
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
            return (rowsAfected > 0); //verdadero si se modificó     
        }

        public bool eliminar(int id)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            int rowsAfected = 0;
            try
            {
                objAccesoDatos.consulta = "DELETE FROM usuarios WHERE id = @id";
                objAccesoDatos.parametros.Add(new MySqlParameter("@id", id));
                rowsAfected = (int)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.NONQUERY);
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
            return (rowsAfected > 0); //verdadero si se eliminó
        }

    }
}