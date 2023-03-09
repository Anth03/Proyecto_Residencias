var btn = document.getElementById('btnConsultar');
var textArea = document.getElementById('NoControl');

$(document).ready(function () {
    cargarLista('');//carga la tabla vacia 


    document.getElementById("loadinchange").style.height = "0px";
    document.getElementById("loadinchange2").style.height = "0px";
    document.getElementById("loadinchange3").style.height = "0px";
    document.getElementById("loadinchange4").style.height = "0px";
    document.getElementById("loadinchange5").style.height = "0px";
    document.getElementById("loadinchange6").style.height = "0px";
    document.getElementById("loadinchange7").style.height = "0px";

    if (textArea.value != "") {
        boton();
    }
});

//carga por defecto objetos en al cargar la pagina
document.body.onload = function () {
    
}

// Leera la matricula, y precedera a ejecutar metodos o mostrar una notificacion sobre la matricula
function boton() {
    var matricula = document.getElementById("NoControl").value;
    if(matricula==""){
        jWarning("Inserte una matricula","Advertencia");
    } else {
        btn.disabled = true;
        textArea.disabled = true;
        Promise.resolve()
            .then(limpiacajas())
            .then(setTimeout(function(){
                cargarLista(matricula);
            },5000))
            .then(setTimeout(function(){
                cargarListaAlumnos(matricula);
            },9000))
            .then(setTimeout(function(){
                cargarCursos(matricula);
            },9000))
            .then(() => {
                document.getElementById("loadinchange").style.height = "100px";
                document.getElementById("imgaoultar").style.height = "0px";
                document.getElementById("loadinchange2").style.height = "100px";
                document.getElementById("imgaoultar2").style.height = "0px";
                document.getElementById("loadinchange3").style.height = "100px";
                document.getElementById("imgaoultar3").style.height = "0px";
                document.getElementById("TablaPromedio").style.height = "0px";
                document.getElementById("loadinchange4").style.height = "auto";
                document.getElementById("TablaPromedio2").style.height = "0px";
                document.getElementById("loadinchange5").style.height = "auto";
                document.getElementById("TablaPromedio3").style.height = "0px";
                document.getElementById("loadinchange6").style.height = "auto";
                document.getElementById("TablaPromedio4").style.height = "0px";
                document.getElementById("loadinchange7").style.height = "auto";
                myChart3.clear();
                myChart2.clear();
                myChart.clear();
                myChart4.clear();
            });

        //limpiacajas();
        //cargarLista(matricula);
        //cargarListaAlumnos(matricula);
        //cargarCursos(matricula);

        //document.getElementById("loadinchange").style.height = "100px";
        //document.getElementById("imgaoultar").style.height = "0px";
        //document.getElementById("loadinchange2").style.height = "100px";
        //document.getElementById("imgaoultar2").style.height = "0px";
        //document.getElementById("loadinchange3").style.height = "100px";
        //document.getElementById("imgaoultar3").style.height = "0px";
        //document.getElementById("TablaPromedio").style.height = "0px";
        //document.getElementById("loadinchange4").style.height = "auto";
        //document.getElementById("TablaPromedio2").style.height = "0px";
        //document.getElementById("loadinchange5").style.height = "auto";
        //document.getElementById("TablaPromedio3").style.height = "0px";
        //document.getElementById("loadinchange6").style.height = "auto";
        //document.getElementById("TablaPromedio4").style.height = "0px";
        //document.getElementById("loadinchange7").style.height = "auto";
        //myChart3.clear();
        //myChart2.clear();
        //myChart.clear();
        //myChart4.clear();
        
    } 
}


//metodo para traer el kardex 
function cargarLista(matricula) {
    WEB.webservices.wsTrayectoriaIndividual.Kardex(matricula, function (result) {
 if (result) {
     cargarDatos(JSON.parse(result));
     } else {
            alert("nada");
        }
    },
        function (error) {
 if (error._exceptionType == "System.Security.SecurityException") {
                $("#cntMsg").text(error._message);
                $("#cntMsg").parent().show();
            } else {
                $("#msgError").text(error._message);
                $("#mdlError").modal().show();
            }
        }
    );
}


//Carga la tabla del kardex
function cargarDatos(datos) 
{
 //Almacenamos la referencia a la tabla con el plugin aplicado, ya que la usaremos para los filtros
    //var dataSet = JSON.parse(datos);

    if (datos) { //Si hay datos entonces...
        tablaLista = $('#table2').dataTable({
            "lengthMenu": [[10,25, -1], [10, 25, "Mostrar Todo"]],
            "destroy": true,
            data: datos,
            columnDefs: [
                { width: "2%", targets: [0] },
                { width: "2%", targets: [1] },
                { width: "7%", targets: [2] },
                { width: "2%", targets: [3] },
                { width: "2%", targets: [4] },
                { width: "7%", targets: [5] },
                { width: "2%", targets: [6] },
                { width: "2%", targets: [7] },
                { width: "2%", targets: [8] },
                { width: "2%", targets: [9] },
                { width: "2%", targets: [10] },
                { width: "2%", targets: [11] },
                { width: "2%", targets: [12] },
                { width: "2%", targets: [13] },
                { width: "2%", targets: [14] } ],
            columns: [
            { title: "Clave", data: "pCve", render: $.fn.dataTable.render.text() },
            { title: "Oficial", data: "pOficial", render: $.fn.dataTable.render.text() },
           { title: "Materia", data: "pMateria", render: $.fn.dataTable.render.text() },
             { title: "Créditos", data: "pCdts", render: $.fn.dataTable.render.text() },
               { title: "Calificación", data: "pCalif", render: $.fn.dataTable.render.text() },
                { title: "Acreditación", data: "pAcreditacion", render: $.fn.dataTable.render.text() },

            { title: "Semestre\n 1era", data: "pSemestrePrimera", render: $.fn.dataTable.render.text() },
           { title: "Periodo\n 1era", data: "pPeriodoPrimera", render: $.fn.dataTable.render.text() },
             { title: "Año \n 1era", data: "pAnioPrimera", render: $.fn.dataTable.render.text() },

               { title: "Semestre\n 2da", data: "pSemestreSegunda", render: $.fn.dataTable.render.text() },
                { title: "Periodo\n 2da", data: "pPeriodoSegunda", render: $.fn.dataTable.render.text() },
            { title: "Año \n 2da", data: "pAnioSegunda", render: $.fn.dataTable.render.text() },

           { title: "Semestre\n 3era", data: "pSemestreTercera", render: $.fn.dataTable.render.text() },
             { title: "Periodo\n 3era", data: "pPeriodoTercera", render: $.fn.dataTable.render.text() },
               { title: "Año\n 3era", data: "pAnioTercera", render: $.fn.dataTable.render.text() }
            ],
            "language": {
                "url": "../../../Content/jquery.dataTables_i18n.spanish.json"
            }
        });
    }
}


//Carga algunos datos del inicio y al final sobre el alumno y su carrera
function cargarListaAlumnos(matricula) {
    WEB.webservices.wsTrayectoriaIndividual.TraerAlumnos(matricula, function (result) {
        const tamaño = JSON.parse(result).length;
   
        if (tamaño==1) {
            if (result) {
                //  cargarDatos(JSON.parse(result));
                var datos = (JSON.parse(result));
                $("#txtCreditos").val(datos[0].pPlan_creditos);
                $("#txtMaxEspeciales").val("5");
                $("#txtMinSem").val(datos[0].pPes_credtsmin);
                $("#txtMaxSem").val(datos[0].pPes_credtsmax);
                document.getElementById("NombreAL").innerHTML = "" + datos[0].pNombre + " " + datos[0].pApe_paterno + " " + datos[0].pApe_mterno;
                $("#txtsemestre").val(datos[0].pSem_actual_alu);
                $("#txtCarrera").val(datos[0].pCarrera_mobre);

                if (datos[0].pPeriodo_ingreso == 1) {
                    $("#txtperiodo").val("AGO-DIC");
                } else {
                    $("#txtperiodo").val("ENE-JUN");
                }
                $("#txtañoIngreso").val(datos[0].pAnio_ingreso);
                if (datos[0].pEstatus_alu=="VI") {
                    $("#txtinscrtoVigente").val("Vigente"); 
                }
                if (datos[0].pEstatus_alu == "EG") {
                    $("#txtinscrtoVigente").val("Egresado");
                    $("#txtsemTerminados").val(datos[0].pSem_actual_alu);

                } else if(datos[0].pEstainscrito == 'N') {
                    $("#txtsemTerminados").val(datos[0].pSem_actual_alu);

                }else{
                    $("#txtsemTerminados").val(datos[0].pSem_actual_alu - 1);
                }

                if (datos[0].pEstatus_alu == "BD") {
                    $("#txtinscrtoVigente").val("Baja Definitiva");
                }
                if (datos[0].pEstatus_alu == "BT") {
                    $("#txtinscrtoVigente").val("Baja Temporal");
                }
              
                $("#txtsemestreActual").val(datos[0].pSem_actual_alu);

                
                var SemDisplonibles = 12 - (datos[0].pSem_actual_alu)
                if (SemDisplonibles <= 0) {
                    $("#txtsemDisponibles").val(0);
                } else {
                    $("#txtsemDisponibles").val(SemDisplonibles);
                }
            } else {
             
                alert("nada");
            }
        } else {
           
            document.getElementById("loadinchange").style.height = "0px";
            document.getElementById("loadinchange2").style.height = "0px";
            document.getElementById("loadinchange3").style.height = "0px";
            document.getElementById("loadinchange4").style.height = "0px";
            document.getElementById("loadinchange5").style.height = "0px";
            document.getElementById("loadinchange6").style.height = "0px";
            document.getElementById("loadinchange7").style.height = "0px";

            //carga aqui
            jWarning("No se encontro este alumno, revise la matricula", "Advertencia");
            btn.disabled = false;
            textArea.disabled = false;
        }
    },
        function (error) {
            if (error._exceptionType == "System.Security.SecurityException") {
                $("#cntMsg").text(error._message);
                $("#cntMsg").parent().show();
            } else {
                $("#msgError").text(error._message);
                $("#mdlError").modal().show();
            }
        }
    );
}


