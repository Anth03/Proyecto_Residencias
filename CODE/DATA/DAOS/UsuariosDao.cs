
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
        /// <summary>
        /// Registra un nuevo usuario  en la base de datos
        /// </summary>
        /// <param name="user">Usuario</param>
        /// <param name="pass">Password</param>
        /// <returns></returns>
        public Int32 registrar(String username, String passwd, Roles rol)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            Int32 id = 0;
            try
            {
                objAccesoDatos.consulta = "INSERT INTO usuarios (username, password, rol) " +
                "VALUES (@nom, AES_ENCRYPT( @pass,@key), @rol); SELECT LAST_INSERT_ID();";
                objAccesoDatos.parametros.Add(new MySqlParameter("@nom", username));
                objAccesoDatos.parametros.Add(new MySqlParameter("@pass", passwd));
                objAccesoDatos.parametros.Add(new MySqlParameter("@rol", rol));
                objAccesoDatos.parametros.Add(new MySqlParameter("@key", rol.ToString()));
                id = Convert.ToInt32(objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.SCALAR));
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
            return id;
        }
        public bool actualizar(int id, String nombre, String email, DateTime fechaNacimiento)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            int rowsAfected = 0;
            try
            {
                objAccesoDatos.consulta = "UPDATE usuarios " +
                     "SET nombre = @nombre, email = @email, fecha_nacimiento = @fecha_nacimiento " +
                     "WHERE id = @id";

                objAccesoDatos.parametros.Add(new MySqlParameter("@nombre", nombre));
                objAccesoDatos.parametros.Add(new MySqlParameter("@email", email));
                objAccesoDatos.parametros.Add(new MySqlParameter("@fecha_nacimiento", fechaNacimiento));
                objAccesoDatos.parametros.Add(new MySqlParameter("@id", id));

                rowsAfected = (int)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.NONQUERY);
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
            return (rowsAfected > 0); //verdadero si se modificó     
        }
        public bool cambiarUserPasswordRol(int id, String username, string passwd, Roles rol)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            int rowsAfected = 0;
            try
            {
                objAccesoDatos.consulta = "UPDATE usuarios " +
                     "SET username=@nom, password=AES_ENCRYPT( @pass,@key), rol=@rol " +
                     "WHERE id = @id";
                objAccesoDatos.parametros.Add(new MySqlParameter("@nom", username));
                objAccesoDatos.parametros.Add(new MySqlParameter("@pass", passwd));
                objAccesoDatos.parametros.Add(new MySqlParameter("@rol", rol));
                objAccesoDatos.parametros.Add(new MySqlParameter("@key", rol.ToString()));
                objAccesoDatos.parametros.Add(new MySqlParameter("@id", id));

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
                objAccesoDatos.consulta = "DELETE usuarios WHERE id = @id";
                objAccesoDatos.parametros.Add(new MySqlParameter("@id", id));
                rowsAfected = (int)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.NONQUERY);
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
            return (rowsAfected > 0); //verdadero si se eliminó
        }

        public List<Usuario> getTodos()
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            List<Usuario> lstObjetos = null;
            try
            {
                objAccesoDatos.consulta = "SELECT id, username, nombre, password, email, fecha_nacimiento, rol FROM usuarios;";
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);
                if (reader.HasRows)
                {
                    lstObjetos = new List<Usuario>();
                    while (reader.Read())
                    {
                        Usuario usr = new Usuario();
                        usr.Id = !reader.IsDBNull(reader.GetOrdinal("id")) ? reader.GetInt32("id") : 0;
                        usr.Username = !reader.IsDBNull(reader.GetOrdinal("username")) ? reader.GetString("username") : String.Empty;
                        usr.Nombre = !reader.IsDBNull(reader.GetOrdinal("nombre")) ? reader.GetString("nombre") : String.Empty;
                        usr.Password = !reader.IsDBNull(reader.GetOrdinal("password")) ? reader.GetString("password") : String.Empty;
                        usr.Email = !reader.IsDBNull(reader.GetOrdinal("email")) ? reader.GetString("email") : String.Empty;
                        usr.FechaNacimiento = !reader.IsDBNull(reader.GetOrdinal("fecha_nacimiento")) ? reader.GetDateTime("fecha_nacimiento") : new DateTime();
                        usr.Rol = !reader.IsDBNull(reader.GetOrdinal("rol")) ? reader.GetInt32("rol") : 0;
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
        public Usuario getUno(int id)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            Usuario pojo = null;
            try
            {
                objAccesoDatos.consulta = "SELECT * FROM usuarios WHERE id = @id;";
                objAccesoDatos.parametros.Add(new MySqlParameter("@id", id));
                MySqlDataReader reader = (MySqlDataReader)objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.READER);
                if (reader.Read())
                    pojo = new Usuario(reader.GetInt16("id"), reader.GetString("username"), reader.GetString("nombre"), reader.GetString("password"), reader.GetString("email"), reader.GetDateTime("fecha_nacimiento"), reader.GetInt32("rol"));
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
            return pojo;
        }
    }
}