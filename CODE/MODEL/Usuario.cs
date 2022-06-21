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
        public String Password { get; set; }
        public String Rol { get; set; }

        public Usuario(){ }

        public Usuario(int id, String username, String password, String Rol) {
            this.Id = id;
            this.Username = username;
            this.Password = password;
            this.Rol = Rol;
        }
    }
}