//metodo para limpiar todos los campos
function limpiacajas() {
    document.getElementById("NombreAL").innerHTML = ".......................................";
    $("#txtsemestre").val("");
    $("#txtCarrera").val("");
    $("#txtperiodo").val("");
    $("#txtañoIngreso").val("");
    $("#txtinscrtoVigente").val("");
    $("#txtsemestreActual").val("");
    $("#txtsemTerminados").val("");
    $("#txtsemDisponibles").val("");
    $("#txtCreditos").val("");
    $("#txtMinSem").val("");
    $("#txtMaxSem").val("");
    $("#txtPrmProgSem").val("");
    $("#txtMaxEspeciales").val("");
    $("#txtCredAprob").val("");
    $("#txtPrmCrSem").val("");
    $("#txtEstado").val("");
    $("#txtSituacionRezago").val("");
    $("#txtTermCarrera").val("");
    $("#txtRepAcumulado").val("");
    $("#txtRepPendiente").val("");
    $("#txtEspAcumulado").val("");
    $("#txtEspPendientes").val("");

    $("#txtCreditos").val("");
    $("#txtMaxEspeciales").val("");

    $("#Csem1").val(""); $("#Csem2").val(""); $("#Csem3").val(""); $("#Csem4").val(""); $("#Csem5").val("");
    $("#Csem6").val(""); $("#Csem7").val(""); $("#Csem8").val(""); $("#Csem9").val(""); $("#Csem10").val("");
    $("#Csem11").val(""); $("#Csem12").val(""); $("#Csem13").val("");

    $("#Psem1").val(""); $("#Psem2").val(""); $("#Psem3").val(""); $("#Psem4").val(""); $("#Psem5").val("");
    $("#Psem6").val(""); $("#Psem7").val(""); $("#Psem8").val(""); $("#Psem9").val(""); $("#Psem10").val("");
    $("#Psem11").val(""); $("#Psem12").val(""); $("#Psem13").val("");

    $("#Rsem1").val(""); $("#Rsem2").val(""); $("#Rsem3").val(""); $("#Rsem4").val(""); $("#Rsem5").val("");
    $("#Rsem6").val(""); $("#Rsem7").val(""); $("#Rsem8").val(""); $("#Rsem9").val(""); $("#Rsem10").val("");
    $("#Rsem11").val(""); $("#Rsem12").val(""); $("#Rsem13").val("");

    $("#Msem1").val(""); $("#Msem2").val(""); $("#Msem3").val(""); $("#Msem4").val(""); $("#Msem5").val("");
    $("#Msem6").val(""); $("#Msem7").val(""); $("#Msem8").val(""); $("#Msem9").val(""); $("#Msem10").val("");
    $("#Msem11").val(""); $("#Msem12").val(""); $("#Msem13").val("");

    $("#RetProg1").val(""); $("#RetProg2").val(""); $("#RetProg3").val(""); $("#RetProg4").val(""); $("#RetProg5").val("");
    $("#RetProg6").val(""); $("#RetProg7").val(""); $("#RetProg8").val(""); $("#RetProg9").val(""); $("#RetProg10").val("");
    $("#RetProg11").val(""); $("#RetProg12").val(""); $("#RetProg13").val("");
    $("#Ret1").val(""); $("#Ret2").val(""); $("#Ret3").val(""); $("#Ret4").val(""); $("#Ret5").val("");
    $("#Ret6").val(""); $("#Ret7").val(""); $("#Ret8").val(""); $("#Ret9").val(""); $("#Ret10").val("");
    $("#Ret11").val(""); $("#Ret12").val(""); $("#Ret13").val("");

    $("#TotalCarrera1").val(""); $("#TotalCarrera2").val(""); $("#TotalCarrera3").val(""); $("#TotalCarrera4").val(""); $("#TotalCarrera5").val("");
    $("#TotalCarrera6").val(""); $("#TotalCarrera7").val(""); $("#TotalCarrera8").val(""); $("#TotalCarrera9").val(""); $("#TotalCarrera10").val("");
    $("#TotalCarrera11").val(""); $("#TotalCarrera12").val(""); $("#TotalCarrera13").val("");

    $("#Cont1").val(""); $("#Cont2").val(""); $("#Cont3").val(""); $("#Cont4").val(""); $("#Cont5").val("");
    $("#Cont6").val(""); $("#Cont7").val(""); $("#Cont8").val(""); $("#Cont9").val(""); $("#Cont10").val("");
    $("#Cont11").val(""); $("#Cont12").val(""); $("#Cont13").val("");

    $("#ContabiTotal1").val(""); $("#ContabiTotal2").val(""); $("#ContabiTotal3").val(""); $("#ContabiTotal4").val(""); $("#ContabiTotal5").val("");
    $("#ContabiTotal6").val(""); $("#ContabiTotal7").val(""); $("#ContabiTotal8").val(""); $("#ContabiTotal9").val(""); $("#ContabiTotal10").val("");
    $("#ContabiTotal11").val(""); $("#ContabiTotal12").val(""); $("#ContabiTotal13").val("");



    $("#CrdInscritos1").val(""); $("#CrdInscritos2").val(""); $("#CrdInscritos3").val(""); $("#CrdInscritos4").val(""); $("#CrdInscritos5").val("");
    $("#CrdInscritos6").val(""); $("#CrdInscritos7").val(""); $("#CrdInscritos8").val(""); $("#CrdInscritos9").val(""); $("#CrdInscritos10").val("");
    $("#CrdInscritos11").val(""); $("#CrdInscritos12").val(""); $("#CrdInscritos13").val("");
}


//metodo para detectar el enter en la caja de matricula
$("#NoControl").on('keyup', function (e) {
    var keycode = e.keyCode || e.which;
    if (keycode == 13) {
        boton();
    }
});


//metodo muestra las asignaturas tomadas por el alumno 
function cargarCursos(matricula) {
    WEB.webservices.wsTrayectoriaIndividual.Cursos(matricula, function (result) {
        if (result == null) {

        }else{
        const tamaño = JSON.parse(result).length;
        if (tamaño==1) {
            if (result) {
                //  cargarDatos(JSON.parse(result));
                var datos = (JSON.parse(result));
                $("#Csem1").val("" + datos[0].pSem1);
                $("#Csem2").val("" + datos[0].pSem2);
                $("#Csem3").val("" + datos[0].pSem3);
                $("#Csem4").val("" + datos[0].pSem4);

                $("#Csem5").val("" + datos[0].pSem5);
                $("#Csem6").val("" + datos[0].pSem6);
                $("#Csem7").val("" + datos[0].pSem7);
                $("#Csem8").val("" + datos[0].pSem8);

                $("#Csem9").val("" + datos[0].pSem9);
                $("#Csem10").val("" + datos[0].pSem10);
                $("#Csem11").val("" + datos[0].pSem11);
                $("#Csem12").val("" + datos[0].pSem12);

                $("#Csem13").val("" + datos[0].pSem13);

                cargaAprobadas(matricula);
            } else {
             
                alert("nada");
            }
        } else {

            document.getElementById("loadinchange").style.height = "0px";
            document.getElementById("loadinchange2").style.height = "0px";
            document.getElementById("loadinchange3").style.height = "0px";
            document.getElementById("loadinchange4").style.height = "0px";
            document.getElementById("loadinchange5").style.height = "0px";
            document.getElementById("loadinchange6").style.height = "0px";
            document.getElementById("loadinchange7").style.height = "0px";


            //carga aqui
            jWarning("No se encontro este alumno, revise la matricula", "Advertencia");
        }
    }





        },
        function (error) {
            if (error._exceptionType == "System.Security.SecurityException") {
                $("#cntMsg").text(error._message);
                $("#cntMsg").parent().show();
            } else {
                $("#msgError").text(error._message);
                $("#mdlError").modal().show();
            }
        }
    );
}


//metodo que carga las materias acreditadas del alumno
function cargaAprobadas(matricula) {
    WEB.webservices.wsTrayectoriaIndividual.TotalAprobadas(matricula, function (result) {
        const tamaño = JSON.parse(result).length;
      if (result) {
         
       
      
          var datos = (JSON.parse(result));
          let valores = [];
          let nuevaLongitud;
          let semestre = 1;
          for (var i = 1 ; i < tamaño+1; i++) {
              if(datos[i-1].pSemestre==semestre){
                  nuevaLongitud = valores.push(datos[i - 1].pcantidad);
                  semestre = semestre + 1;
              } else {
                  nuevaLongitud = valores.push("0");
                   nuevaLongitud = valores.push(datos[i - 1].pcantidad);
                   semestre = semestre + 2;
              }
          
          }


          if (tamaño < 13) {
                      for (var i = tamaño + 1; i <= 13; i++) {
                        
                          let nuevaLongitud = valores.push(0)
                      }
                  }
              $("#Psem1").val(valores[0]);
              $("#Psem2").val(valores[1]);
              $("#Psem3").val(valores[2]);
              $("#Psem4").val(valores[3]);
              $("#Psem5").val(valores[4]);
              $("#Psem6").val(valores[5]);
              $("#Psem7").val(valores[6]);
              $("#Psem8").val(valores[7]);
              $("#Psem9").val(valores[8]);
              $("#Psem10").val(valores[9]);
              $("#Psem11").val(valores[10]);
              $("#Psem12").val(valores[11]);
              $("#Psem13").val(valores[12]);


                resta();
                CargarPromedio(matricula);
            } else {
             
                alert("nada");
            }},
        function (error) {
            if (error._exceptionType == "System.Security.SecurityException") {
                $("#cntMsg").text(error._message);
                $("#cntMsg").parent().show();
            } else {
                $("#msgError").text(error._message);
                $("#mdlError").modal().show();
            }
        }
    );
}


