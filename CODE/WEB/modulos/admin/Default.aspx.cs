using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WEB.modulos.admin
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            String user = Convert.ToString(Session[SessionVariables.UsuarioAutenticado]);
            String rol = Convert.ToString(Session[SessionVariables.UsuarioAutenticadoRol]);

            //Mostrar u ocultar los menús conforme al rol que presente el usuario registrado.
            //this.accesoAdministrarUsuarios.Visible = (rol.Equals(DATA.COMMON.Roles.ADMINISTRADOR.ToString()));
            //this.accesoOtroModulo.Visible = (rol.Equals(DATA.COMMON.Roles.ADMINISTRADOR.ToString()) || rol.Equals(DATA.COMMON.Roles.USUARIO.ToString()));
        }
    }
}