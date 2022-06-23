using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using DATA;

namespace WEB
{
    public partial class MasterPageAdmin : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //REDIRIGIR A LA PAGINA PRINCIPAL SI NO HAY AUTENTICACION
            if (Session[SessionVariables.UsuarioAutenticado] == null)
            {
                Response.Redirect(Page.ResolveUrl("~/"), true);
            }

            /* COMENTADO TEMPORALMENTE PARA FACILITAR EL DESARROLLO
            String user = Convert.ToString(Session[SessionVariables.UsuarioAutenticadoAdmin]);
            String rol = Convert.ToString(Session[SessionVariables.UsuarioAutenticadoAdminRol]);

            //Si no hay sesión abierta o no se tiene rol, redirigir a login y finalizar
            if (String.IsNullOrEmpty(user) || String.IsNullOrEmpty(rol))
                Response.Redirect(Page.ResolveUrl("~/modulos/admin/acceso/acceso.aspx"), true);
            
            //Mostrar u ocultar los menús conforme al rol que presente el usuario registrado.
            this.mnuAdministrarUsuarios .Visible = (rol.Equals(DATA.DAOS.UsuarioDAO.Roles.SEGUIMIENTO.ToString())|| rol.Equals(DATA.DAOS.UsuarioDAO.Roles.TODO.ToString()));
            this.mnuModulo2.Visible = (rol.Equals(DATA.DAOS.UsuarioDAO.Roles.TODO.ToString()));
            */
        }


    }
}