//metodo para restar las matrias aprobadas a las tomadas durante el semstre para imprimir las reprobadas
function resta() {
  
    var Materia1 = document.getElementById("Csem1").value;
    var MateriaPas1 = document.getElementById("Psem1").value;

    var Materia2 = document.getElementById("Csem2").value;
    var MateriaPas2 = document.getElementById("Psem2").value;

    var Materia3 = document.getElementById("Csem3").value;
    var MateriaPas3 = document.getElementById("Psem3").value;

    var Materia4 = document.getElementById("Csem4").value;
    var MateriaPas4 = document.getElementById("Psem4").value;

    var Materia5 = document.getElementById("Csem5").value;
    var MateriaPas5 = document.getElementById("Psem5").value;

    var Materia6 = document.getElementById("Csem6").value;
    var MateriaPas6 = document.getElementById("Psem6").value;

    var Materia7 = document.getElementById("Csem7").value;
    var MateriaPas7 = document.getElementById("Psem7").value;

    var Materia8 = document.getElementById("Csem8").value;
    var MateriaPas8 = document.getElementById("Psem8").value;

    var Materia9 = document.getElementById("Csem9").value;
    var MateriaPas9 = document.getElementById("Psem9").value;

    var Materia10 = document.getElementById("Csem10").value;
    var MateriaPas10 = document.getElementById("Psem10").value;

    var Materia11 = document.getElementById("Csem11").value;
    var MateriaPas11 = document.getElementById("Psem11").value;

    var Materia12 = document.getElementById("Csem12").value;
    var MateriaPas12 = document.getElementById("Psem12").value;

    var Materia13 = document.getElementById("Csem13").value;
    var MateriaPas13 = document.getElementById("Psem13").value;



    $("#Rsem1").val(Materia1 - MateriaPas1);
    $("#Rsem2").val(Materia2 - MateriaPas2);
    $("#Rsem3").val(Materia3 - MateriaPas3);
    $("#Rsem4").val(Materia4 - MateriaPas4);
    $("#Rsem5").val(Materia5 - MateriaPas5);

    $("#Rsem6").val(Materia6 - MateriaPas6);
    $("#Rsem7").val(Materia7 - MateriaPas7);
    $("#Rsem8").val(Materia8 - MateriaPas8);
    $("#Rsem9").val(Materia9 - MateriaPas9);
    $("#Rsem10").val(Materia10 - MateriaPas10);

    $("#Rsem11").val(Materia11 - MateriaPas11);
    $("#Rsem12").val(Materia12 - MateriaPas12);
    $("#Rsem13").val(Materia13 - MateriaPas13);
  
}


//metodo para calcular el promedio de cada semestre
function CargarPromedio(matricula) {
    WEB.webservices.wsTrayectoriaIndividual.SumaPromedio(matricula, function (result) {
        var Materia1 = document.getElementById("Csem1").value;

        var Materia2 = document.getElementById("Csem2").value;

        var Materia3 = document.getElementById("Csem3").value;

        var Materia4 = document.getElementById("Csem4").value;

        var Materia5 = document.getElementById("Csem5").value;

        var Materia6 = document.getElementById("Csem6").value;

        var Materia7 = document.getElementById("Csem7").value;

        var Materia8 = document.getElementById("Csem8").value;

        var Materia9 = document.getElementById("Csem9").value;

        var Materia10 = document.getElementById("Csem10").value;

        var Materia11 = document.getElementById("Csem11").value;

        var Materia12 = document.getElementById("Csem12").value;
       
        var Materia13 = document.getElementById("Csem13").value;



        const tamaño = JSON.parse(result).length;
        if (result) {
         
            var datos = (JSON.parse(result));
            let prom = [];
            let nuevaLongitud;
            let semestre = 1;
            for (var i = 1 ; i < tamaño + 1; i++) {
                if (datos[i - 1].pSemestre == semestre) {
                    nuevaLongitud = prom.push(datos[i - 1].pSumaCal);
                    semestre = semestre + 1;
                } else {
                    nuevaLongitud = prom.push("0");
                    nuevaLongitud = prom.push(datos[i - 1].pSumaCal);
                    semestre = semestre + 2;
                }
           
            }


            if (tamaño < 13) {
                for (var i = tamaño + 1; i <= 13; i++) {

                    let nuevaLongitud = prom.push(0)
                }
            }
            if (Materia1 == 0) {
                $("#Msem1").val(0);
            } else {
                $("#Msem1").val(Math.round(prom[0] / Materia1));

            }
            if (Materia2 == 0) {
                $("#Msem2").val(0);
            } else {
                $("#Msem2").val(Math.round(prom[1] / Materia2));

            }
            if (Materia3 == 0) {
                $("#Msem3").val(0);
            } else {
                $("#Msem3").val(Math.round(prom[2] / Materia3));

            }
            if (Materia4 == 0) {
                $("#Msem4").val(0);
            } else {
                $("#Msem4").val(Math.round(prom[3] / Materia4));

            }
            if (Materia5 == 0) {
                $("#Msem5").val(0);
            } else {
                $("#Msem5").val(Math.round(prom[4] / Materia5));

            }

            if (Materia6 == 0) {
                $("#Msem6").val(0);
            } else {
                $("#Msem6").val(Math.round(prom[5] / Materia6));

            }
            if (Materia7 == 0) {
                $("#Msem7").val(0);
            } else {
                $("#Msem7").val(Math.round(prom[6] / Materia7));

            }
            if (Materia8 == 0) {
                $("#Msem8").val(0);
            } else {
                $("#Msem8").val(Math.round(prom[7] / Materia8));

            }
            if (Materia9 == 0) {
                $("#Msem9").val(0);
            } else {
                $("#Msem9").val(Math.round(prom[8] / Materia9));

            }
            if (Materia10 == 0) {
                $("#Msem10").val(0);
            } else {
                $("#Msem10").val(Math.round(prom[9] / Materia10));

            }

            if (Materia11 == 0) {
                $("#Msem11").val(0);
            } else {
                $("#Msem11").val(Math.round(prom[10] / Materia11));

            } if (Materia12 == 0) {
                $("#Msem12").val(0);
            } else {
                $("#Msem12").val(Math.round(prom[11] / Materia12));

            } if (Materia13 == 0) {
                $("#Msem13").val(0);
            } else {
                $("#Msem13").val(Math.round(prom[12] / Materia13));

            }
        
            cargaReticula(matricula);
            myChart.destroy();
            llenartabla();
            myChart3.destroy();
            llenatabla2();
            btn.disabled = false;
            textArea.disabled = false;
        } else {
         
            alert("nada");
        }
    },
        function (error) {
            if (error._exceptionType == "System.Security.SecurityException") {
                $("#cntMsg").text(error._message);
                $("#cntMsg").parent().show();
            } else {
                $("#msgError").text(error._message);
                $("#mdlError").modal().show();
            }
        }
    );
}


//Carga la reticula del alumno
function cargaReticula(matricula) {
    WEB.webservices.wsTrayectoriaIndividual.ReticulaCrdts(matricula, function (result) {
        const tamaño = JSON.parse(result).length;
        if (result) {
            let valoresret = [];
            var datos = (JSON.parse(result));
           
            for (var i = 0 ; i < tamaño; i++) {
                let nuevaLongitud2 = valoresret.push(datos[i].pCreditos)
            }
            if (tamaño < 13) {
                for (var i = tamaño + 1; i <= 13; i++) {
                    let nuevaLongitud2 = valoresret.push(0)
                }
            }

            $("#RetProg1").val(valoresret[0]);
            $("#RetProg2").val(valoresret[1]);
            $("#RetProg3").val(valoresret[2]);
            $("#RetProg4").val(valoresret[3]);
            $("#RetProg5").val(valoresret[4]);
            $("#RetProg6").val(valoresret[5]);
            $("#RetProg7").val(valoresret[6]);
            $("#RetProg8").val(valoresret[7]);
            $("#RetProg9").val(valoresret[8]);
            $("#RetProg10").val(valoresret[9]);
            $("#RetProg11").val(valoresret[10]);
            $("#RetProg12").val(valoresret[11]);
            $("#RetProg13").val(valoresret[12]);

            Creditos_contados(matricula);
        } else {
         
            alert("nada");
        }
    },
        function (error) {
            if (error._exceptionType == "System.Security.SecurityException") {
                $("#cntMsg").text(error._message);
                $("#cntMsg").parent().show();
            } else {
                $("#msgError").text(error._message);
                $("#mdlError").modal().show();
            }
        }
    );
}


//Conteo de creditos que obtuvo el alumno
function Creditos_contados(matricula) {
    WEB.webservices.wsTrayectoriaIndividual.Creditos_contados(matricula, function (result) {
        const tamaño = JSON.parse(result).length;
        if (result) {

            var datos = (JSON.parse(result));

            let valoresretCont = [];
            let nuevaLongitud;
            let semestre = 1;
            for (var i = 1 ; i < tamaño + 1; i++) {
                if (datos[i - 1].pSemestre == semestre) {
                    nuevaLongitud = valoresretCont.push(datos[i - 1].pCreditos);
                    semestre = semestre + 1;
                } else {
                    nuevaLongitud = valoresretCont.push("0");
                    nuevaLongitud = valoresretCont.push(datos[i - 1].pCreditos);
                    semestre = semestre + 2;
                }
            }


            if (tamaño < 13) {
                for (var i = tamaño + 1; i <= 13; i++) {

                    let nuevaLongitud = valoresretCont.push(0)
                }
            }

            $("#Ret1").val(valoresretCont[0]);
            $("#Ret2").val(valoresretCont[1]);
            $("#Ret3").val(valoresretCont[2]);
            $("#Ret4").val(valoresretCont[3]);
            $("#Ret5").val(valoresretCont[4]);
            $("#Ret6").val(valoresretCont[5]);
            $("#Ret7").val(valoresretCont[6]);
            $("#Ret8").val(valoresretCont[7]);
            $("#Ret9").val(valoresretCont[8]);
            $("#Ret10").val(valoresretCont[9]);
            $("#Ret11").val(valoresretCont[10]);
            $("#Ret12").val(valoresretCont[11]);
            $("#Ret13").val(valoresretCont[12]);
            Porcentaje_contabilizado(matricula);
        } else {
         
            alert("nada");
        }

        Creditos_contados_totales(matricula);
    },
        function (error) {
            if (error._exceptionType == "System.Security.SecurityException") {
                $("#cntMsg").text(error._message);
                $("#cntMsg").parent().show();
            } else {
                $("#msgError").text(error._message);
                $("#mdlError").modal().show();
            }
        }
    );
    
}

