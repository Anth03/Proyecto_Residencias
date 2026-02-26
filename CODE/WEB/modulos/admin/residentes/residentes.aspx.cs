using System;
using System.Web.UI;

namespace WEB.modulos.admin.residentes
{
    public partial class residentes : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session[SessionVariables.UsuarioAutenticado] == null)
            {
                Response.Redirect("~/modulos/admin/acceso/acceso.aspx");
            }
        }
    }
}
