using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace MODEL
{
    public class Usuario
    {
        public String Username { get; set; }
        public String Nombre { get; set; }
        public String Apellido { get; set; }
        public String Rol { get; set; }
        public String Carrera { get; set; }
        public String Password { get; set; }

        public Usuario(){ }

        public Usuario(String username, String nombre, String apellido, String rol, String carrera, String password) {
            this.Username = username;
            this.Nombre = nombre;
            this.Apellido = apellido;
            this.Rol = rol;
            this.Carrera = carrera;
            this.Password = password;
        }
    }
}