function Creditos_contados_totales(matricula){
    WEB.webservices.wsTrayectoriaIndividual.Creditos_contados_totales(matricula, function (result) {
        const tamaño = JSON.parse(result).length;
        if (result) {
            let valoresretCont = [];
            var datos = (JSON.parse(result));

            for (var i = 0 ; i < tamaño; i++) {
                let nuevaLongitud3 = valoresretCont.push(datos[i].pCreditos)
            }
            if (tamaño < 13) {
                for (var i = tamaño + 1; i <= 13; i++) {
                    let nuevaLongitud3 = valoresretCont.push(0)
                }
            }

            $("#CrdInscritos1").val(valoresretCont[0]);
            $("#CrdInscritos2").val(valoresretCont[1]);
            $("#CrdInscritos3").val(valoresretCont[2]);
            $("#CrdInscritos4").val(valoresretCont[3]);
            $("#CrdInscritos5").val(valoresretCont[4]);
            $("#CrdInscritos6").val(valoresretCont[5]);
            $("#CrdInscritos7").val(valoresretCont[6]);
            $("#CrdInscritos8").val(valoresretCont[7]);
            $("#CrdInscritos9").val(valoresretCont[8]);
            $("#CrdInscritos10").val(valoresretCont[9]);
            $("#CrdInscritos11").val(valoresretCont[10]);
            $("#CrdInscritos12").val(valoresretCont[11]);
            $("#CrdInscritos13").val(valoresretCont[12]);
            Porcentaje_contabilizado(matricula);
        } else {

            alert("nada");
        }
    },
      function (error) {
          if (error._exceptionType == "System.Security.SecurityException") {
              $("#cntMsg").text(error._message);
              $("#cntMsg").parent().show();
          } else {
              $("#msgError").text(error._message);
              $("#mdlError").modal().show();
          }
      }
  );
}


//Calcula el %Cred. Contabilizados/programados
function Porcentaje_contabilizado(matricula) {
    var porcentaje1 = document.getElementById("Ret1").value;
    var ProgramadosCreditos = document.getElementById("RetProg1").value;
    if (ProgramadosCreditos > 0) {
        porcentaje1 = (porcentaje1 * 100) / ProgramadosCreditos;
        $("#Cont1").val(Math.round(porcentaje1) + "%");
    
    }
    else {
        $("#Cont1").val("0");
    }
    ;
  

    var porcentaje1 = document.getElementById("Ret2").value;
    var ProgramadosCreditos = document.getElementById("RetProg2").value;
    if (ProgramadosCreditos > 0) {
        porcentaje1 = (porcentaje1 * 100) / ProgramadosCreditos;
        $("#Cont2").val(Math.round(porcentaje1) + "%");
    }
    else {
        $("#Cont2").val("0");
    }
    ;

    var porcentaje1 = document.getElementById("Ret3").value;
    var ProgramadosCreditos = document.getElementById("RetProg3").value;
    if (ProgramadosCreditos > 0) {
        porcentaje1 = (porcentaje1 * 100) / ProgramadosCreditos;
        $("#Cont3").val(Math.round(porcentaje1) + "%");
    }
    else {
        $("#Cont3").val("0");
    }
    ;

    var porcentaje1 = document.getElementById("Ret4").value;
    var ProgramadosCreditos = document.getElementById("RetProg4").value;
    if (ProgramadosCreditos > 0) {
        porcentaje1 = (porcentaje1 * 100) / ProgramadosCreditos;
        $("#Cont4").val(Math.round(porcentaje1) + "%");
    }
    else {
        $("#Cont4").val("0");
    }
    ;

    var porcentaje1 = document.getElementById("Ret5").value;
    var ProgramadosCreditos = document.getElementById("RetProg5").value;
    if (ProgramadosCreditos > 0) {
        porcentaje1 = (porcentaje1 * 100) / ProgramadosCreditos;
        $("#Cont5").val(Math.round(porcentaje1) + "%");
    }
    else {
        $("#Cont5").val("0");
    }
    ;

    var porcentaje1 = document.getElementById("Ret6").value;
    var ProgramadosCreditos = document.getElementById("RetProg6").value;
    if (ProgramadosCreditos > 0) {
        porcentaje1 = (porcentaje1 * 100) / ProgramadosCreditos;
        $("#Cont6").val(Math.round(porcentaje1) + "%");
    }
    else {
        $("#Cont6").val("0");
    }
    ;

    var porcentaje1 = document.getElementById("Ret7").value;
    var ProgramadosCreditos = document.getElementById("RetProg7").value;
    if (ProgramadosCreditos > 0) {
        porcentaje1 = (porcentaje1 * 100) / ProgramadosCreditos;
        $("#Cont7").val(Math.round(porcentaje1) + "%");
    }
    else {
        $("#Cont7").val("0");
    }
    ;

    var porcentaje1 = document.getElementById("Ret8").value;
    var ProgramadosCreditos = document.getElementById("RetProg8").value;
    if (ProgramadosCreditos > 0) {
        porcentaje1 = (porcentaje1 * 100) / ProgramadosCreditos;
        $("#Cont8").val(Math.round(porcentaje1) + "%");
    }
    else {
        $("#Cont8").val("0");
    }
    ;

    var porcentaje1 = document.getElementById("Ret9").value;
    var ProgramadosCreditos = document.getElementById("RetProg9").value;
    if (ProgramadosCreditos > 0) {
        porcentaje1 = (porcentaje1 * 100) / ProgramadosCreditos;
        $("#Cont9").val(Math.round(porcentaje1) + "%");
    }
    else {
        $("#Cont9").val("0");
    }
    ;

    var porcentaje1 = document.getElementById("Ret10").value;
    var ProgramadosCreditos = document.getElementById("RetProg10").value;;
    if (ProgramadosCreditos > 0) {
        porcentaje1 = (porcentaje1 * 100) / ProgramadosCreditos;
        $("#Cont10").val(Math.round(porcentaje1) + "%");
    }
    else {
        $("#Cont10").val("0");
    }
    ;

    var porcentaje1 = document.getElementById("Ret11").value;
    var ProgramadosCreditos = document.getElementById("RetProg11").value;;
    if (ProgramadosCreditos > 0) {
        porcentaje1 = (porcentaje1 * 100) / ProgramadosCreditos;
        $("#Cont11").val(Math.round(porcentaje1) + "%");
    }
    else {
        $("#Cont11").val("0");
    }
    ;

    var porcentaje1 = document.getElementById("Ret12").value;
    var ProgramadosCreditos = document.getElementById("RetProg12").value;
    if (ProgramadosCreditos > 0) {
        porcentaje1 = (porcentaje1 * 100) / ProgramadosCreditos;
        $("#Cont12").val(Math.round(porcentaje1) + "%");
    }
    else {
        $("#Cont12").val("0");
    }
    ;

    var porcentaje1 = document.getElementById("Ret13").value;
    var ProgramadosCreditos = document.getElementById("RetProg13").value;
    if (ProgramadosCreditos > 0) {
        porcentaje1 = (porcentaje1 * 100) / ProgramadosCreditos;
        $("#Cont13").val(Math.round(porcentaje1) + "%");
    }
    else {
        $("#Cont13").val("0");
    }
    ;


    porcentajeProgramado(matricula);
  
}


//Calcula los %Cred. Programados/Total en carrera y el %Cred. Contablizados/Total en carrera	
function porcentajeProgramado(matricula) {

    //debugger //Esta función se llama dos veces, revisar el por qué?

    //Programados
    var creditostotales = document.getElementById("txtCreditos").value;

    var creditosllevados = document.getElementById("RetProg1").value;

    var calculo1 = Math.round((creditosllevados * 100) / creditostotales);
    $("#TotalCarrera1").val(calculo1 + "%");

    creditosllevados = document.getElementById("RetProg2").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    $("#TotalCarrera2").val(calculo1 + "%");

    creditosllevados = document.getElementById("RetProg3").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    $("#TotalCarrera3").val(calculo1 + "%");

    creditosllevados = document.getElementById("RetProg4").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
   
    $("#TotalCarrera4").val(calculo1 + "%");

    creditosllevados = document.getElementById("RetProg5").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#TotalCarrera5").val(calculo1 + "%");


    creditosllevados = document.getElementById("RetProg6").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#TotalCarrera6").val(calculo1 + "%");

    creditosllevados = document.getElementById("RetProg7").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#TotalCarrera7").val(calculo1 + "%");

    creditosllevados = document.getElementById("RetProg8").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#TotalCarrera8").val(calculo1 + "%");

    creditosllevados = document.getElementById("RetProg9").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#TotalCarrera9").val(calculo1 + "%");

    creditosllevados = document.getElementById("RetProg10").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#TotalCarrera10").val(calculo1 + "%");

    creditosllevados = document.getElementById("RetProg11").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#TotalCarrera11").val(calculo1 + "%");

    creditosllevados = document.getElementById("RetProg12").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#TotalCarrera12").val(calculo1 + "%");

    creditosllevados = document.getElementById("RetProg13").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#TotalCarrera13").val(calculo1 + "%");


    //contabilizados
     creditosllevados = document.getElementById("Ret1").value;
     calculo1 = Math.round((creditosllevados * 100) / creditostotales);
     if (calculo1 > 100) {
         calculo1 = 100;
     }
    $("#ContabiTotal1").val(calculo1 + "%");

    creditosllevados = document.getElementById("Ret2").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#ContabiTotal2").val(calculo1 + "%");

    creditosllevados = document.getElementById("Ret3").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#ContabiTotal3").val(calculo1 + "%");

    creditosllevados = document.getElementById("Ret4").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#ContabiTotal4").val(calculo1 + "%");

    creditosllevados = document.getElementById("Ret5").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#ContabiTotal5").val(calculo1 + "%");

    creditosllevados = document.getElementById("Ret6").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#ContabiTotal6").val(calculo1 + "%");

    creditosllevados = document.getElementById("Ret7").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#ContabiTotal7").val(calculo1 + "%");

    creditosllevados = document.getElementById("Ret8").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#ContabiTotal8").val(calculo1 + "%");

    creditosllevados = document.getElementById("Ret9").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#ContabiTotal9").val(calculo1 + "%");

    creditosllevados = document.getElementById("Ret10").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#ContabiTotal10").val(calculo1 + "%");

    creditosllevados = document.getElementById("Ret11").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#ContabiTotal11").val(calculo1 + "%");

    creditosllevados = document.getElementById("Ret12").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#ContabiTotal12").val(calculo1 + "%");

    creditosllevados = document.getElementById("Ret13").value;
    calculo1 = Math.round(((creditosllevados * 100) / creditostotales) + calculo1);
    if (calculo1 > 100) {
        calculo1 = 100;
    }
    $("#ContabiTotal13").val(calculo1 + "%");
    
    Cajasdela6_10(matricula);
    myChart2.destroy();
    llenartabla3();

    myChart4.destroy();
    llenartabla4();
 
    Comprobarcajas();
}


