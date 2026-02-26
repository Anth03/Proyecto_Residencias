using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DATA.ImportarConexion
{
    public class clsSolicitudResidencias
    {
        // Datos del residente
        public String pNombreResidente { get; set; }
        public String pNoControl { get; set; }
        public String pCarrera { get; set; }
        public String pSemestre { get; set; }
        public String pDomicilio { get; set; }
        public String pColonia { get; set; }
        public String pCiudad { get; set; }
        public String pCP { get; set; }
        public String pEmail { get; set; }
        public String pTelefono { get; set; }
        public String pSeguridadSocial { get; set; }
        public String pNoSeguroSocial { get; set; }

        // Información de residencia
        public String pLugar { get; set; }
        public String pFecha { get; set; }
        public String pPeriodo { get; set; }
        public String pNumResiduentes { get; set; }
        public String pNombreProyecto { get; set; }
        public String pOpcionElegida { get; set; }

        // Datos de empresa
        public String pNombreEmpresa { get; set; }
        public String pRFC { get; set; }
        public String pGiroEmpresa { get; set; }
        public String pDomicilioEmpresa { get; set; }
        public String pColoniaEmpresa { get; set; }
        public String pCiudadEmpresa { get; set; }
        public String pCPEmpresa { get; set; }
        public String pTelefonoEmpresa { get; set; }
        public String pMisionEmpresa { get; set; }

        // Involucrados
        public String pNombreTitular { get; set; }
        public String pPuestoTitular { get; set; }
        public String pNombreAsesor { get; set; }
        public String pPuestoAsesor { get; set; }
        public String pNombreAsesorExterno { get; set; }
        public String pPuestoAsesorExterno { get; set; }

        // Constructor sin parámetros
        public clsSolicitudResidencias()
        {
        }

        // Constructor con parámetros
        public clsSolicitudResidencias(
            String pNombreResidente, String pNoControl, String pCarrera, String pSemestre,
            String pDomicilio, String pColonia, String pCiudad, String pCP, String pEmail, String pTelefono,
            String pLugar, String pFecha, String pPeriodo, String pNumResiduentes, String pNombreProyecto, String pOpcionElegida,
            String pNombreEmpresa, String pRFC, String pGiroEmpresa, String pDomicilioEmpresa, String pColoniaEmpresa,
            String pCiudadEmpresa, String pCPEmpresa, String pTelefonoEmpresa, String pMisionEmpresa,
            String pNombreTitular, String pPuestoTitular, String pNombreAsesor, String pPuestoAsesor,
            String pNombreAsesorExterno, String pPuestoAsesorExterno)
        {
            this.pNombreResidente = pNombreResidente;
            this.pNoControl = pNoControl;
            this.pCarrera = pCarrera;
            this.pSemestre = pSemestre;
            this.pDomicilio = pDomicilio;
            this.pColonia = pColonia;
            this.pCiudad = pCiudad;
            this.pCP = pCP;
            this.pEmail = pEmail;
            this.pTelefono = pTelefono;

            this.pLugar = pLugar;
            this.pFecha = pFecha;
            this.pPeriodo = pPeriodo;
            this.pNumResiduentes = pNumResiduentes;
            this.pNombreProyecto = pNombreProyecto;
            this.pOpcionElegida = pOpcionElegida;

            this.pNombreEmpresa = pNombreEmpresa;
            this.pRFC = pRFC;
            this.pGiroEmpresa = pGiroEmpresa;
            this.pDomicilioEmpresa = pDomicilioEmpresa;
            this.pColoniaEmpresa = pColoniaEmpresa;
            this.pCiudadEmpresa = pCiudadEmpresa;
            this.pCPEmpresa = pCPEmpresa;
            this.pTelefonoEmpresa = pTelefonoEmpresa;
            this.pMisionEmpresa = pMisionEmpresa;

            this.pNombreTitular = pNombreTitular;
            this.pPuestoTitular = pPuestoTitular;
            this.pNombreAsesor = pNombreAsesor;
            this.pPuestoAsesor = pPuestoAsesor;
            this.pNombreAsesorExterno = pNombreAsesorExterno;
            this.pPuestoAsesorExterno = pPuestoAsesorExterno;
        }
    }
}
