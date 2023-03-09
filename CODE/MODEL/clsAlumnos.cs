using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace DATA.ImportarConexion
{
    public class clsAlumnos
    {
        public String pMatricula { get; set; }
        public String pApe_mterno { get; set; }
        public String pNombre { get; set; }
        public String pApellidos { get; set; }
        public String pApe_paterno { get; set; }
        public String pSexo { get; set; }
        public byte pCar_clave { get; set; }
        public String pPes_clave { get; set; }
        public String pEstatus_alu { get; set; }
        public byte pSem_actual_alu { get; set; }
        public byte pPeriodo_ingreso { get; set; }
        public String pEstainscrito { get; set; }
        public String pAnio_ingreso { get; set; }
        public byte pMoe_clave{ get; set; }
        public String pPlan_clave_oficial{ get; set; }
        public int pPlan_creditos{ get; set; }
        public String pPlan_estatus{ get; set; }
        public byte pPlan_modo_edducativo{ get; set; }
        public String pCarrera_mobre{ get; set; }
        public String pCarrera_nomcorto{ get; set; }
        public String pEspecialidad_clave_oficial { get; set; }
        public String pEspecialidad_nombre{ get; set; }
        public int pEspecialidad_creditos{ get; set; }
        public byte pPes_credtsmin { get; set; }
        public byte pPes_credtsmax { get; set; }
        public byte pper_Clave_BajaTem { get; set; }
        public int palu_AnioBajaTem { get; set; }
        public byte pper_Clave_Termin { get; set; }
        public String palu_AnioTermin { get; set; }
        public byte motideserc_clave { get; set; }
        public String motivo_desercion { get; set; }
        public clsAlumnos()
        {
        }

        public clsAlumnos(String pMatricula, String pApe_mterno, String pNombre, String pApe_paterno, String pSexo, byte pCar_clave, String pPes_clave, String pEstatus_alu, byte pSem_actual_alu,
            byte pPeriodo_ingreso, String pEstainscrito, String pAnio_ingreso, byte pMoe_clave, String pPlan_clave_oficial, int pPlan_creditos, String pPlan_estatus, byte pPlan_modo_edducativo,
            String pCarrera_mobre, String pCarrera_nomcorto, String pEspecialidad_clave_oficial, String pEspecialidad_nombre,int pEspecialidad_creditos,byte pPes_credtsmin,byte pPes_credtsmax, 
            byte pper_Clave_BajaTem, int palu_AnioBajaTem, byte pper_Clave_Termin, String palu_AnioTermin, byte motideserc_clave, string motivo_desercion)
        {
            this.pMatricula = pMatricula;
            this.pApe_mterno = pApe_mterno;
            this.pNombre = pNombre;
            this.pApe_paterno = pApe_paterno;
            this.pSexo = pSexo;
            this.pCar_clave = pCar_clave;
            this.pPes_clave = pPes_clave;
            this.pEstatus_alu = pEstatus_alu;
            this.pSem_actual_alu = pSem_actual_alu;
            this.pPeriodo_ingreso = pPeriodo_ingreso;
            this.pEstainscrito = pEstainscrito;
            this.pAnio_ingreso = pAnio_ingreso;
            this.pMoe_clave = pMoe_clave;
            this.pPlan_clave_oficial= pPlan_clave_oficial;
            this.pPlan_creditos = pPlan_creditos;
            this.pPlan_estatus = pPlan_estatus;
            this.pPlan_modo_edducativo = pPlan_modo_edducativo;
            this.pCarrera_mobre = pCarrera_mobre;
            this.pCarrera_nomcorto = pCarrera_nomcorto;
            this.pEspecialidad_clave_oficial = pEspecialidad_clave_oficial;
            this.pEspecialidad_nombre = pEspecialidad_nombre;
            this.pEspecialidad_creditos = pEspecialidad_creditos;
            this.pPes_credtsmin = pPes_credtsmin;
            this.pPes_credtsmax = pPes_credtsmax;

            this.pper_Clave_BajaTem = pper_Clave_BajaTem;
            this.palu_AnioBajaTem = palu_AnioBajaTem;
            this.pper_Clave_Termin = pper_Clave_Termin;
            this.palu_AnioTermin = palu_AnioTermin;
      
            this.motideserc_clave = motideserc_clave;
            this.motivo_desercion = motivo_desercion;
        }

        public clsAlumnos(String pMatricula, String pNombre, String apellidos, String pEstatus_alu) {
            this.pMatricula = pMatricula;
            this.pNombre = pNombre;
            this.pApellidos = apellidos;
            this.pEstatus_alu = pEstatus_alu;
        }
    }
}