//Evalua la situacion del alumno para mostrar un semaforo
function semaforo(x) {
    var promediodecreditos = document.getElementById("txtPrmCrSem").value;
    var especialesacumuladas = document.getElementById("txtEspAcumulado").value;

    var estadodelalumno = document.getElementById("txtinscrtoVigente").value;

    if (estadodelalumno == "Egresado") {
        $("#txtEstado").val("NORMAL");
        $("#txtSituacionRezago").val("No");
        $("#txtTermCarrera").val("Finalizo");
        document.getElementById('txtEstado').style.backgroundColor = 'rgba(89, 187, 89)';
        document.getElementById('txtEstado').style.color = 'black';
        document.getElementById('txtSituacionRezago').style.backgroundColor = 'rgba(89, 187, 89)';
        document.getElementById('txtSituacionRezago').style.color = 'black';
        document.getElementById('txtTermCarrera').style.backgroundColor = 'rgba(89, 187, 89)';
        document.getElementById('txtTermCarrera').style.color = 'black';

    } else {
        var promediodecreditos = document.getElementById("txtPrmCrSem").value;
        var promedioprogramado = document.getElementById("txtPrmProgSem").value;

        if (promediodecreditos <= promedioprogramado && x < 3) {
            $("#txtEstado").val("NORMAL");
            $("#txtSituacionRezago").val("No");
            $("#txtTermCarrera").val("Posible");
            document.getElementById('txtEstado').style.backgroundColor = 'rgba(89, 187, 89)';
            document.getElementById('txtEstado').style.color = 'black';
            document.getElementById('txtSituacionRezago').style.backgroundColor = 'rgba(89, 187, 89)';
            document.getElementById('txtSituacionRezago').style.color = 'black';
            document.getElementById('txtTermCarrera').style.backgroundColor = 'rgba(89, 187, 89)';
            document.getElementById('txtTermCarrera').style.color = 'black';

        } else {
            $("#txtEstado").val("Precaución");
            $("#txtSituacionRezago").val("Si");
            $("#txtTermCarrera").val("Posible");
            document.getElementById('txtEstado').style.backgroundColor = 'rgba(255, 238, 99)';
            document.getElementById('txtEstado').style.color = 'black';
            document.getElementById('txtSituacionRezago').style.backgroundColor = 'rgba(255, 238, 99)';
            document.getElementById('txtSituacionRezago').style.color = 'black';
            document.getElementById('txtTermCarrera').style.backgroundColor = 'rgba(89, 187, 89)';
            document.getElementById('txtTermCarrera').style.color = 'black';
        }

    }

    if (estadodelalumno == "Baja Definitiva" || x >= 6) {
        $("#txtEstado").val("No termina");
        $("#txtSituacionRezago").val("Si");
        $("#txtTermCarrera").val("Imposible");
        document.getElementById('txtEstado').style.backgroundColor = 'rgba(189, 22, 22)';
        document.getElementById('txtEstado').style.color = 'white';
        document.getElementById('txtSituacionRezago').style.backgroundColor = 'rgba(189, 22, 22)';
        document.getElementById('txtSituacionRezago').style.color = 'white';
        document.getElementById('txtTermCarrera').style.backgroundColor = 'rgba(189, 22, 22)';
        document.getElementById('txtTermCarrera').style.color = 'white';
    }
}


//Realiza el calculo de algunos capos finales como cerditos por aprobar, y el promedio de creditos Prog/Sem
 function Cajasdela6_10(matricula) {
    Promedio_de_créditos()

    var semestres_disponibles = document.getElementById("txtsemDisponibles").value;

    var sumarC1 = document.getElementById("Ret1").value;
    var sumarC2 = document.getElementById("Ret2").value;
    var sumarC3 = document.getElementById("Ret3").value;
    var sumarC4 = document.getElementById("Ret4").value;
    var sumarC5 = document.getElementById("Ret5").value;
    var sumarC6 = document.getElementById("Ret6").value;
    var sumarC7 = document.getElementById("Ret7").value;
    var sumarC8 = document.getElementById("Ret8").value;
    var sumarC9 = document.getElementById("Ret9").value;
    var sumarC10 = document.getElementById("Ret10").value;
    var sumarC11 = document.getElementById("Ret11").value;
    var sumarC12 = document.getElementById("Ret12").value;
    var sumarC13 = document.getElementById("Ret13").value;
    var sumatotal = 0;
   
    var creditos_totales = document.getElementById("txtCreditos").value;
    
    sumatotal = parseFloat(creditos_totales) - (parseFloat(sumarC1) + parseFloat(sumarC2) + parseFloat(sumarC3) + parseFloat(sumarC4) + parseFloat(sumarC5) + parseFloat(sumarC6) + parseFloat(sumarC7) + parseFloat(sumarC8) + parseFloat(sumarC9) + parseFloat(sumarC10) + parseFloat(sumarC11) + parseFloat(sumarC12) + parseFloat(sumarC13));
    $("#txtCredAprob").val("" + sumatotal);

    if (semestres_disponibles<=0) {
     $("#txtPrmCrSem").val("" + sumatotal)
    } else {
        var promDisponible = parseFloat(sumatotal) / parseFloat(semestres_disponibles);
        $("#txtPrmCrSem").val(Math.round(promDisponible));
     
    }


    //comprobar condiciones para el if de terminacion de carrera

    //var semestre_actual = document.getElementById("txtsemestreActual").value;
    //if (semestre_actual >= 10) {

    //    $("#txtTermCarrera").val("Posible");
    //} else {
    //    $("#txtTermCarrera").val("Si");
    //}


    cajas_Acumuladas(matricula);

}

//calcula repes acumuladas/pendientes y especiales acumuladas/pendientes
function cajas_Acumuladas(matricula) {
 
    WEB.webservices.wsTrayectoriaIndividual.totalRepesAcumuladas(matricula, function (result) {
        if (result) {
            var datos = (JSON.parse(result));

            $("#txtRepAcumulado").val(datos[0].PConcepto);
        } else {
         
            alert("nada");
        }
    },
      function (error) {
          if (error._exceptionType == "System.Security.SecurityException") {
              $("#cntMsg").text(error._message);
              $("#cntMsg").parent().show();
          } else {
              $("#msgError").text(error._message);
              $("#mdlError").modal().show();
          }
      });

    WEB.webservices.wsTrayectoriaIndividual.totalRepesPendientes(matricula, function (result) {
        if (result) {
            var datos = (JSON.parse(result));
          
            $("#txtRepPendiente").val(datos[0].PConcepto);
        } else {
         
            alert("nada");
        }
    },
    function (error) {
        if (error._exceptionType == "System.Security.SecurityException") {
            $("#cntMsg").text(error._message);
            $("#cntMsg").parent().show();
        } else {
            $("#msgError").text(error._message);
            $("#mdlError").modal().show();
        }
    });

    WEB.webservices.wsTrayectoriaIndividual.totalEspecialesAcum(matricula, function (result) {
        if (result) {
            var datos = (JSON.parse(result));
          
            $("#txtEspAcumulado").val(datos[0].PConcepto);
            var especialesacumuladas = document.getElementById("txtEspAcumulado").value;
         
            semaforo(especialesacumuladas);
          
        } else {
         
            alert("nada");
        }
    },
 function (error) {
     if (error._exceptionType == "System.Security.SecurityException") {
         $("#cntMsg").text(error._message);
         $("#cntMsg").parent().show();
     } else {
         $("#msgError").text(error._message);
         $("#mdlError").modal().show();
     }
 });

    WEB.webservices.wsTrayectoriaIndividual.totalEspecialesPen(matricula, function (result) {
        if (result) {
            var datos = (JSON.parse(result));
         
            $("#txtEspPendientes").val(datos[0].PConcepto);
        } else {
         
            alert("nada");
        }
    },
function (error) {
    if (error._exceptionType == "System.Security.SecurityException") {
        $("#cntMsg").text(error._message);
        $("#cntMsg").parent().show();
    } else {
        $("#msgError").text(error._message);
        $("#mdlError").modal().show();
    }
});
   
 
}


