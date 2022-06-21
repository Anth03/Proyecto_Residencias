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
        public void registrar(String JsonUser)
        {
            UsuarioDAO dao = new UsuarioDAO();
            Int32 result = 0;
            try
            {
                Usuario objUsuario = null;
                objUsuario = new JavaScriptSerializer().Deserialize<Usuario>(JsonUser);

                //result = dao.registrar(objUsuario.Username, objUsuario.Password, (DATA.COMMON.Roles) objUsuario.Rol);
                if (result != 0)
                {
                    Session.Add(SessionVariables.UsuarioAutenticado, objUsuario.Username);
                    Session.Add(SessionVariables.UsuarioAutenticadoRol , result);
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
        }

        [WebMethod(EnableSession = true)]
        public bool actualizar(String jsonPojo)
        {
            //if (!((bool)Session["acceso"])) { return String.Empty; }

            bool result = false;
            Usuario objPojo = null;
            objPojo = (new JavaScriptSerializer()).Deserialize<Usuario>(jsonPojo); //Sin Newtonsoft
            try
            {
                //result = new UsuarioDAO().actualizar(objPojo.Id, objPojo.Nombre, objPojo.Email, objPojo.FechaNacimiento);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return result;
        }

        [WebMethod(EnableSession = true)]
        public bool cambiarUserPasswordRol(String jsonPojo)
        {
            //if (!((bool)Session["acceso"])) { return String.Empty; }

            bool result = false;
            Usuario objPojo = null;
            objPojo = (new JavaScriptSerializer()).Deserialize<Usuario>(jsonPojo); //Sin Newtonsoft
            try
            {
                //result = new UsuarioDAO().cambiarUserPasswordRol(objPojo.Id, objPojo.Username, objPojo.Password, (DATA.COMMON.Roles) objPojo.Rol);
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
            //if (!((bool)Session["acceso"])) { return String.Empty; }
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

        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getTodos()
        {
            //if (!((bool)Session["acceso"])) { return String.Empty; }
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
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getUno(int id)
        {
            //if (!((bool)Session["acceso"])) { return String.Empty; }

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

    }
}