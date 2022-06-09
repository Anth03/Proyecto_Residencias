using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace MODEL
{
public    class clsCreditosReticula
    {
        public int pPES_CLAVE { get; set; }
        public int pSemestre_requerido { get; set; }
        public int pCreditos { get; set; }


        public clsCreditosReticula()
        {
        }

        public clsCreditosReticula(int PES_CLAVE, int semestre_requerido, int Creditos
            )
        {
            this.pPES_CLAVE = PES_CLAVE;
            this.pSemestre_requerido = semestre_requerido;
            this.pCreditos = Creditos;
        }
    }

}