//Rellena los campos vacios de los semestres sin cursar
function Comprobarcajas() {
    var Materia1 = document.getElementById("Csem1").value;
    if (Materia1 == 0 || Materia1=="-") {
        $("#Csem1").val("0");
        $("#Psem1").val("0");
        $("#Rsem1").val("0");
        $("#Msem1").val("0");
        $("#RetProg1").val("0");
        $("#CrdInscritos1").val("0");
        $("#Ret1").val("0");
        $("#Cont1").val("0");
        $("#TotalCarrera1").val("0");
        $("#ContabiTotal1").val("0");
    }

     Materia1 = document.getElementById("Csem2").value;
    if (Materia1 == 0 || Materia1=="-") {
        $("#Csem2").val("0");
        $("#Psem2").val("0");
        $("#Rsem2").val("0");
        $("#Msem2").val("0");
        $("#RetProg2").val("0");
        $("#CrdInscritos2").val("0");
        $("#Ret2").val("0");
        $("#Cont2").val("0");
        $("#TotalCarrera2").val("0");
        $("#ContabiTotal2").val("0");
    }


    Materia1 = document.getElementById("Csem3").value;
    if (Materia1 == 0 || Materia1=="-") {
        $("#Csem3").val("0");
        $("#Psem3").val("0");
        $("#Rsem3").val("0");
        $("#Msem3").val("0");
        $("#RetProg3").val("0");
        $("#CrdInscritos3").val("0");
        $("#Ret3").val("0");
        $("#Cont3").val("0");
        $("#TotalCarrera3").val("0");
        $("#ContabiTotal3").val("0");
    }


    Materia1 = document.getElementById("Csem4").value;
    if (Materia1 == 0 || Materia1=="-") {
        $("#Csem4").val("0");
        $("#Psem4").val("0");
        $("#Rsem4").val("0");
        $("#Msem4").val("0");
        $("#RetProg4").val("0");
        $("#CrdInscritos4").val("0");
        $("#Ret4").val("0");
        $("#Cont4").val("0");
        $("#TotalCarrera4").val("0");
        $("#ContabiTotal4").val("0");
    }

    Materia1 = document.getElementById("Csem5").value;
    if (Materia1 == 0 || Materia1=="-") {
        $("#Csem5").val("0");
        $("#Psem5").val("0");
        $("#Rsem5").val("0");
        $("#Msem5").val("0");
        $("#RetProg5").val("0");
        $("#CrdInscritos5").val("0");
        $("#Ret5").val("0");
        $("#Cont5").val("0");
        $("#TotalCarrera5").val("0");
        $("#ContabiTotal5").val("0");
    }



    Materia1 = document.getElementById("Csem6").value;
    if (Materia1 == 0 || Materia1=="-") {
        $("#Csem6").val("0");
        $("#Psem6").val("0");
        $("#Rsem6").val("0");
        $("#Msem6").val("0");
        $("#RetProg6").val("0");
        $("#CrdInscritos6").val("0");
        $("#Ret6").val("0");
        $("#Cont6").val("0");
        $("#TotalCarrera6").val("0");
        $("#ContabiTotal6").val("0");
    }


    Materia1 = document.getElementById("Csem7").value;
    if (Materia1 == 0 || Materia1=="-") {
        $("#Csem7").val("0");
        $("#Psem7").val("0");
        $("#Rsem7").val("0");
        $("#Msem7").val("0");
        $("#RetProg7").val("0");
        $("#CrdInscritos7").val("0");
        $("#Ret7").val("0");
        $("#Cont7").val("0");
        $("#TotalCarrera7").val("0");
        $("#ContabiTotal7").val("0");
    }


    Materia1 = document.getElementById("Csem8").value;
    if (Materia1 == 0 || Materia1=="-") {
        $("#Csem8").val("0");
        $("#Psem8").val("0");
        $("#Rsem8").val("0");
        $("#Msem8").val("0");
        $("#RetProg8").val("0");
        $("#CrdInscritos8").val("0");
        $("#Ret8").val("0");
        $("#Cont8").val("0");
        $("#TotalCarrera8").val("0");
        $("#ContabiTotal8").val("0");
    }


    Materia1 = document.getElementById("Csem9").value;
    if (Materia1 == 0 || Materia1=="-") {
        $("#Csem9").val("0");
        $("#Psem9").val("0");
        $("#Rsem9").val("0");
        $("#Msem9").val("0");
        $("#RetProg9").val("0");
        $("#CrdInscritos9").val("0");
        $("#Ret9").val("0");
        $("#Cont9").val("0");
        $("#TotalCarrera9").val("0");
        $("#ContabiTotal9").val("0");
    }

    Materia1 = document.getElementById("Csem10").value;
    if (Materia1 == 0 || Materia1=="-") {
        $("#Csem10").val("0");
        $("#Psem10").val("0");
        $("#Rsem10").val("0");
        $("#Msem10").val("0");
        $("#RetProg10").val("0");
        $("#CrdInscritos10").val("0");
        $("#Ret10").val("0");
        $("#Cont10").val("0");
        $("#TotalCarrera10").val("0");
        $("#ContabiTotal10").val("0");
    }



    Materia1 = document.getElementById("Csem11").value;
    if (Materia1 == 0 || Materia1=="-") {
        $("#Csem11").val("0");
        $("#Psem11").val("0");
        $("#Rsem11").val("0");
        $("#Msem11").val("0");
        $("#RetProg11").val("0");
        $("#CrdInscritos11").val("0");
        $("#Ret11").val("0");
        $("#Cont11").val("0");
        $("#TotalCarrera11").val("0");
        $("#ContabiTotal11").val("0");
    }

    Materia1 = document.getElementById("Csem12").value;
    if (Materia1 == 0 || Materia1=="-") {
        $("#Csem12").val("0");
        $("#Psem12").val("0");
        $("#Rsem12").val("0");
        $("#Msem12").val("0");
        $("#RetProg12").val("0");
        $("#CrdInscritos12").val("0");
        $("#Ret12").val("0");
        $("#Cont12").val("0");
        $("#TotalCarrera12").val("0");
        $("#ContabiTotal12").val("0");
    }


    Materia1 = document.getElementById("Csem13").value;
    if (Materia1 == 0 || Materia1=="-") {
        $("#Csem13").val("0");
        $("#Psem13").val("0");
        $("#Rsem13").val("0");
        $("#Msem13").val("0");
        $("#RetProg13").val("0");
        $("#CrdInscritos13").val("0");
        $("#Ret13").val("0");
        $("#Cont13").val("0");
        $("#TotalCarrera13").val("0");
        $("#ContabiTotal13").val("0");
    }


    document.getElementById("loadinchange").style.height = "0px";
    document.getElementById("imgaoultar").style.height = "auto";

    document.getElementById("loadinchange2").style.height = "0px";
    document.getElementById("imgaoultar2").style.height = "auto";

    document.getElementById("loadinchange3").style.height = "0px";
    document.getElementById("imgaoultar3").style.height = "auto";

}


//Calcula el Promedio de créditos Prog/Sem
function Promedio_de_créditos(){
    var credd1 = document.getElementById("RetProg1").value;
    var credd2 = document.getElementById("RetProg2").value;
    var credd3 = document.getElementById("RetProg3").value;
    var credd4 = document.getElementById("RetProg4").value;
    var credd5 = document.getElementById("RetProg5").value;
    var credd6 = document.getElementById("RetProg6").value;
    var credd7 = document.getElementById("RetProg7").value;
    var credd8 = document.getElementById("RetProg8").value;
    var credd9 = document.getElementById("RetProg9").value;
    var credd10 = document.getElementById("RetProg10").value;
    var credd11 = document.getElementById("RetProg11").value;
    var credd12 = document.getElementById("RetProg12").value;
    var credd13 = document.getElementById("RetProg13").value;
    var semTerminados = document.getElementById("txtsemTerminados").value;
    var total;
    var total2;
    if (credd1 == 0 || credd1 == "-") {
        credd1 = 0;
    }
    if (credd2 == 0 || credd1 == "-") {
        credd2 = 0;
    }
    if (credd3 == 0 || credd1 == "-") {
        credd3 = 0;
    }
    if (credd4 == 0 || credd1 == "-") {
        credd4 = 0;
    }
    if (credd5 == 0 || credd1 == "-") {
        credd5 = 0;
    }
    if (credd6 == 0 || credd1 == "-") {
        credd6 = 0;
    }
    if (credd7 == 0 || credd1 == "-") {
        credd7 = 0;
    }
    if (credd8 == 0 || credd1 == "-") {
        credd8 = 0;
    }
    if (credd9 == 0 || credd1 == "-") {
        credd9 = 0;
    }
    if (credd10 == 0 || credd1 == "-") {
        credd10 = 0;
    }
    if (credd11 == 0 || credd1 == "-") {
        credd11 = 0;
    }
    if (credd12 == 0 || credd1 == "-") {
        credd12 = 0;
    }
    if (credd13 == 0 || credd1 == "-") {
        credd13 = 0;
    }



    total = parseFloat(credd1) + (parseFloat(credd2) + parseFloat(credd3) + parseFloat(credd4) + parseFloat(credd5) + parseFloat(credd6) + parseFloat(credd7) + parseFloat(credd8) + parseFloat(credd9) + parseFloat(credd10) + parseFloat(credd11) + parseFloat(credd12) + parseFloat(credd13));
   
    if(semTerminados==0){
        total2 = "0";
        $("#txtPrmProgSem").val(total2);

    } else {
        total2 = Math.round(parseFloat(total) / parseFloat(semTerminados));

        $("#txtPrmProgSem").val(total2);
    }
}




/////////////////////////////////////////////////////////////////////
    //Graficas



//myChart

//toma datos del alumno y llena la grafica de materias tomadas y aprobadas
function llenartabla() {
    //tabla1
    document.getElementById("TablaPromedio2").style.height = "auto";
    document.getElementById("loadinchange5").style.height = "0px";
    var Materia1 = document.getElementById("Csem1").value;
    var MateriaPas1 = document.getElementById("Psem1").value;
    var CPromedio1 = document.getElementById("Msem1").value;

    var Materia2 = document.getElementById("Csem2").value;
    var MateriaPas2 = document.getElementById("Psem2").value;
    var CPromedio2 = document.getElementById("Msem2").value;

    var Materia3 = document.getElementById("Csem3").value;
    var MateriaPas3 = document.getElementById("Psem3").value;
    var CPromedio3 = document.getElementById("Msem3").value;

    var Materia4 = document.getElementById("Csem4").value;
    var MateriaPas4 = document.getElementById("Psem4").value;
    var CPromedio4 = document.getElementById("Msem4").value;

    var Materia5 = document.getElementById("Csem5").value;
    var MateriaPas5 = document.getElementById("Psem5").value;
    var CPromedio5 = document.getElementById("Msem5").value;

    var Materia6 = document.getElementById("Csem6").value;
    var MateriaPas6 = document.getElementById("Psem6").value;
    var CPromedio6 = document.getElementById("Msem6").value;

    var Materia7 = document.getElementById("Csem7").value;
    var MateriaPas7 = document.getElementById("Psem7").value;
    var CPromedio7 = document.getElementById("Msem7").value;

    var Materia8 = document.getElementById("Csem8").value;
    var MateriaPas8 = document.getElementById("Psem8").value;
    var CPromedio8 = document.getElementById("Msem8").value;

    var Materia9 = document.getElementById("Csem9").value;
    var MateriaPas9 = document.getElementById("Psem9").value;
    var CPromedio9 = document.getElementById("Msem9").value;

    var Materia10 = document.getElementById("Csem10").value;
    var MateriaPas10 = document.getElementById("Psem10").value;
    var CPromedio10 = document.getElementById("Msem10").value;

    var Materia11 = document.getElementById("Csem11").value;
    var MateriaPas11 = document.getElementById("Psem11").value;
    var CPromedio11 = document.getElementById("Msem11").value;

    var Materia12 = document.getElementById("Csem12").value;
    var MateriaPas12 = document.getElementById("Psem12").value;
    var CPromedio12 = document.getElementById("Msem12").value;

    var Materia13 = document.getElementById("Csem13").value;
    var MateriaPas13 = document.getElementById("Psem13").value;
    var CPromedio13 = document.getElementById("Msem13").value;


    //tabla de materias aprobadas
    const data = {
         labels:  ['Semestre 1', 'Semestre 2', 'Semestre 3', 'Semestre 4', 'Semestre 5', 'Semestre 6', 'Semestre 7', 'Semestre 8', 'Semestre 9', 'Semestre 10', 'Semestre 11', 'Semestre 12', 'Semestre 13'],
        datasets: [{
            label: 'Asignaturas Inscritas',
            data: [Materia1, Materia2, Materia3, Materia4, Materia5, Materia6, Materia7, Materia8, Materia9, Materia10, Materia11, Materia12, Materia13],
            backgroundColor: ['rgba(0, 157, 255, 0.74)'],
            borderColor: ['rgba(54, 162, 235, 1)', ],
            borderWidth: 1,
            borderRadius: 5,
        },
            {
                label: 'Asignaturas Aprobadas',
                data: [MateriaPas1, MateriaPas2, MateriaPas3, MateriaPas4, MateriaPas5, MateriaPas6, MateriaPas7, MateriaPas8, MateriaPas9, MateriaPas10, MateriaPas11, MateriaPas12, MateriaPas13],
                backgroundColor: ['rgba(29, 156, 42, 0.8)'],
                borderColor: ['rgba(125, 255, 50, 0.8)'],
                borderWidth: 1,
                borderRadius: 5,
            }]
    };
    const config = {

        type: 'bar',
        data,
        options: {
            scales: {
                x:{
                  
                },
                y: {
                    beginAtZero: true,
                    display: true,
                title: {
                    display: true,
                    text: 'Asignaturas'
                }
                }
            }
        }
    };

    myChart = new Chart(document.getElementById('myChart'), config);



}


