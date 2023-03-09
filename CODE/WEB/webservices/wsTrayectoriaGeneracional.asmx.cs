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

        //Año de los combos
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

        // Semestre de los combos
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

        // Carrera de los combos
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

        // Calificaciones aprobatorias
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

        // Bajas temporales
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getBTxSemestre(string carrera, int ingreso,int periodo, int anio, int semestre)
        {
            String strJSON = "";
            try
            {
                int total = new DaoGeneracional().getBTxSemestre(carrera,ingreso,periodo, anio, semestre);
                strJSON = (new JavaScriptSerializer()).Serialize(total);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }

        // Eficiencia terminal
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getEficienciaTerminal(string carrera, int ingreso, int perin, int anio, int peri)
        {
            String strJSON = "";
            try
            {
                int total = new DaoGeneracional().getEficienciaTerminal(carrera, ingreso, perin, anio, peri);
                strJSON = (new JavaScriptSerializer()).Serialize(total);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }

        // Bajas definitivas
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getBD(string carrera, int ingreso, int periodoIng, int per, int anio)
        {
            String strJSON = "";
            try
            {
                int total = new DaoGeneracional().getBD(carrera, ingreso, periodoIng, per, anio);
                strJSON = (new JavaScriptSerializer()).Serialize(total);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }

        // Tabla de estudiantes
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getTablaAlumnos(int anio, int periodo, string carrera)
        {
            String strJSON = "";
            try
            {
                List<clsAlumnos> lstLista = new DaoGeneracional().getTablaAlumnos(anio, periodo, carrera);
                strJSON = (new JavaScriptSerializer()).Serialize(lstLista);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }

        // Tabla de materias
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getTablaMaterias(string carrera, int ingreso, int perin, int anio, int per, int per2)
        {
            String strJSON = "";
            try
            {
                List<clsMateria> lstLista = new DaoGeneracional().getTablaMaterias(carrera, ingreso, perin, anio, per, per2);
                strJSON = (new JavaScriptSerializer()).Serialize(lstLista);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }

        //Materias aprobatorias
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getMateriasAprobacionSuma(string carrera, int ingreso, int perin, int anio, int periodo, int periodo2)
        {
            String strJSON = "";
            try
            {
                double total = new DaoGeneracional().getMateriasAprobacionSuma(carrera, ingreso, perin, anio, periodo, periodo2);
                strJSON = (new JavaScriptSerializer()).Serialize(total);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }

        //Aprobacion
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getAprobacion(string carrera, int ingreso, int perin, int anio, int periodo , int periodo2)
        {
            String strJSON = "";
            try
            {
                double total = new DaoGeneracional().getAprobacion(carrera, ingreso, perin, anio, periodo, periodo2);
                strJSON = (new JavaScriptSerializer()).Serialize(total);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }

        //Reprobacion
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getReprobacion(string carrera, int ingreso, int perin, int anio, int periodo, int periodo2)
        {
            String strJSON = "";
            try
            {
                double total = new DaoGeneracional().getReprobacion(carrera, ingreso, perin, anio, periodo, periodo2);
                strJSON = (new JavaScriptSerializer()).Serialize(total);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }

        //TOTAL MATERIAS INSCRITAS
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getTMI(string carrera, int ingreso, int perin, int anio, int periodo, int periodo2)
        {
            String strJSON = "";
            try
            {
                double total = new DaoGeneracional().getTMI(carrera, ingreso, perin, anio, periodo, periodo2);
                strJSON = (new JavaScriptSerializer()).Serialize(total);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }

        //TOTAL MATERIAS REPROBADAS
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getTMR(string carrera, int ingreso, int perin, int anio, int periodo, int periodo2)
        {
            String strJSON = "";
            try
            {
                double total = new DaoGeneracional().getTMR(carrera, ingreso, perin, anio, periodo, periodo2);
                strJSON = (new JavaScriptSerializer()).Serialize(total);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }

        //TOTAL alumnos egresados
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getTAE(string carrera, int ingreso, int perin)
        {
            String strJSON = "";
            try
            {
                double total = new DaoGeneracional().getTAE(carrera, ingreso, perin);
                strJSON = (new JavaScriptSerializer()).Serialize(total);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }

        // Tabla de aspirantes
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getAspirantes(string carrera, int ingreso, int perin)
        {
            String strJSON = "";
            try
            {
                clsAspirantes lstLista = new DaoGeneracional().getTablaAspirantes(carrera, ingreso, perin);
                strJSON = (new JavaScriptSerializer()).Serialize(lstLista);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }

        // Tabla de aspirantes insercion
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public bool setAspirantes(string carrera, int ingreso, int perin, int fichas, int prope, int acept, int insFicha, int insPrope, int total, double abs)
        {
            bool resultado ;
            try
            {
                resultado = new DaoGeneracional().InsertarAspirantes(carrera, ingreso, perin, fichas, prope, acept, insFicha, insPrope, total, abs);
                
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return resultado;
        }

        // Tabla de aspirantes insercion
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public bool setAspirantesEdit(string carrera, int ingreso, int perin, int fichas, int prope, int acept, int insFicha, int insPrope, int total, double abs)
        {
            bool resultado;
            try
            {
                resultado = new DaoGeneracional().EditarAspirantes(carrera, ingreso, perin, fichas, prope, acept, insFicha, insPrope, total, abs);

            }
            catch (Exception ex)
            {
                throw ex;
            }
            return resultado;
        }

    }
}
