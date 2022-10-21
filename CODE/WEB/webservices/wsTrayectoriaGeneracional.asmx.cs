using DATA.DAOS;
using DATA.ImportarConexion;
using MODEL;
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
    /// Descripción breve de wsTrayectoriaGeneracional
    /// </summary>
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    // Para permitir que se llame a este servicio web desde un script, usando ASP.NET AJAX, quite la marca de comentario de la línea siguiente. 
    [System.Web.Script.Services.ScriptService]
    public class wsTrayectoriaGeneracional : System.Web.Services.WebService
    {
        /* intercambia los datos de la base de datos que estan en el .dao al js, sirve para intercambiar datos entre aplicaciones.*/

        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getAnio()
        {
            String strJSON = "";
            try
            {
                List<String> lstLista = new DaoGeneracional().getAnio();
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
        public string getSemestres()
        {
            String strJSON = "";
            try
            {
                List<String> lstLista = new DaoGeneracional().getSemestres();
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
        public string getCarrera()
        {
            String strJSON = "";
            try
            {
                List<String> lstLista = new DaoGeneracional().getCarrera();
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
        public string getCalificacionFinAprob(string carreraAnio, int per, int anio, int semestre)
        {
            String strJSON = "";
            try
            {
                double total = new DaoGeneracional().getCalificacionFinAprob(carreraAnio, per, anio, semestre);
                strJSON = (new JavaScriptSerializer()).Serialize(total);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }


        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getBTxSemestre(string carreraAnio,int periodo, int anio, int semestre)
        {
            String strJSON = "";
            try
            {
                int total = new DaoGeneracional().getBTxSemestre(carreraAnio,periodo, anio, semestre);
                strJSON = (new JavaScriptSerializer()).Serialize(total);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }


        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getEficienciaTerminal(string carreraAnio, int semestre, int anio, int peri)
        {
            String strJSON = "";
            try
            {
                int total = new DaoGeneracional().getEficienciaTerminal(carreraAnio, semestre, anio, peri);
                strJSON = (new JavaScriptSerializer()).Serialize(total);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }


        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getBD(string carreraAnio, int periodoIng, int anio, int per)
        {
            String strJSON = "";
            try
            {
                int total = new DaoGeneracional().getBD(carreraAnio, periodoIng, anio, per);
                strJSON = (new JavaScriptSerializer()).Serialize(total);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }


        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getTablaAlumnos(int anio, int periodo, string carrera)
        {
            String strJSON = "";
            try
            {
                List<String> lstLista = new DaoGeneracional().getTablaAlumnos(anio, periodo, carrera);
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
        public string getDeserciones(string carreraAnio, int periodo, int semestreTermino, int anioTermino)
        {
            String strJSON = "";
            try
            {
                int total = new DaoGeneracional().getDeserciones(carreraAnio, periodo, semestreTermino, anioTermino);
                strJSON = (new JavaScriptSerializer()).Serialize(total);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }

        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getMateriasAprobacionSuma(string carreraAnio, int anio, int periodo, int semestre)
        {
            String strJSON = "";
            try
            {
                double total = new DaoGeneracional().getMateriasAprobacionSuma(carreraAnio, anio, periodo, semestre);
                strJSON = (new JavaScriptSerializer()).Serialize(total);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }


        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getAprobacion(string carreraAnio, int semestre, int anio, int periodo)
        {
            String strJSON = "";
            try
            {
                double total = new DaoGeneracional().getAprobacion(carreraAnio, semestre, anio, periodo);
                strJSON = (new JavaScriptSerializer()).Serialize(total);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }



        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getReprobacion(string carreraAnio, int semestre, int anio, int periodo)
        {
            String strJSON = "";
            try
            {
                double total = new DaoGeneracional().getReprobacion(carreraAnio, semestre, anio, periodo);
                strJSON = (new JavaScriptSerializer()).Serialize(total);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }

    }
}