//grafica de materias vacia
const ctx = document.getElementById('myChart').getContext('2d');

let myChart = new Chart(ctx, {
    type: 'bar',
    data: {
         labels: ['Semestre 1', 'Semestre 2', 'Semestre 3', 'Semestre 4', 'Semestre 5', 'Semestre 6', 'Semestre 7', 'Semestre 8', 'Semestre 9', 'Semestre 10', 'Semestre 11', 'Semestre 12', 'Semestre 13'],
        datasets: [{
            label: 'Asignaturas Inscritas',
            data:
                [, , , , , , , , , , , , ],
            backgroundColor: [

                'rgba(54, 162, 235, 0.2)'
            ],
            borderColor: [
                'rgba(54, 162, 235, 1)',
            ],
            borderWidth: 1,
        }, {
            label: 'Asignaturas Aprobadas',
            data:

                [, , , , , , , , , , , , ],

            backgroundColor: [

                'rgba(29, 156, 42, 0.8)'

            ],
            borderColor: [

                'rgba(125, 255, 50, 0.8)'
            ],
            borderWidth: 1,
        }
        ]
    },
    options: {
        scales: {
            y: {
                beginAtZero: true,
                display: true,
            title: {
                display: true,
                text: 'Asignaturas'
            }
            }
        }
    }
});




//Grafica de Promedios
//myChart3
function llenatabla2() {
    document.getElementById("TablaPromedio").style.height = "auto";
    document.getElementById("loadinchange4").style.height = "0px";

    var CPromedio1 = document.getElementById("Msem1").value;

    var CPromedio2 = document.getElementById("Msem2").value;

    var CPromedio3 = document.getElementById("Msem3").value;

    var CPromedio4 = document.getElementById("Msem4").value;

    var CPromedio5 = document.getElementById("Msem5").value;

    var CPromedio6 = document.getElementById("Msem6").value;

    var CPromedio7 = document.getElementById("Msem7").value;

    var CPromedio8 = document.getElementById("Msem8").value;

    var CPromedio9 = document.getElementById("Msem9").value;

    var CPromedio10 = document.getElementById("Msem10").value;

    var CPromedio11 = document.getElementById("Msem11").value;

    var CPromedio12 = document.getElementById("Msem12").value;

    var CPromedio13 = document.getElementById("Msem13").value;

    //tabla de materias aprobadas
    const data = {
         labels: ['Semestre 1', 'Semestre 2', 'Semestre 3', 'Semestre 4', 'Semestre 5', 'Semestre 6', 'Semestre 7', 'Semestre 8', 'Semestre 9', 'Semestre 10', 'Semestre 11', 'Semestre 12', 'Semestre 13'],
        datasets: [{
            label: 'Promedio',
            data: [CPromedio1, CPromedio2, CPromedio3, CPromedio4, CPromedio5, CPromedio6, CPromedio7, CPromedio8, CPromedio9, CPromedio10, CPromedio11, CPromedio12, CPromedio13],
            backgroundColor: ['rgba(0, 157, 255, 0.74)'],
            borderColor: ['rgba(54, 162, 235, 1)', ],
            borderWidth: 1,
            borderRadius: 5,
        }]
    };
    const config = {

        type: 'bar',
        data,
        options: {
            scales: {
                y: {
                    beginAtZero: true,
                    display: true,
                    title: {
                        display: true,
                        text: 'Promedio'
                    }
                }
            }
        }
    };

    myChart3 = new Chart(document.getElementById('myChart3'), config);

}



//Grafica de promedios vacia
const ctx3 = document.getElementById('myChart3').getContext('2d');
let myChart3 = new Chart(ctx3, {
    type: 'bar',
    data: {
         labels: ['Semestre 1', 'Semestre 2', 'Semestre 3', 'Semestre 4', 'Semestre 5', 'Semestre 6', 'Semestre 7', 'Semestre 8', 'Semestre 9', 'Semestre 10', 'Semestre 11', 'Semestre 12', 'Semestre 13'],
        datasets: [{

            label: 'Promedio del semestre inscrito',
            data:

                [, , , , , , , , , , , , ],

            backgroundColor: [

                'rgba(54, 162, 235, 0.2)'
            ],
            borderColor: [

                'rgba(54, 162, 235, 1)',

            ],
            borderWidth: 1,
        }




        ]
    },
    options: {
        scales: {
            y: {
                beginAtZero: true,
                display: true,
                title: {
                    display: true,
                    text: 'Promedio'
                }
            }
        }
    }
});



//Grafica de porcentaje de creditos con los crediots programados
//myChart3
function llenartabla3() {
   
    document.getElementById("TablaPromedio3").style.height = "auto";
    document.getElementById("loadinchange6").style.height = "0px";
    var Materia1 = null;
    var MateriaPas1 = null;

    var Materia2 = null;
    var MateriaPas2 = null;

    var Materia3 = null;
    var MateriaPas3 = null;

    var Materia4 = null;
    var MateriaPas4 = null;

    var Materia5 = null;
    var MateriaPas5 = null;

    var Materia6 = null;
    var MateriaPas6 = null;

    var Materia7 = null;
    var MateriaPas7 = null;

    var Materia8 = null;
    var MateriaPas8 = null;

    var Materia9 = null;
    var MateriaPas9 = null;

    var Materia10 = null;
    var MateriaPas10 = null;

    var Materia11 = null;
    var MateriaPas11 = null;

    var Materia12 = null;
    var MateriaPas12 = null;

    var Materia13 = null;
    var MateriaPas13 = null;

  

    var semestresterminados = document.getElementById("txtsemTerminados").value;

    
   
    if(semestresterminados>=1){
        var Materia1 = document.getElementById("TotalCarrera1").value.substring(0, document.getElementById("TotalCarrera1").value.length - 1);
        var MateriaPas1 = document.getElementById("ContabiTotal1").value.substring(0, document.getElementById("ContabiTotal1").value.length - 1);
    }
    if(semestresterminados>=2 ){
        var Materia2 = document.getElementById("TotalCarrera2").value.substring(0, document.getElementById("TotalCarrera2").value.length - 1);
        var MateriaPas2 = document.getElementById("ContabiTotal2").value.substring(0, document.getElementById("ContabiTotal2").value.length - 1);
    }
    if (semestresterminados>=3) {
        var Materia3 = document.getElementById("TotalCarrera3").value.substring(0, document.getElementById("TotalCarrera3").value.length - 1);
        var MateriaPas3 = document.getElementById("ContabiTotal3").value.substring(0, document.getElementById("ContabiTotal3").value.length - 1);
    }
    if (semestresterminados >= 4) {
        var Materia4 = document.getElementById("TotalCarrera4").value.substring(0, document.getElementById("TotalCarrera4").value.length - 1);
        var MateriaPas4 = document.getElementById("ContabiTotal4").value.substring(0, document.getElementById("ContabiTotal4").value.length - 1);
    }

    if (semestresterminados >= 5) {
        var Materia5 = document.getElementById("TotalCarrera5").value.substring(0, document.getElementById("TotalCarrera5").value.length - 1);
        var MateriaPas5 = document.getElementById("ContabiTotal5").value.substring(0, document.getElementById("ContabiTotal5").value.length - 1);
    }
    if (semestresterminados >= 6) {
        var Materia6 = document.getElementById("TotalCarrera6").value.substring(0, document.getElementById("TotalCarrera6").value.length - 1);
        var MateriaPas6 = document.getElementById("ContabiTotal6").value.substring(0, document.getElementById("ContabiTotal6").value.length - 1);
    }
    if (semestresterminados >= 7) {
        var Materia7 = document.getElementById("TotalCarrera7").value.substring(0, document.getElementById("TotalCarrera7").value.length - 1);
        var MateriaPas7 = document.getElementById("ContabiTotal7").value.substring(0, document.getElementById("ContabiTotal7").value.length - 1);
    }
    if (semestresterminados >= 8) {
        var Materia8 = document.getElementById("TotalCarrera8").value.substring(0, document.getElementById("TotalCarrera8").value.length - 1);
        var MateriaPas8 = document.getElementById("ContabiTotal8").value.substring(0, document.getElementById("ContabiTotal8").value.length - 1);
    }
    if (semestresterminados >= 9) {
        var Materia9 = document.getElementById("TotalCarrera9").value.substring(0, document.getElementById("TotalCarrera9").value.length - 1);
        var MateriaPas9 = document.getElementById("ContabiTotal9").value.substring(0, document.getElementById("ContabiTotal9").value.length - 1);
    }
    if (semestresterminados >= 10) {
        var Materia10 = document.getElementById("TotalCarrera10").value.substring(0, document.getElementById("TotalCarrera10").value.length - 1);
        var MateriaPas10 = document.getElementById("ContabiTotal10").value.substring(0, document.getElementById("ContabiTotal10").value.length - 1);
    }
    if (semestresterminados >= 11) {
        var Materia11 = document.getElementById("TotalCarrera11").value.substring(0, document.getElementById("TotalCarrera11").value.length - 1);
        var MateriaPas11 = document.getElementById("ContabiTotal11").value.substring(0, document.getElementById("ContabiTotal11").value.length - 1);
    }
    if (semestresterminados >= 12) {
        var Materia12 = document.getElementById("TotalCarrera12").value.substring(0, document.getElementById("TotalCarrera12").value.length - 1);
        var MateriaPas12 = document.getElementById("ContabiTotal12").value.substring(0, document.getElementById("ContabiTotal12").value.length - 1);
    }
    if (semestresterminados >= 13) {
        var Materia13 = document.getElementById("TotalCarrera13").value.substring(0, document.getElementById("TotalCarrera13").value.length - 1);
        var MateriaPas13 = document.getElementById("ContabiTotal13").value.substring(0, document.getElementById("ContabiTotal13").value.length - 1);
    }





    //
    const data = {
         labels: ['Semestre 1', 'Semestre 2', 'Semestre 3', 'Semestre 4', 'Semestre 5', 'Semestre 6', 'Semestre 7', 'Semestre 8', 'Semestre 9', 'Semestre 10', 'Semestre 11', 'Semestre 12', 'Semestre 13'],
        datasets: [{
            label: '% Créditos programados durante la carrera',
            data: [Materia1, Materia2, Materia3, Materia4, Materia5, Materia6, Materia7, Materia8, Materia9, Materia10, Materia11, Materia12, Materia13],
            //
            backgroundColor: ['rgba(54, 162, 235, 0.2)'],
            borderColor: ['rgba(54, 162, 235, 1)'],
            borderWidth: 1,
            fill: true,
        },
            {
                label: '% Créditos alcanzados',
                data: [MateriaPas1, MateriaPas2, MateriaPas3, MateriaPas4, MateriaPas5, MateriaPas6, MateriaPas7, MateriaPas8, MateriaPas9, MateriaPas10, MateriaPas11, MateriaPas12, MateriaPas13],
                //
                backgroundColor: ['rgba(0, 161, 0, 0.48)'],
                borderColor: ['rgba(0, 160, 0, 1)'],
                borderWidth: 1,
                fill: true,
            }]
    };
    const config = {
        type: 'line',
        data,
            options: {
                scales: {
                    y: {
                        beginAtZero: true,
                        display: true,
                        title: {
                            display: true,
                            text: 'Porcentaje de la carrera'
                        }
                    }
                }
            }
    };
    myChart2 = new Chart(document.getElementById('myChart2'), config);

}

