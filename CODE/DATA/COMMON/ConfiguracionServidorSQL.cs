using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace DATA.COMMON
{
    public class ConfiguracionServidorSQL
    {
        /*public static String G_SERVER = "192.168.0.2";
        public static String G_DATABASE = "CONTROL_ESCOLAR";
        public static String G_USER_ID = "RETICULA";
        public static String G_USER_PWD = "/reticula2015";*/

        public static String G_SERVER = System.Web.Configuration.WebConfigurationManager.AppSettings["G_SERVER_SQLSERVER"];
        public static String G_DATABASE = System.Web.Configuration.WebConfigurationManager.AppSettings["G_DATABASE_SQLSERVER"];
        public static String G_USER_ID = System.Web.Configuration.WebConfigurationManager.AppSettings["G_USER_ID_SQLSERVER"];
        public static String G_USER_PWD = System.Web.Configuration.WebConfigurationManager.AppSettings["G_USER_PWD_SQLSERVER"];

    }

}
