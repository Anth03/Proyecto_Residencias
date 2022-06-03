using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DATA.ImportarConexion
{
  public class clsCardex
    {
        public String pMatricula{ get; set; }
        public int pRet_clave{ get; set; }
        public int pCalif{ get; set; }
        public byte pPcion_acreditacion{ get; set; }
        public byte pSemestre_primera{ get; set; }
        public byte pPeriodo_primera{ get; set; }
        public int pAnio_primera{ get; set; }
        public byte pSemestre_segunda{ get; set; }
        public byte pPeriodo_segunda{ get; set; }
        public int pAnio_segunda{ get; set; }
        public int pAnio_tercera{ get; set; }
        public byte pPeriodo_tercera{ get; set; }
        public byte pSemestre_tercera{ get; set; }
        public DateTime pFecha_exaespecial{ get; set; }



        public clsCardex()
        {
        }

        public clsCardex(String pMatricula, int pRet_clave,int pCalif,byte pPcion_acreditacion,byte pSemestre_primera, byte pPeriodo_primera, int pAnio_primera,
           byte pSemestre_segunda, byte pPeriodo_segunda, int pAnio_segunda,int pAnio_tercera, byte pPeriodo_tercera, byte pSemestre_tercera, DateTime pFecha_exaespecial)
        {
            this.pMatricula = pMatricula;
            this.pRet_clave = pRet_clave;
            this.pCalif = pCalif;
            this.pPcion_acreditacion = pPcion_acreditacion;
            this.pSemestre_primera = pSemestre_primera;
            this.pPeriodo_primera = pPeriodo_primera;
            this.pAnio_primera = pAnio_primera;
            this.pSemestre_segunda = pSemestre_segunda;
            this.pPeriodo_segunda = pPeriodo_segunda;
            this.pAnio_segunda = pAnio_segunda;
            this.pAnio_tercera = pAnio_tercera;
            this.pPeriodo_tercera = pPeriodo_tercera;
            this.pSemestre_tercera = pSemestre_tercera;
            this.pFecha_exaespecial = pFecha_exaespecial;

        }




    }
}