//Grafica de porcentaje de creditos vacia
const ctx2 = document.getElementById('myChart2').getContext('2d');
let myChart2 = new Chart(ctx2, {
    type: 'line',
    data: {
         labels: ['Semestre 1', 'Semestre 2', 'Semestre 3', 'Semestre 4', 'Semestre 5', 'Semestre 6', 'Semestre 7', 'Semestre 8', 'Semestre 9', 'Semestre 10', 'Semestre 11', 'Semestre 12', 'Semestre 13'],
        datasets: [{
            label: '% Créditos programados durante la carrera',
            data:

                [, , , , , , , , , , , , ],

            backgroundColor: ['rgba(54, 162, 235, 0.2)'],
            borderColor: ['rgba(54, 162, 235, 1)'],
            borderWidth: 1,
            fill: true
        }, {
            label: '% Créditos alcanzados',
            data:
                //revisar esto es la predefinida
               [, , , , , , , , , , , , ],
            backgroundColor: ['rgba(0, 161, 0, 0.48)'],
            borderColor: ['rgba(0, 160, 0, 1)'],
            borderWidth: 1,
            fill: true
        }



        ]
    },
    options: {
        scales: {
            y: {
                beginAtZero: true,
                display: true,
                title: {
                    display: true,
                    text: 'Porcentaje de la carrera'
                }
            }
        }
    }
});

//Grafica de numero de creditos con respecto a los créditos inscritos
//myChart4
function llenartabla4() {
   
    document.getElementById("TablaPromedio4").style.height = "auto";
    document.getElementById("loadinchange7").style.height = "0px";
    var Materia1 = null;
    var MateriaPas1 = null;

    var Materia2 = null;
    var MateriaPas2 = null;

    var Materia3 = null;
    var MateriaPas3 = null;

    var Materia4 = null;
    var MateriaPas4 = null;

    var Materia5 = null;
    var MateriaPas5 = null;

    var Materia6 = null;
    var MateriaPas6 = null;

    var Materia7 = null;
    var MateriaPas7 = null;

    var Materia8 = null;
    var MateriaPas8 = null;

    var Materia9 = null;
    var MateriaPas9 = null;

    var Materia10 = null;
    var MateriaPas10 = null;

    var Materia11 = null;
    var MateriaPas11 = null;

    var Materia12 = null;
    var MateriaPas12 = null;

    var Materia13 = null;
    var MateriaPas13 = null;

  

    var semestresterminados = document.getElementById("txtsemTerminados").value;

    
   
    if(semestresterminados>=1){
        var Materia1 = document.getElementById("CrdInscritos1").value;
        var MateriaPas1 = document.getElementById("Ret1").value;
    }
    if(semestresterminados>=2 ){
        var Materia2 = document.getElementById("CrdInscritos2").value;
        var MateriaPas2 = document.getElementById("Ret2").value;
    }
    if (semestresterminados>=3) {
        var Materia3 = document.getElementById("CrdInscritos3").value;
        var MateriaPas3 = document.getElementById("Ret3").value;
    }
    if (semestresterminados >= 4) {
        var Materia4 = document.getElementById("CrdInscritos4").value;
        var MateriaPas4 = document.getElementById("Ret4").value;
    }

    if (semestresterminados >= 5) {
        var Materia5 = document.getElementById("CrdInscritos5").value;
        var MateriaPas5 = document.getElementById("Ret5").value;
    }
    if (semestresterminados >= 6) {
        var Materia6 = document.getElementById("CrdInscritos6").value;
        var MateriaPas6 = document.getElementById("Ret6").value;
    }
    if (semestresterminados >= 7) {
        var Materia7 = document.getElementById("CrdInscritos7").value;
        var MateriaPas7 = document.getElementById("Ret7").value;
    }
    if (semestresterminados >= 8) {
        var Materia8 = document.getElementById("CrdInscritos8").value;
        var MateriaPas8 = document.getElementById("Ret8").value;
    }
    if (semestresterminados >= 9) {
        var Materia9 = document.getElementById("CrdInscritos9").value;
        var MateriaPas9 = document.getElementById("Ret9").value;
    }
    if (semestresterminados >= 10) {
        var Materia10 = document.getElementById("CrdInscritos10").value;
        var MateriaPas10 = document.getElementById("Ret10").value;
    }
    if (semestresterminados >= 11) {
        var Materia11 = document.getElementById("CrdInscritos11").value;
        var MateriaPas11 = document.getElementById("Ret11").value;
    }
    if (semestresterminados >= 12) {
        var Materia12 = document.getElementById("CrdInscritos12").value;
        var MateriaPas12 = document.getElementById("Ret12").value;
    }
    if (semestresterminados >= 13) {
        var Materia13 = document.getElementById("CrdInscritos13").value;
        var MateriaPas13 = document.getElementById("Ret13").value;
    }





    //
    const data = {
        labels: ['Semestre 1', 'Semestre 2', 'Semestre 3', 'Semestre 4', 'Semestre 5', 'Semestre 6', 'Semestre 7', 'Semestre 8', 'Semestre 9', 'Semestre 10', 'Semestre 11', 'Semestre 12', 'Semestre 13'],
        datasets: [{
            label: '# Créditos programados durante la carrera',
            data: [Materia1, Materia2, Materia3, Materia4, Materia5, Materia6, Materia7, Materia8, Materia9, Materia10, Materia11, Materia12, Materia13],
            //
            backgroundColor: ['rgba(54, 162, 235, 0.2)'],
            borderColor: ['rgba(54, 162, 235, 1)'],
            borderWidth: 1,
            fill: true,
        },
            {
                label: '# Créditos alcanzados',
                data: [MateriaPas1, MateriaPas2, MateriaPas3, MateriaPas4, MateriaPas5, MateriaPas6, MateriaPas7, MateriaPas8, MateriaPas9, MateriaPas10, MateriaPas11, MateriaPas12, MateriaPas13],
                //
                backgroundColor: ['rgba(0, 161, 0, 0.48)'],
                borderColor: ['rgba(0, 160, 0, 1)'],
                borderWidth: 1,
                fill: true,
            }]
    };
    const config = {
        type: 'line',
        data,
            options: {
                scales: {
                    y: {
                        beginAtZero: true,
                        display: true,
                        title: {
                            display: true,
                            text: 'Porcentaje de la carrera'
                        }
                    }
                }
            }
    };
    myChart4 = new Chart(document.getElementById('myChart4'), config);

}

//Grafica de numero de creditos vacia
const ctx4 = document.getElementById('myChart4').getContext('2d');
let myChart4 = new Chart(ctx4, {
    type: 'line',
    data: {
        labels: ['Semestre 1', 'Semestre 2', 'Semestre 3', 'Semestre 4', 'Semestre 5', 'Semestre 6', 'Semestre 7', 'Semestre 8', 'Semestre 9', 'Semestre 10', 'Semestre 11', 'Semestre 12', 'Semestre 13'],
        datasets: [{
            label: '# Créditos programados durante la carrera',
            data:

                [, , , , , , , , , , , , ],

            backgroundColor: ['rgba(54, 162, 235, 0.2)'],
            borderColor: ['rgba(54, 162, 235, 1)'],
            borderWidth: 1,
            fill: true
        }, {
            label: '# Créditos alcanzados',
            data:
                //revisar esto es la predefinida
               [, , , , , , , , , , , , ],
            backgroundColor: ['rgba(0, 161, 0, 0.48)'],
            borderColor: ['rgba(0, 160, 0, 1)'],
            borderWidth: 1,
            fill: true
        }



        ]
    },
    options: {
        scales: {
            y: {
                beginAtZero: true,
                display: true,
                title: {
                    display: true,
                    text: 'Porcentaje de la carrera'
                }
            }
        }
    }
});