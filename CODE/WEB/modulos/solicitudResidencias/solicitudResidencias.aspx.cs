using System;
using System.Web;

namespace WEB.modulos.solicitudResidencias
{
    public partial class solicitudResidencias : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Verificar que el alumno tenga sesion activa
            if (Session[SessionVariables.AlumnoResidenteNC] == null)
            {
                Response.Redirect("accesoResidencias.aspx");
                return;
            }
        }
    }
}
