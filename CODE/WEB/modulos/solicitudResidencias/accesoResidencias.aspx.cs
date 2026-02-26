using System;
using System.Web;

namespace WEB.modulos.solicitudResidencias
{
    public partial class accesoResidencias : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Siempre limpiar sesion anterior al entrar a esta pagina
            // para que cada alumno tenga que verificar su No. de Control
            Session.Remove(SessionVariables.AlumnoResidenteNC);
            Session.Remove(SessionVariables.AlumnoResidenteNombre);
            Session.Remove(SessionVariables.AlumnoResidenteCarrera);
        }
    }
}
