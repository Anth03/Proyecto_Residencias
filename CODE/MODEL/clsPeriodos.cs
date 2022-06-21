using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DATA.ImportarConexion
{
    public class clsPeriodos
    {
        public byte pPer_clave{ get; set; }
        public String pPeriodo{ get; set; }


        public clsPeriodos()
        {
          
        }

        public clsPeriodos(byte pPer_clave, String pPeriodo)
        {
            this.pPer_clave = pPer_clave;
            this.pPeriodo = pPeriodo;
        }
    }
}
