using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace MODEL
{
    public class clsMateria
    {
        public int pClave { get; set; }
        public String pNombre { get; set; }
        public int pCantidad { get; set; }

        public clsMateria(int pClave, String pNombre, int pCantidad) {
            this.pClave = pClave;
            this.pNombre = pNombre;
            this.pCantidad = pCantidad;
        }

    }
}
