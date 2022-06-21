using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace MODEL
{
    public class clsMatAprobadas
    {
        public int pSemestre { get; set; }
        public int pcantidad { get; set; }
       


        public clsMatAprobadas()
        {
        }

        public clsMatAprobadas(int pSemestre, int pcantidad
            )
        {
            this.pSemestre = pSemestre;
            this.pcantidad = pcantidad;
           
        }
    }
}