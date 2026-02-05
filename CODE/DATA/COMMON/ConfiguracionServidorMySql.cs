using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace DATA.COMMON
{
    public class ConfiguracionServidorMySql
    {
        public static String G_SERVER = "localhost";
        public static String G_DATABASE = "tray-acad";
        public static String G_USER_ID = "root";
        public static String G_USER_PWD = "root12345";

        //public static String G_SERVER = System.Web.Configuration.WebConfigurationManager.AppSettings["G_SERVER"];
        //public static String G_DATABASE = System.Web.Configuration.WebConfigurationManager.AppSettings["G_DATABASE"];
        //public static String G_USER_ID = System.Web.Configuration.WebConfigurationManager.AppSettings["G_USER_ID"];
        //public static String G_USER_PWD = System.Web.Configuration.WebConfigurationManager.AppSettings["G_USER_PWD"];
    }

}
