using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DATA.ImportarConexion
{
   public class clsMaterias
    {
        public int pRet_clave { get; set; }
        public String pClave_interna { get; set; }
        public String pNombre_corto { get; set; }
        public String pClave_oficial { get; set; }
        public byte pCreditos_materia { get; set; }
        public String pPrerequisistos_materia { get; set; }
        public byte pSemestres_requeridos { get; set; }
        public byte pHras_practica { get; set; }
        public byte pHras_teoria { get; set; }
        public byte pReticula_linea { get; set; }
        public byte pReticula_columna { get; set; }
        public byte pMoe_clave { get; set; }
        public bool pEsextraescolar { get; set; }
        public String pPes_clave { get; set; }
        public clsMaterias()
        {
        }

        public clsMaterias(int pRet_clave, String pClave_interna, String pNombre_corto, String pClave_oficial, byte pCreditos_materia, String pPrerequisistos_materia, byte pSemestres_requeridos, byte pHras_practica, byte pHras_teoria, byte pReticula_linea,
            byte pReticula_columna, byte pMoe_clave, bool pEsextraescolar, String pPes_clave)
        {
            this.pRet_clave = pRet_clave;
            this.pClave_interna = pClave_interna;
            this.pNombre_corto = pNombre_corto;
            this.pClave_oficial = pClave_oficial;
            this.pCreditos_materia = pCreditos_materia;
            this.pSemestres_requeridos = pSemestres_requeridos;
            this.pHras_practica = pHras_practica;
            this.pHras_teoria = pHras_teoria;
            this.pReticula_linea = pReticula_linea;
            this.pReticula_columna = pReticula_columna;
            this.pMoe_clave = pMoe_clave;
            this.pEsextraescolar = pEsextraescolar;
            this.pPes_clave = pPes_clave;
        }
    }
}