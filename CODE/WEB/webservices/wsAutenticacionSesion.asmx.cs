using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;

using MODEL;
using DATA.DAOS;
using DATA.COMMON;

namespace WEB.webservices
{
    /// <summary>
    /// Descripción breve de wsAcceso
    /// </summary>
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    // Para permitir que se llame a este servicio web desde un script, usando ASP.NET AJAX, quite la marca de comentario de la línea siguiente. 
    //[System.Web.Script.Services.ScriptService]
    public class wsAcceso : System.Web.Services.WebService
    {

        [WebMethod(EnableSession = true)]
        public bool autenticar(string user, string pass)
        {
            AutenticacionDao dao = new AutenticacionDao();
            Roles result = Roles.NINGUNO;
            try
            {
                result = dao.autenticar(user, pass);
                if (result != 0)
                {
                    Session.Add(SessionVariables.UsuarioAutenticado, user);
                    Session.Add(SessionVariables.UsuarioAutenticadoRol, result.ToString());
                }
            }
            catch (Exception e)
            {
                throw e;
            }
            finally
            {
                dao = null;
            }

            return (result != 0 ? true : false);
        }

        [WebMethod(EnableSession = true)]
        public void cerrarSesion()
        {

            try
            {
                Session.Remove(SessionVariables.UsuarioAutenticado);
                Session.Remove(SessionVariables.UsuarioAutenticadoRol);
            }
            catch (Exception e)
            {
                throw e;
            }

        }
    }
}
