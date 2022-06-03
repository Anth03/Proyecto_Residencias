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
    /// Descripción breve de wsTrayectoriaIndividual
    /// </summary>
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    // Para permitir que se llame a este servicio web desde un script, usando ASP.NET AJAX, quite la marca de comentario de la línea siguiente. 
   [System.Web.Script.Services.ScriptService]
    public class wsTrayectoriaIndividual : System.Web.Services.WebService
    {

        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string Kardex(String matricula)
        {
            String strJSON = "";
            try
            {
                List<clsKardex> lstLista = new DaoTrayectoria().getKardexAlumno(matricula); 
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
        public string TraerAlumnos(String matricula)
        {
            String strJSON = "";
            try
            {
                List<clsAlumnos> lstLista = new DaoTrayectoria().getAlumnos(matricula);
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
        public string Cursos(String matricula)
        {
            String strJSON = "";
            try
            {
                List<clsTrayectoriaActualCursos> lstCurso = new DaoTrayectoria().getCursos(matricula);
                strJSON = (new JavaScriptSerializer()).Serialize(lstCurso);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }



        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string TotalAprobadas(String matricula)
        {
            String strJSON = "";
            try
            {
                List<clsMatAprobadas> lstCurso = new DaoTrayectoria().getMateriasAprobadas(matricula);
                strJSON = (new JavaScriptSerializer()).Serialize(lstCurso);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }


        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string SumaPromedio(String matricula)
        {
            String strJSON = "";
            try
            {
                List<clspromedio> lstCurso = new DaoTrayectoria().getSumaCalf(matricula);
                strJSON = (new JavaScriptSerializer()).Serialize(lstCurso);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }



        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string ReticulaCrdts(String matricula)
        {
            String strJSON = "";
            try
            {
                List<clsCreditosReticula> lstRet = new DaoTrayectoria().getReticulaCreditos(matricula);
                strJSON = (new JavaScriptSerializer()).Serialize(lstRet);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }


        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string Creditos_contados(String matricula)
        {
            String strJSON = "";
            try
            {
                List<clsCreditosContabilizados> lstRet = new DaoTrayectoria().getCreditosContabilizados(matricula);
                strJSON = (new JavaScriptSerializer()).Serialize(lstRet);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }




        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string Creditos_contados_totales(String matricula)
        {
            String strJSON = "";
            try
            {
                List<clsCreditosContabilizados> lstRet = new DaoTrayectoria().getCreditosContabilizados_totales(matricula);
                strJSON = (new JavaScriptSerializer()).Serialize(lstRet);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }


        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string totalRepesAcumuladas(String matricula)
        {
            String strJSON = "";
            try
            {
                List<clsAcumuladosyPendientes> lstCurso = new DaoTrayectoria().getRepeacumulada(matricula);
                strJSON = (new JavaScriptSerializer()).Serialize(lstCurso);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }




        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string totalRepesPendientes(String matricula)
        {
            String strJSON = "";
            try
            {
                List<clsAcumuladosyPendientes> lstCurso = new DaoTrayectoria().getPendientes(matricula);
                strJSON = (new JavaScriptSerializer()).Serialize(lstCurso);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }




        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string totalEspecialesAcum(String matricula)
        {
            String strJSON = "";
            try
            {
                List<clsAcumuladosyPendientes> lstCurso = new DaoTrayectoria().getEspecialesAcumuladas(matricula);
                strJSON = (new JavaScriptSerializer()).Serialize(lstCurso);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }






        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string totalEspecialesPen(String matricula)
        {
            String strJSON = "";
            try
            {
                List<clsAcumuladosyPendientes> lstCurso = new DaoTrayectoria().getEspPendientes(matricula);
                strJSON = (new JavaScriptSerializer()).Serialize(lstCurso);
            }
            catch (Exception ex)
            {
                throw ex;
            }
            return strJSON;
        }




    }


}
