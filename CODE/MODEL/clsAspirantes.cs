using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace MODEL
{
    public class clsAspirantes
    {
        public int aFichas { get; set; }
        public int aPrope { get; set; }
        public int aAceptados { get; set; }
        public int aInscriFichas { get; set; }
        public int aInscriPrope { get; set; }
        public int aTotal { get; set; }
        public double aAbsorcion { get; set; }

        public clsAspirantes(int aFichas, int aPrope, int aAceptados, int aInscriFichas, int aInscriPrope, int aTotal, double aAbsorcion)
        {
            this.aFichas = aFichas;
            this.aPrope = aPrope;
            this.aAceptados = aAceptados;
            this.aInscriFichas = aInscriFichas;
            this.aInscriPrope = aInscriPrope;
            this.aTotal = aTotal;
            this.aAbsorcion = aAbsorcion;
        }

    }
}
