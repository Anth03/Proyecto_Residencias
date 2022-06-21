using DATA.ImportarConexion;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.Script.Services;
using System.Web.Services;

namespace WEB.webservices
{
    /// <summary>
    /// Descripción breve de wsImportacion
    /// </summary>
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    // Para permitir que se llame a este servicio web desde un script, usando ASP.NET AJAX, quite la marca de comentario de la línea siguiente. 
     [System.Web.Script.Services.ScriptService]
    public class wsImportacion : System.Web.Services.WebService
    {
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public String traerdatos()
        {
            try
            {
                consultas ddsd = new consultas();
                ddsd.LimpiarTablas();

                return "{\"materias\": " + ddsd.getMaterias().Count + ", \"alumnos\": " + ddsd.getAlumnos().Count + ", \"periodos\": " + ddsd.getPeriodos().Count + ", \"kardex\":" + ddsd.getCardex().Count + "}";
           // return "{\"kardex\":" + 555 + ", \"materias\": " + 5 + ", \"alumnos\": " + 1212 + ", \"periodos\": " + ddsd.getAlumnos().Count + "}";

            }
            catch (Exception ex)
            {
                
                throw ex;
            }
         
        }
    }
}