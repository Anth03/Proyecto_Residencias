using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace MODEL
{
   public class clspromedio
    {
        public int pSemestre { get; set; }
        public int pSumaCal { get; set; }



        public clspromedio()
        {
        }

        public clspromedio(int pSemestre, int pSumaCal
            )
        {
            this.pSemestre = pSemestre;
            this.pSumaCal = pSumaCal;

        }
    }
}