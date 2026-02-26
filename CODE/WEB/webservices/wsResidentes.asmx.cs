using DATA.DAOS;
using System;
using System.Collections.Generic;
using System.Web.Script.Serialization;
using System.Web.Script.Services;
using System.Web.Services;

namespace WEB.webservices
{
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    [System.Web.Script.Services.ScriptService]
    public class wsResidentes : System.Web.Services.WebService
    {
        // Alumnos en semestre 9 o superior
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getAlumnosEnResidencias(string carrera)
        {
            try
            {
                var lst = new DaoResidentes().getAlumnosEnResidencias(carrera ?? "");
                var resultado = new List<object>();
                if (lst != null)
                {
                    foreach (var a in lst)
                    {
                        resultado.Add(new
                        {
                            noControl   = a.pMatricula ?? "",
                            nombre      = ((a.pNombre ?? "") + " " + (a.pApe_paterno ?? "") + " " + (a.pApe_mterno ?? "")).Trim(),
                            carrera     = a.pCarrera_mobre ?? "",
                            semestre    = (int)a.pSem_actual_alu,
                            estatus     = a.pEstatus_alu ?? "",
                            anioIngreso = a.pAnio_ingreso ?? ""
                        });
                    }
                }
                return new JavaScriptSerializer().Serialize(resultado);
            }
            catch (Exception ex)
            {
                return new JavaScriptSerializer().Serialize(new { error = ex.Message });
            }
        }

        // Alumnos egresados
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getEgresados(string carrera)
        {
            try
            {
                var lst = new DaoResidentes().getEgresados(carrera ?? "");
                var resultado = new List<object>();
                if (lst != null)
                {
                    foreach (var a in lst)
                    {
                        resultado.Add(new
                        {
                            noControl   = a.pMatricula ?? "",
                            nombre      = ((a.pNombre ?? "") + " " + (a.pApe_paterno ?? "") + " " + (a.pApe_mterno ?? "")).Trim(),
                            carrera     = a.pCarrera_mobre ?? "",
                            semestre    = (int)a.pSem_actual_alu,
                            estatus     = a.pEstatus_alu ?? "",
                            anioIngreso = a.pAnio_ingreso ?? ""
                        });
                    }
                }
                return new JavaScriptSerializer().Serialize(resultado);
            }
            catch (Exception ex)
            {
                return new JavaScriptSerializer().Serialize(new { error = ex.Message });
            }
        }

        // Lista de carreras para el filtro (reutiliza el DAO existente)
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string getCarreras()
        {
            try
            {
                var lst = new DaoGeneracional().getCarrera();
                return new JavaScriptSerializer().Serialize(lst);
            }
            catch (Exception ex)
            {
                return new JavaScriptSerializer().Serialize(new { error = ex.Message });
            }
        }
    }
}
