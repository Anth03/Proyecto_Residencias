
var btn = document.getElementById('btnEntrar');



function importarDatos() {
    
    jConfirm("Se va a realizar la importación de la base de datos del SICE, Esto borrara los datos actuales e integrara los datos actualizados hasta el último periodo de cierre ¿Desea continuar?", "Advertencia",

        function (respuesta) {
            if (respuesta) {
                document.getElementById("load").src = "imgs/loading.gif";
                btn.disabled = true;
                WEB.webservices.wsImportacion.traerdatos(
                     function (r) {
                         if (r) {
                             
                             console.log("SUCCEED");
                             document.getElementById("load").src = "imgs/db.png";

                             var datos = JSON.parse(r);
                            
                             jSuccess("Se importó exitosamente: <br/> <ul> <li>" + datos.kardex + " Kardex </li><li>" + datos.materias + " Materias</li><li>" + datos.periodos + " Periodos</li><li>" + datos.alumnos + " Alumnos</li>  </ul>")
                             btn.disabled = false;
                         } else {
                             console.log("Respuesta inesperada");
                         }
                     },
                     function (e) {
                         console.log(e);
                         document.getElementById("load").src = "imgs/db.png";
                         jError("Ocurrió un error al realizar la operación : <br/>" + e, "Error interno");
                         btn.disabled = false;
                     }
                   );
            }
        }

     );



   
    
}


const button = document.querySelector('btnEntrar')

