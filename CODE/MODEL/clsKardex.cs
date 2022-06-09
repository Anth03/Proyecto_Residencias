using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DATA.ImportarConexion
{
    public class clsKardex
    {
        public string pCve{ get; set; }
        public string pOficial{ get; set; }
        public string pMateria{ get; set; }
        public byte pCdts{ get; set; }
        public int pCalif{ get; set; }
        public string pAcreditacion{ get; set; }
        public byte pSemestrePrimera{ get; set; }
        public string pPeriodoPrimera{ get; set; }
        public int pAnioPrimera{ get; set; }
        public string pSemestreSegunda { get; set; }
        public string pPeriodoSegunda{ get; set; }
        public string pAnioSegunda { get; set; }
        public string pSemestreTercera { get; set; }
        public string pPeriodoTercera{ get; set; }
        public string pAnioTercera { get; set; }


        public clsKardex()
        {
        }

        public clsKardex(String pCve, String pOficial, String pMateria, byte pCdts,int pCalif, String pAcreditacion,byte pSemestrePrimera, String pPeriodoPrimera,
            int pAnioPrimera, string pSemestreSegunda, String pPeriodoSegunda, string pAnioSegunda, string pSemestreTercera, String pPeriodoTercera, string pAnioTercera
            )
        {
            this.pCve = pCve;
            this.pOficial = pOficial;
            this.pMateria = pMateria;
            this.pCdts = pCdts;
            this.pCalif = pCalif;
            this.pAcreditacion = pAcreditacion;
            this.pSemestrePrimera = pSemestrePrimera;
            this.pPeriodoPrimera = pPeriodoPrimera;
            this.pAnioPrimera = pAnioPrimera;
            this.pSemestreSegunda = pSemestreSegunda;
            this.pPeriodoSegunda = pPeriodoSegunda;
            this.pAnioSegunda = pAnioSegunda;
            this.pSemestreTercera = pSemestreTercera;
            this.pPeriodoTercera = pPeriodoTercera;
            this.pAnioTercera = pAnioTercera;

        }




    }
}