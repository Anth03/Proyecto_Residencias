using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

using MySql.Data.MySqlClient;
using DATA.COMMON;

namespace DATA.DAOS
{
    public class AutenticacionAdminDao
    {

        /// <summary>
        /// Autenticacion de usuarios de la plataforma de administración
        /// </summary>
        /// <param name="user">usuario</param>
        /// <param name="pass">contraseña</param>
        /// <returns></returns>
        public Roles autenticar(string user, string pass)
        {
            AccesoDatosMySQL objAccesoDatos = new AccesoDatosMySQL(false);
            Roles result = 0;
            String resultquery;

            try
            {
                objAccesoDatos.consulta = "select rol from usuarios where username=@user;";

                objAccesoDatos.parametros.Add(new MySqlParameter("@user", user));
                resultquery = (String) objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.SCALAR);
                if (!String.IsNullOrEmpty(resultquery))
                {
                    Roles rol = (Roles)Enum.Parse(typeof(Roles), resultquery, true);

                    objAccesoDatos.consulta = "select AES_DECRYPT(password, @key ) from usuarios where username = @user;";
                    objAccesoDatos.parametros.Add(new MySqlParameter("@key", rol.ToString()));

                    string cadena = BinaryToText((byte[])objAccesoDatos.EjecutarCommand(ENUM_EXECUTECOMMAND.SCALAR));

                    if (pass.Equals(cadena))
                    {
                        result = rol;
                    }
                }
            }
            finally
            {
                objAccesoDatos.CerrarConexion();
            }
            return result;
        }

        private string BinaryToText(byte[] data)
        {
            return Encoding.UTF8.GetString(data);
        }
    }
}
