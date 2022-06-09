using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace MODEL
{
  public class clsAcumuladosyPendientes
    {
        public string PConcepto { get; set; }
   

        public clsAcumuladosyPendientes()
        {
        }

        public clsAcumuladosyPendientes(String PConcepto)
        {
            this.PConcepto = PConcepto;
        }




    }
}
