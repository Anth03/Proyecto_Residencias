using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace MODEL
{
  public  class clsCarreras
    {
   public int pcar_Clave;
        public String pcar_Nombre;
        public String pcar_NombreCorto;
        public String pcar_NombreTitulo;
        public String pcar_Categoria;
        public String pcar_Nivel;
        public String pcar_SemModEsp;
        public String pcar_FecInicio;
        public String pcar_FecTerminacion;
        public String pcar_Status;
        public String pcar_LetraNumCon;
        public String pcar_Coordinador;
        public String pcar_ClaveCarActualSEP;
        public String pcar_ClaveCarAntSEP;
        public String pcar_PasswordCoordinador;
        public String ppes_Clave;
        public String pExpr1;
        public String ppes_CredTot;
        public clsCarreras()  {}


        public clsCarreras(int pcar_Clave,
        String pcar_Nombre,
        String pcar_NombreCorto,
        String pcar_NombreTitulo,
        String pcar_Categoria,
        String pcar_Nivel,
        String pcar_SemModEsp,
        String pcar_FecInicio,
        String pcar_FecTerminacion,
        String pcar_Status,
        String pcar_LetraNumCon,
        String pcar_Coordinador,
        String pcar_ClaveCarActualSEP,
        String pcar_ClaveCarAntSEP,
        String pcar_PasswordCoordinador,
        String ppes_Clave,
        String pExpr1,
        String ppes_CredTot)
        {
            this.pcar_Clave = pcar_Clave;
            this.pcar_Nombre = pcar_Nombre;
            this.pcar_NombreCorto = pcar_NombreCorto;
            this.pcar_NombreTitulo = pcar_NombreTitulo;
            this.pcar_Categoria = pcar_Categoria;
            this.pcar_Nivel = pcar_Nivel;
            this.pcar_SemModEsp = pcar_SemModEsp;
            this.pcar_FecInicio = pcar_FecInicio;
            this.pcar_FecTerminacion = pcar_FecTerminacion;
            this.pcar_Status = pcar_Status;
            this.pcar_LetraNumCon = pcar_LetraNumCon;
            this.pcar_Coordinador = pcar_Coordinador;
            this.pcar_ClaveCarActualSEP = pcar_ClaveCarActualSEP;
            this.pcar_ClaveCarAntSEP = pcar_ClaveCarAntSEP;
            this.pcar_PasswordCoordinador = pcar_PasswordCoordinador;
            this.ppes_Clave = ppes_Clave;
            this.pExpr1 = pExpr1;
            this.ppes_CredTot = ppes_CredTot;
        }
    }
}