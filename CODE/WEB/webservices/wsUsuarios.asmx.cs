using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Web.Script.Serialization;
using System.Web.Script.Services;

using MODEL;
using DATA.DAOS;

namespace WEB.webservices
{
    /// <summary>
    /// Descripción breve de wsUsuarios
    /// </summary>
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    // Para permitir que se llame a este servicio web desde un script, usando ASP.NET AJAX, quite la marca de comentario de la línea siguiente. 
    [System.Web.Script.Services.ScriptService]
    public class wsUsuarios : System.Web.Services.WebService
    {

        public wsUsuarios()
        {
            //Elimine la marca de comentario de la línea siguiente si utiliza los componentes diseñados 
            //InitializeComponent(); 
        }

        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getUno(int id)
        {
            //IMPEDIR ACCESO SI NO HAY AUTENTICACION
            if (Session[SessionVariables.UsuarioAutenticado] == null || Session[SessionVariables.UsuarioAutenticadoRol] == null)
            {
                return String.Empty;
            }

            string strJSON = String.Empty;
            try
            {
                Usuario objPojo = new UsuarioDAO().getUno(id);
                if (objPojo != null)
                {
                    strJSON = (new JavaScriptSerializer()).Serialize(objPojo);
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }

            return strJSON;
        }

        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getTodos()
        {
            //IMPEDIR ACCESO SI NO HAY AUTENTICACION
            if (Session[SessionVariables.UsuarioAutenticado] == null || Session[SessionVariables.UsuarioAutenticadoRol] == null)
            {
                return String.Empty;
            }

            String strJSON = "";
            try
            {
                List<Usuario> lstLista = new UsuarioDAO().getTodos();
                strJSON = (new JavaScriptSerializer()).Serialize(lstLista);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }


        [WebMethod(EnableSession = true)]
        public bool insertar(String JsonUser)
        {
            //IMPEDIR ACCESO SI NO HAY AUTENTICACION
            if (Session[SessionVariables.UsuarioAutenticado] == null || Session[SessionVariables.UsuarioAutenticadoRol] == null)
            {
                return false;
            }

            UsuarioDAO dao = new UsuarioDAO();
            Int32 result = 0;
            try
            {
                Usuario objPojo = null;
                objPojo = new JavaScriptSerializer().Deserialize<Usuario>(JsonUser);

                result = dao.insertar(objPojo);
                return (result > 0);
            }
            catch (Exception e)
            {
                throw e;
            }
            finally
            {
                dao = null;
            }
        }

        [WebMethod(EnableSession = true)]
        public bool actualizar(String jsonPojo)
        {
            //IMPEDIR ACCESO SI NO HAY AUTENTICACION
            if (Session[SessionVariables.UsuarioAutenticado] == null || Session[SessionVariables.UsuarioAutenticadoRol] == null)
            {
                return false;
            }

            bool result = false;
            Usuario objPojo = null;
            objPojo = (new JavaScriptSerializer()).Deserialize<Usuario>(jsonPojo); //Sin Newtonsoft
            try
            {
                result = new UsuarioDAO().actualizar(objPojo);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return result;
        }

        [WebMethod(EnableSession = true)]
        public bool eliminar(int id)
        {
            //IMPEDIR ACCESO SI NO HAY AUTENTICACION
            if (Session[SessionVariables.UsuarioAutenticado] == null || Session[SessionVariables.UsuarioAutenticadoRol] == null)
            {
                return false;
            }

            bool result = false;
            try
            {
                result = new UsuarioDAO().eliminar(id);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return result;
        }

    }
}