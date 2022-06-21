using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace MODEL
{
    public class clsCreditosContabilizados
    {
        public int pSemestre { get; set; }
        public int pCreditos { get; set; }
        public clsCreditosContabilizados()
        { }

        public clsCreditosContabilizados(int Semestre, int Creditos )
        {
            this.pSemestre = Semestre;
            this.pCreditos = Creditos;
        }
    }
}
