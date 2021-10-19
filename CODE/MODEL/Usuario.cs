using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace MODEL
{
    public class Usuario
    {
        public int Id { get; set; }
        public String Username { get; set; }
        public String Nombre { get; set; }
        public String Password { get; set; }
        public String Email { get; set; }
        public DateTime FechaNacimiento { get; set; }
        public int Rol { get; set; }

        public Usuario(){ }

        public Usuario(int id, String username, String nombre, String password, String email, DateTime fechaNacimiento, int Rol) {
            this.Id = id;
            this.Username = username;
            this.Nombre = nombre;
            this.Password = password;
            this.Email = email;
            this.FechaNacimiento = fechaNacimiento;
            this.Rol = Rol;
        }
    }
}
