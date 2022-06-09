using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace MODEL
{
   public class clsCursosEspRepAcumulados
    {
        public int pCurso_cantidad { get; set; }




        public clsCursosEspRepAcumulados()
        {
        }

        public clsCursosEspRepAcumulados(int Curso_cantidad)
        {
            this.pCurso_cantidad = Curso_cantidad;
          
        }
    }
}
