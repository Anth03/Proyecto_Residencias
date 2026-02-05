var anios;
var semestre;
var carreras;
var AnioGuardar;
var SemestreGuardar;
var CarreraGuardar;
var InicialCarrera;
var btn = document.getElementById('btnConsultar');
var a = 0, b = 0, c = 0, d = 0, e = 0, tiempo = 3000;
const ctx3 = document.getElementById('myChart3').getContext('2d');

$(document).ready(function () {
    configurarUI();

});

function configurarUI() {

    document.getElementById('btnGuardar').visibility = false;
  
    /* guarda la opcion seleccionada en el combo de año*/
    WEB.webservices.wsTrayectoriaGeneracional.getAnio(function(result) {
            anios = JSON.parse(result);
            /*Paso 2: Cargar combos*/
            var opciones = '<option value="0">--Elija un año--</option>';
            for (var i in anios) { //se utiliza la lista de los años definida previamente
                opciones += '<option value="' + (i+1) + '">' + anios[i] + '</option>';
            }
            $("#cbAnio").html(opciones);

        },
        function (error) {
            alert("algo salio mal :c");
        }
    );

    /* guarda la opcion seleccionada en el combo de semestre*/
    WEB.webservices.wsTrayectoriaGeneracional.getSemestres(function (result) {
        semestre = JSON.parse(result);
        /*Paso 2: Cargar combos*/
        var opciones = '<option value="0">--Elija un periodo--</option>';
        for (var i in semestre) { //se utiliza la lista de los semestres definida previamente
            opciones += '<option value="' + (i + 1) + '">' + semestre[i] + '</option>';
        }
        $("#cbSemestre").html(opciones);

    },
        function (error) {
            alert("algo salio mal :c");
        }
    );

    /* guarda la opcion seleccionada en el combo de carrera*/
    WEB.webservices.wsTrayectoriaGeneracional.getCarrera(function (result) {
        carreras = JSON.parse(result);
        /*Paso 2: Cargar combos*/
        var opciones = '<option value="0">--Elija una carrera--</option>';
        for (var i in carreras) { //se utiliza la lista de las carreras definida previamente
            opciones += '<option value="' + (i + 1) + '">' + carreras[i] + '</option>';
        }
        $("#cbCarrera").html(opciones);

    },
       function (error) {
           alert("algo salio mal :c");
       }
    );

};


/*Se agregan las funciones que hara el boton consultar, se cargaran las opciones de los combos */
function Consultar() {
    //btn.disabled = true;
    var ComboAnio = document.getElementById("cbAnio");
    AnioGuardar = parseInt(ComboAnio.options[ComboAnio.selectedIndex].text);


    var ComboSemestre = document.getElementById("cbSemestre");
    SemestreGuardar = (ComboSemestre.options[ComboSemestre.selectedIndex].text);


    var ComboCarrera = document.getElementById("cbCarrera");
    CarreraGuardar = (ComboCarrera.options[ComboCarrera.selectedIndex].text);
    //VALIDACIONES
    if (ComboSemestre.selectedIndex != 0 && ComboAnio.selectedIndex != 0 && ComboCarrera.selectedIndex != 0) {
        btn.setAttribute("disabled", "disabled");
        
        mostrarModal()
        Promise.resolve()
            .then(limpiacajas())
            .then(LLenarAspirantes())
            .then(llenarSemestres(SemestreGuardar, AnioGuardar))
            .then(LLenarEstudiantes())
            .then(LLenarMaterias())
            .then(setTimeout(function () {
                porcentajes();
            }, tiempo));

        Promise.resolve()
            .then(setTimeout(function () {
                ocualtarModal();
            }, tiempo));
    } else {
        alert("Verifica que hayas seleccionado una opción válida. Intenta de nuevo");
    }
    
}

//MODAL DE CARGA (MOSTAR)
function mostrarModal() {
    //obtener modal
    var modal = document.getElementById("modal1");

    //hacer visible
    modal.style.visibility = "visible";
    modal.style.opacity = 1;

    //poner animaciones a imagenes
    var borde = document.getElementById("borde");
    borde.style.animationName = "anima3";
    borde.style.animationDuration = "5s";
    borde.style.animationDelay = "2.5s";
    borde.style.animationFillMode = "forwards";

    var letras = document.getElementById("letras");
    letras.style.animationName = "anima4";
    letras.style.animationDuration = "3s";
    letras.style.animationDelay = "3s";
    letras.style.animationFillMode = "forwards";

    var engraVerde = document.getElementById("engraverde");
    engraVerde.style.animationName = "anima2";
    engraVerde.style.animationDuration = "100s";
    engraVerde.style.animationDelay = "4s";
    engraVerde.style.animationFillMode = "forwards";

    var amarillo = document.getElementById("amarillo");
    amarillo.style.animationName = "anima";
    amarillo.style.animationDuration = "4s";
    amarillo.style.animationFillMode = "forwards";
}

//OCULTAR MODAL
function ocualtarModal() {
    //obtener modal
    var modal = document.getElementById("modal1");

    //hacer invisible
    modal.style.visibility = "hidden";
    modal.style.opacity = 0;

    //poner animaciones a imagenes
    var borde = document.getElementById("borde");
    borde.style.animationName = "none";

    var letras = document.getElementById("letras");
    letras.style.animationName = "none";

    var engraVerde = document.getElementById("engraverde");
    engraVerde.style.animationName = "none";

    var amarillo = document.getElementById("amarillo");
    amarillo.style.animationName = "none";

    btn.removeAttribute("disabled");
}

/*Se llena la tabla*/
function llenarSemestres(SemInicial, Anio) {
    var peri;
    if (SemestreGuardar == "ENE-JUN") {
        peri = 2;
    } else {
        peri = 1;
    }

    var fecha = new Date();
    var semestres = fecha.getFullYear() - parseInt(AnioGuardar);

    semestres *= 2;

    if (peri == 2) { semestres += 1; }

    if(semestres > 13){
        semestres = 13;
    }

    if (semestres == 1) {
        tiempo = 13000;
    } else if (semestres == 2) {
        tiempo = 29000;
    } else if (semestres == 3) {
        tiempo = 29000;
    } else if (semestres == 4) {
        tiempo = 44000;
    } else if (semestres == 5) {
        tiempo = 44000
    } else if (semestres == 6) {
        tiempo = 58000
    } else if (semestres == 7) {
        tiempo = 58000
    } else if (semestres == 8) {
        tiempo = 72000
    } else if (semestres == 9) {
        tiempo = 72000
    } else if (semestres == 10) {
        tiempo = 85000
    } else if (semestres == 11) {
        tiempo = 85000;
    } else if (semestres == 12) {
        tiempo = 112000;
    } else if (semestres == 13) {
        tiempo = 112000;
    }
    
    for (i = 0; i < semestres; i++) {
        if (SemInicial == "ENE-JUN") {
            document.getElementById("Sem" + (i + 1)).innerHTML = "PERIODO" + " " + (i + 1) + "<br/>" + "ENE-JUN" + " " + Anio;
            SemInicial = "AGO-DIC";
            

            llenarEficiencia(CarreraGuardar, AnioGuardar, peri, Anio, 2, (i+1));
            llenarBT(CarreraGuardar, AnioGuardar, peri, Anio, 2, (i + 1));
            llenarBD(CarreraGuardar, AnioGuardar, peri, 2, Anio, (i + 1));
            llenarAprobacion(CarreraGuardar, AnioGuardar, peri, Anio, 2, 3, (i+1));
            llenarReprobacion(CarreraGuardar, AnioGuardar, peri, Anio, 2, 3, (i + 1));
            llenarTMI(CarreraGuardar, AnioGuardar, peri, Anio, 2, 3, (i + 1));
            llenarCalifAprobacion(CarreraGuardar, AnioGuardar, peri, Anio, 2, 3, (i + 1));
            llenarTMR(CarreraGuardar, AnioGuardar, peri, Anio, 2, 3, (i + 1));
   
                              
        } else if (SemInicial == "AGO-DIC") {
            document.getElementById("Sem" + (i + 1)).innerHTML = "PERIODO" + " " + (i + 1) + "<br/>" + "AGO-DIC" + " " + Anio;
            SemInicial = "ENE-JUN";
           

            llenarEficiencia(CarreraGuardar, AnioGuardar, peri, Anio, 1, (i+1));
            llenarBT(CarreraGuardar, AnioGuardar, peri, Anio, 1, (i + 1));
            llenarBD(CarreraGuardar, AnioGuardar, peri, 1, Anio, (i + 1));
            llenarAprobacion(CarreraGuardar, AnioGuardar, peri, Anio, 1, 4, (i+1));
            llenarReprobacion(CarreraGuardar, AnioGuardar, peri, Anio, 1, 4, (i + 1));
            llenarTMI(CarreraGuardar, AnioGuardar, peri, Anio, 1, 4, (i + 1));
            llenarCalifAprobacion(CarreraGuardar, AnioGuardar, peri, Anio, 1, 4, (i + 1));
            llenarTMR(CarreraGuardar, AnioGuardar, peri, Anio, 1, 4, (i + 1));
            Anio++;
        } 
    }

    if (semestres != 0) {
        llenarTAE(CarreraGuardar, AnioGuardar, peri);
        $("#btnExportar").prop('disabled', false);
    }
    
}

/*Funcion eficiencia terminal*/
function llenarEficiencia(carrera, ingreso , perin, anio, peri, semestre) {
    WEB.webservices.wsTrayectoriaGeneracional.getEficienciaTerminal(carrera, ingreso, perin, anio, peri, function (result) {
        TotalEficiencia = JSON.parse(result);

        document.getElementById("Esem" + semestre).innerHTML = TotalEficiencia;
        
    },
        function (error) {
            alert("algo salio mal :c");
        }
    );
}

/*Funcion baja temporal*/
function llenarBT(carrera, ingreso, periodo, anio, semestre, index) {
    WEB.webservices.wsTrayectoriaGeneracional.getBTxSemestre(carrera, ingreso, periodo, anio, semestre, function (result) {
        TotalBT = JSON.parse(result);

        document.getElementById("Btemp" + index).innerHTML = TotalBT;
       
    },
        function (error) {
            alert("algo salio mal :c");
        }
    );

}

/*Funcion materias aprobadas*/
function llenarCalifAprobacion(carrera, ingreso, perin, anio, periodo, periodo2, semestre) {
    WEB.webservices.wsTrayectoriaGeneracional.getMateriasAprobacionSuma(carrera, ingreso, perin, anio, periodo, periodo2, function (result) {
        TotalCalifAprobacion = JSON.parse(result);

        document.getElementById("CFA" + semestre).innerHTML = TotalCalifAprobacion;

    },
        function (error) {
            alert("algo salio mal :c");
        }
    );
}

/*Funcion bajas definitivas*/
function llenarBD(carrera, ingreso,perin,periodo,anio, index) {
    WEB.webservices.wsTrayectoriaGeneracional.getBD(carrera, ingreso, perin, periodo, anio, function (result) {
        TotalBD = JSON.parse(result);

        document.getElementById("Bdef" + index).innerHTML = TotalBD;

    },
        function (error) {
            alert("algo salio mal :c");
        }
    );
}

/*Funcion aprobacion*/
function llenarAprobacion(carrera, ingreso, perin, anio, periodo, periodo2, semestre) {
    WEB.webservices.wsTrayectoriaGeneracional.getAprobacion(carrera, ingreso, perin, anio, periodo, periodo2, function (result) {
        TotalApro = JSON.parse(result);

        document.getElementById("Apro" + semestre).innerHTML = TotalApro;

    },
        function (error) {
            alert("algo salio mal :c");
        }
    );
}

/*Funcion reprobacion*/
function llenarReprobacion(carrera, ingreso, perin, anio, periodo, periodo2, semestre) {
    WEB.webservices.wsTrayectoriaGeneracional.getReprobacion(carrera, ingreso, perin, anio, periodo, periodo2, function (result) {
        TotalReprobacion = JSON.parse(result);

        document.getElementById("Repro" + semestre).innerHTML = TotalReprobacion;

    },
        function (error) {
            alert("algo salio mal :c");
        }
    );
}

/*Funcion MATERIAS INSCRITAS*/
function llenarTMI(carrera, ingreso, perin, anio, periodo, periodo2, semestre) {
    WEB.webservices.wsTrayectoriaGeneracional.getTMI(carrera, ingreso, perin, anio, periodo, periodo2, function (result) {
        TotalTMI = JSON.parse(result);

        document.getElementById("TMI" + semestre).innerHTML = TotalTMI;

    },
        function (error) {
            alert("algo salio mal :c");
        }
    );
}

/*Funcion MATERIAS REPROBADAS*/
function llenarTMR(carrera, ingreso, perin, anio, periodo, periodo2, semestre) {
    WEB.webservices.wsTrayectoriaGeneracional.getTMR(carrera, ingreso, perin, anio, periodo, periodo2, function (result) {
        TotalTMR = JSON.parse(result);

        document.getElementById("CFR" + semestre).innerHTML = TotalTMR;

    },
        function (error) {
            alert("algo salio mal :c");
        }
    );
}

/*Funcion alumnos egresados*/
function llenarTAE(carrera, ingreso, perin) {
    WEB.webservices.wsTrayectoriaGeneracional.getTAE(carrera, ingreso, perin, function (result) {
        TotalAE = JSON.parse(result);

        document.getElementById("TotalEG").value = TotalAE;
    },
        function (error) {
            alert("algo salio mal :c");
        }
    );
}

/*Funcion para sacar porcentajes*/
function porcentajes() {
    var total;
    for (i = 1; i <= 13; i++) {
        if (document.getElementById("Esem" + i).textContent == "") {
            total = 0;
        } else {
            total = parseInt(document.getElementById("Esem" + i).textContent);
        }
        
        var tmi = parseInt(document.getElementById("TMI" + i).textContent);
        //Bajas temporales
        var Btemporal = parseInt(document.getElementById("Btemp" + i).textContent);
        //Bajas definitivas
        var Bdefini = parseInt(document.getElementById("Bdef" + i).textContent);
        //Aprobación
        var Aprob = parseInt(document.getElementById("Apro" + i).textContent);
        //Reprobación
        var Reprob = parseInt(document.getElementById("Repro" + i).textContent);
        //materias reprobadas
        var tmr = parseInt(document.getElementById("CFR" + i).textContent);
        var tma = parseInt(document.getElementById("CFA" + i).textContent);
        if (total == null || total == 0 || total == "" || total == NaN) {
            document.getElementById("Btemp" + i + "Prom").innerHTML = "";
            document.getElementById("Bdef" + i + "Prom").innerHTML = "";
            document.getElementById("Apro" + i + "Prom").innerHTML = "";
            document.getElementById("Repro" + i + "Prom").innerHTML = "";
            document.getElementById("CFA" + i + "Prom").innerHTML = "";
            document.getElementById("CFR" + i + "Prom").innerHTML = "";

        } else {
            //Bajas temporales
            var r = ((Btemporal * 100) / total).toFixed(2);
            document.getElementById("Btemp" + i + "Prom").innerHTML = r + "%";
            //Bajas definitivas
            var r = ((Bdefini * 100) / total).toFixed(2);
            document.getElementById("Bdef" + i + "Prom").innerHTML = r + "%";
            //Aprobación
            var r = ((Aprob * 100) / total).toFixed(2);
            document.getElementById("Apro" + i + "Prom").innerHTML = r + "%";
            //Reprobación
            var r = ((Reprob * 100) / total).toFixed(2);
            document.getElementById("Repro" + i + "Prom").innerHTML = r + "%";
            //Materias reprobadas
            var r = ((tmr * 100) / tmi).toFixed(2);
            document.getElementById("CFR" + i + "Prom").innerHTML = r + "%";
            //Materias aprobadas
            var r = ((tma * 100) / tmi).toFixed(2);
            document.getElementById("CFA" + i + "Prom").innerHTML = r + "%";
        }              	             
    }
    var ingresos,egre;
    if (document.getElementById("Esem1").textContent != "") {
        ingresos = parseInt(document.getElementById("Esem1").textContent);
        egre = document.getElementById("TotalEG").value;
        var r = ((egre * 100) / ingresos).toFixed(2);
        document.getElementById("TotalEGP").value = r + "%";
    }
}

/*Funcion para llenar tabla estudiantes*/
function LLenarEstudiantes() {

    var periodo;
    if (SemestreGuardar == "ENE-JUN") {
        periodo = 2;
   
    } else if (SemestreGuardar == "AGO-DIC") {
        periodo = 1;
    }


    //Sacar la lista de alumnos
    WEB.webservices.wsTrayectoriaGeneracional.getTablaAlumnos(AnioGuardar, periodo, CarreraGuardar, function (result) {
        if (result) {
            cargarEstudiantes(JSON.parse(result));
        } else {
            alert(nada);
        }
      
    },
       function (error) {
           alert("algo salio mal :c");
       }
   );
}

/*Funcion cargar estudiantes en la tabla*/
function cargarEstudiantes(datos) {
    if (datos) { //Si hay datos entonces... .
        tablaLista = $('#tableStudents').dataTable({
            "lengthMenu": [[10, 25, -1], [10, 25, "Mostrar Todo"]],
            "destroy": true,
            data: datos,
            columnDefs: [
                { width: "2%", targets: [0] },
                { width: "2%", targets: [1] },
                { width: "3%", targets: [2] },
                { width: "4%", targets: [3] },
                { width: "2%", targets: [4] },],
            columns: [
                { title: "Matricula", data: "pMatricula", render: $.fn.dataTable.render.text() },
                { title: "Nombre", data: "pNombre", render: $.fn.dataTable.render.text() },
                { title: "Apellidos", data: "pApellidos", render: $.fn.dataTable.render.text() },
                {
                    title: "Estatus", data: "pEstatus_alu", render: $.fn.dataTable.render.text()                                        
                },
                { title: "Opciones",  data: null, render: function (data) {
                    
             return '<button type="button" class="btn btn-primary btn-lg" onclick="window.open(\'../trayindividual/trayectoriaindividual.aspx?matricula='
             + data.pMatricula + '\')"> <img src="../../imgs/trayIndi_Icon.ico"/>Trayectoria Individual</button>'
                },
                }
            ],
            "language": {
                "url": "../../../Content/jquery.dataTables_i18n.spanish.json"
            },
            "createdRow": function (row, data) {
                if (data.pEstatus_alu == "EGRESADO(A)") {
                    $(row).css("background-color", "#89bf77");
                }
                if (data.pEstatus_alu == "BAJA DEFINITIVA") {
                    $(row).css("background-color", "lightcoral");
                }
                if (data.pEstatus_alu == "BAJA TEMPORAL") {
                    $(row).css("background-color", "lightyellow");
                }
        }
        }
        );
    }
}

//funcion para limpiar todos los campos de la tabla de seguimiento
function limpiacajas() {
    $("#Aspirante1").val(""); $("#Aspirante2").val(""); $("#Aspirante3").val(""); $("#Aspirante4").val("");
    $("#Aspirante5").val(""); $("#Aspirante6").val(""); $("#Aspirante7").val("");

    document.getElementById("Sem1").innerHTML = "";
    document.getElementById("Sem2").innerHTML = "";
    document.getElementById("Sem3").innerHTML = "";
    document.getElementById("Sem4").innerHTML = "";
    document.getElementById("Sem5").innerHTML = "";
    document.getElementById("Sem6").innerHTML = "";
    document.getElementById("Sem7").innerHTML = "";
    document.getElementById("Sem8").innerHTML = "";
    document.getElementById("Sem9").innerHTML = "";
    document.getElementById("Sem10").innerHTML = "";
    document.getElementById("Sem11").innerHTML = "";
    document.getElementById("Sem12").innerHTML = "";
    document.getElementById("Sem13").innerHTML = "";

    document.getElementById("Esem1").innerHTML = "";
    document.getElementById("Esem2").innerHTML = "";
    document.getElementById("Esem3").innerHTML = "";
    document.getElementById("Esem4").innerHTML = "";
    document.getElementById("Esem5").innerHTML = "";
    document.getElementById("Esem6").innerHTML = "";
    document.getElementById("Esem7").innerHTML = "";
    document.getElementById("Esem8").innerHTML = "";
    document.getElementById("Esem9").innerHTML = "";
    document.getElementById("Esem10").innerHTML = "";
    document.getElementById("Esem11").innerHTML = "";
    document.getElementById("Esem12").innerHTML = "";
    document.getElementById("Esem13").innerHTML = "";

    document.getElementById("Btemp1").innerHTML = "";
    document.getElementById("Btemp2").innerHTML = "";
    document.getElementById("Btemp3").innerHTML = "";
    document.getElementById("Btemp4").innerHTML = "";
    document.getElementById("Btemp5").innerHTML = "";
    document.getElementById("Btemp6").innerHTML = "";
    document.getElementById("Btemp7").innerHTML = "";
    document.getElementById("Btemp8").innerHTML = "";
    document.getElementById("Btemp9").innerHTML = "";
    document.getElementById("Btemp10").innerHTML = "";
    document.getElementById("Btemp11").innerHTML = "";
    document.getElementById("Btemp12").innerHTML = "";
    document.getElementById("Btemp13").innerHTML = "";

    document.getElementById("Btemp1Prom").innerHTML = "";
    document.getElementById("Btemp2Prom").innerHTML = "";
    document.getElementById("Btemp3Prom").innerHTML = "";
    document.getElementById("Btemp4Prom").innerHTML = "";
    document.getElementById("Btemp5Prom").innerHTML = "";
    document.getElementById("Btemp6Prom").innerHTML = "";
    document.getElementById("Btemp7Prom").innerHTML = "";
    document.getElementById("Btemp8Prom").innerHTML = "";
    document.getElementById("Btemp9Prom").innerHTML = "";
    document.getElementById("Btemp10Prom").innerHTML = "";
    document.getElementById("Btemp11Prom").innerHTML = "";
    document.getElementById("Btemp12Prom").innerHTML = "";
    document.getElementById("Btemp13Prom").innerHTML = "";

    document.getElementById("Bdef1").innerHTML = "";
    document.getElementById("Bdef2").innerHTML = "";
    document.getElementById("Bdef3").innerHTML = "";
    document.getElementById("Bdef4").innerHTML = "";
    document.getElementById("Bdef5").innerHTML = "";
    document.getElementById("Bdef6").innerHTML = "";
    document.getElementById("Bdef7").innerHTML = "";
    document.getElementById("Bdef8").innerHTML = "";
    document.getElementById("Bdef9").innerHTML = "";
    document.getElementById("Bdef10").innerHTML = "";
    document.getElementById("Bdef11").innerHTML = "";
    document.getElementById("Bdef12").innerHTML = "";
    document.getElementById("Bdef13").innerHTML = "";

    document.getElementById("Bdef1Prom").innerHTML = "";
    document.getElementById("Bdef2Prom").innerHTML = "";
    document.getElementById("Bdef3Prom").innerHTML = "";
    document.getElementById("Bdef4Prom").innerHTML = "";
    document.getElementById("Bdef5Prom").innerHTML = "";
    document.getElementById("Bdef6Prom").innerHTML = "";
    document.getElementById("Bdef7Prom").innerHTML = "";
    document.getElementById("Bdef8Prom").innerHTML = "";
    document.getElementById("Bdef9Prom").innerHTML = "";
    document.getElementById("Bdef10Prom").innerHTML = "";
    document.getElementById("Bdef11Prom").innerHTML = "";
    document.getElementById("Bdef12Prom").innerHTML = "";
    document.getElementById("Bdef13Prom").innerHTML = "";

    document.getElementById("Apro1").innerHTML = "";
    document.getElementById("Apro2").innerHTML = "";
    document.getElementById("Apro3").innerHTML = "";
    document.getElementById("Apro4").innerHTML = "";
    document.getElementById("Apro5").innerHTML = "";
    document.getElementById("Apro6").innerHTML = "";
    document.getElementById("Apro7").innerHTML = "";
    document.getElementById("Apro8").innerHTML = "";
    document.getElementById("Apro9").innerHTML = "";
    document.getElementById("Apro10").innerHTML = "";
    document.getElementById("Apro11").innerHTML = "";
    document.getElementById("Apro12").innerHTML = "";
    document.getElementById("Apro13").innerHTML = "";

    document.getElementById("Apro1Prom").innerHTML = "";
    document.getElementById("Apro2Prom").innerHTML = "";
    document.getElementById("Apro3Prom").innerHTML = "";
    document.getElementById("Apro4Prom").innerHTML = "";
    document.getElementById("Apro5Prom").innerHTML = "";
    document.getElementById("Apro6Prom").innerHTML = "";
    document.getElementById("Apro7Prom").innerHTML = "";
    document.getElementById("Apro8Prom").innerHTML = "";
    document.getElementById("Apro9Prom").innerHTML = "";
    document.getElementById("Apro10Prom").innerHTML = "";
    document.getElementById("Apro11Prom").innerHTML = "";
    document.getElementById("Apro12Prom").innerHTML = "";
    document.getElementById("Apro13Prom").innerHTML = "";

    document.getElementById("Repro1").innerHTML = "";
    document.getElementById("Repro2").innerHTML = "";
    document.getElementById("Repro3").innerHTML = "";
    document.getElementById("Repro4").innerHTML = "";
    document.getElementById("Repro5").innerHTML = "";
    document.getElementById("Repro6").innerHTML = "";
    document.getElementById("Repro7").innerHTML = "";
    document.getElementById("Repro8").innerHTML = "";
    document.getElementById("Repro9").innerHTML = "";
    document.getElementById("Repro10").innerHTML = "";
    document.getElementById("Repro11").innerHTML = "";
    document.getElementById("Repro12").innerHTML = "";
    document.getElementById("Repro13").innerHTML = "";

    document.getElementById("Repro1Prom").innerHTML = "";
    document.getElementById("Repro2Prom").innerHTML = "";
    document.getElementById("Repro3Prom").innerHTML = "";
    document.getElementById("Repro4Prom").innerHTML = "";
    document.getElementById("Repro5Prom").innerHTML = "";
    document.getElementById("Repro6Prom").innerHTML = "";
    document.getElementById("Repro7Prom").innerHTML = "";
    document.getElementById("Repro8Prom").innerHTML = "";
    document.getElementById("Repro9Prom").innerHTML = "";
    document.getElementById("Repro10Prom").innerHTML = "";
    document.getElementById("Repro11Prom").innerHTML = "";
    document.getElementById("Repro12Prom").innerHTML = "";
    document.getElementById("Repro13Prom").innerHTML = "";

    document.getElementById("TMI1").innerHTML = "";
    document.getElementById("TMI2").innerHTML = "";
    document.getElementById("TMI3").innerHTML = "";
    document.getElementById("TMI4").innerHTML = "";
    document.getElementById("TMI5").innerHTML = "";
    document.getElementById("TMI6").innerHTML = "";
    document.getElementById("TMI7").innerHTML = "";
    document.getElementById("TMI8").innerHTML = "";
    document.getElementById("TMI9").innerHTML = "";
    document.getElementById("TMI10").innerHTML = "";
    document.getElementById("TMI11").innerHTML = "";
    document.getElementById("TMI12").innerHTML = "";
    document.getElementById("TMI13").innerHTML = "";

    document.getElementById("CFA1").innerHTML = "";
    document.getElementById("CFA2").innerHTML = "";
    document.getElementById("CFA3").innerHTML = "";
    document.getElementById("CFA4").innerHTML = "";
    document.getElementById("CFA5").innerHTML = "";
    document.getElementById("CFA6").innerHTML = "";
    document.getElementById("CFA7").innerHTML = "";
    document.getElementById("CFA8").innerHTML = "";
    document.getElementById("CFA9").innerHTML = "";
    document.getElementById("CFA10").innerHTML = "";
    document.getElementById("CFA11").innerHTML = "";
    document.getElementById("CFA12").innerHTML = "";
    document.getElementById("CFA13").innerHTML = "";

    document.getElementById("CFA1Prom").innerHTML = "";
    document.getElementById("CFA2Prom").innerHTML = "";
    document.getElementById("CFA3Prom").innerHTML = "";
    document.getElementById("CFA4Prom").innerHTML = "";
    document.getElementById("CFA5Prom").innerHTML = "";
    document.getElementById("CFA6Prom").innerHTML = "";
    document.getElementById("CFA7Prom").innerHTML = "";
    document.getElementById("CFA8Prom").innerHTML = "";
    document.getElementById("CFA9Prom").innerHTML = "";
    document.getElementById("CFA10Prom").innerHTML = "";
    document.getElementById("CFA11Prom").innerHTML = "";
    document.getElementById("CFA12Prom").innerHTML = "";
    document.getElementById("CFA13Prom").innerHTML = "";

    document.getElementById("CFR1").innerHTML = "";
    document.getElementById("CFR2").innerHTML = "";
    document.getElementById("CFR3").innerHTML = "";
    document.getElementById("CFR4").innerHTML = "";
    document.getElementById("CFR5").innerHTML = "";
    document.getElementById("CFR6").innerHTML = "";
    document.getElementById("CFR7").innerHTML = "";
    document.getElementById("CFR8").innerHTML = "";
    document.getElementById("CFR9").innerHTML = "";
    document.getElementById("CFR10").innerHTML = "";
    document.getElementById("CFR11").innerHTML = "";
    document.getElementById("CFR12").innerHTML = "";
    document.getElementById("CFR13").innerHTML = "";

    document.getElementById("CFR1Prom").innerHTML = "";
    document.getElementById("CFR2Prom").innerHTML = "";
    document.getElementById("CFR3Prom").innerHTML = "";
    document.getElementById("CFR4Prom").innerHTML = "";
    document.getElementById("CFR5Prom").innerHTML = "";
    document.getElementById("CFR6Prom").innerHTML = "";
    document.getElementById("CFR7Prom").innerHTML = "";
    document.getElementById("CFR8Prom").innerHTML = "";
    document.getElementById("CFR9Prom").innerHTML = "";
    document.getElementById("CFR10Prom").innerHTML = "";
    document.getElementById("CFR11Prom").innerHTML = "";
    document.getElementById("CFR12Prom").innerHTML = "";
    document.getElementById("CFR13Prom").innerHTML = "";

    $("#TotalEG").val(""); $("#TotalEGP").val("");
    myChart3.destroy();
}

///funciones para habilitar y desabilitar la escritura en caso de existir o no información en la tabla de aspirantes
function habilitar() {
    $("#Aspirante1").prop('disabled', false);
    $("#Aspirante2").prop('disabled', false);
    $("#Aspirante3").prop('disabled', false);
    $("#Aspirante4").prop('disabled', false);
    $("#Aspirante5").prop('disabled', false);
    $("#Aspirante6").prop('disabled', false);
    $("#Aspirante7").prop('disabled', false);
    $("#btnGuardar").prop('disabled', false);
    e = 1;
}

function deshabilitar() {
    $("#Aspirante1").prop('disabled', true);
    $("#Aspirante2").prop('disabled', true);
    $("#Aspirante3").prop('disabled', true);
    $("#Aspirante4").prop('disabled', true);
    $("#Aspirante5").prop('disabled', true);
    $("#Aspirante6").prop('disabled', true);
    $("#Aspirante7").prop('disabled', true);
    $("#btnGuardar").prop('disabled', true);
    e = 0;
}

/*Funcion para llenar tabla materias*/
function LLenarMaterias() {

    const fecha = new Date();
    const mes = fecha.getMonth();
    var year = fecha.getFullYear()-2;
    var per, per2;
    if (mes == 0 || mes == 1 || mes ==2 || mes == 3 || mes == 4 || mes == 5 || mes == 6) {
        per = 1;
        per2 = 4;
        year = year-1;
    } else{
        per = 2;
        per2 = 3;
    }
    var periodo;
    if (SemestreGuardar == "ENE-JUN") {
        periodo = 2;

    } else if (SemestreGuardar == "AGO-DIC") {
        periodo = 1;
    }

    //Sacar la lista de materias
    WEB.webservices.wsTrayectoriaGeneracional.getTablaMaterias(CarreraGuardar, AnioGuardar, periodo, year, per, per2, function (result) {
        if (result) {
            cargarMaterias(JSON.parse(result));
        } else {
            alert(nada);
        }

    },
        function (error) {
            alert("algo salio mal :c");
        }
    );
}

let myChart3 = new Chart(ctx3, {
    type: 'bar',
    data: {
        labels: [],
        datasets: [{

            label: 'Cantidad de alumnos por materia reprobada',
            data: [],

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
                    text: 'Cantidad'
                }
            }
        }
    }
});

/*Funcion cargar estudiantes en la tabla*/
function cargarMaterias(datos) {
    if (datos) { //Si hay datos entonces..
        var materia = [], cantidad = [];
        for (var i in datos) {
            var x = datos[i];
            materia.push(x["pNombre"]);
            cantidad.push(x["pCantidad"]);
        }
        
        tablaLista = $('#tblMaterias').dataTable({
            "lengthMenu": [[10, -1], [10, "Mostrar Todo"]],
            "destroy": true,
            data: datos,
            "order": [[2, "desc"]], // Ordena por la tercera columna (Cantidad) de manera descendente
            columnDefs: [
                { width: "3%", targets: [0] },
                { width: "6%", targets: [1] },
                { width: "3%", targets: [2] }
            ],
            columns: [
                { title: "Clave", data: "pClave", render: $.fn.dataTable.render.text() },
                { title: "Nombre", data: "pNombre", render: $.fn.dataTable.render.text() },
                { title: "Cantidad", data: "pCantidad", render: $.fn.dataTable.render.text() }
            ],
            "language": {
                "url": "../../../Content/jquery.dataTables_i18n.spanish.json"
            },
            "createdRow": function (row, data) {
                if (data.pCantidad >= 10) {
                    $(row).css("background-color", "lightcoral");
                }
            }
        });


        myChart3 = new Chart(ctx3, {
            type: 'bar',
            data: {
                labels: materia,
                datasets: [{

                    label: 'Cantidad de alumnos por materia reprobada',
                    data: cantidad,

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
                            text: 'Cantidad'
                        }
                    }
                }
            }
        });


    }
}

/*Funcion para llenar tabla de aspirantes*/
function LLenarAspirantes() {
    var periodo;
    if (SemestreGuardar == "ENE-JUN") {
        periodo = 2;

    } else if (SemestreGuardar == "AGO-DIC") {
        periodo = 1;
    }

    //Sacar aspirantes
    WEB.webservices.wsTrayectoriaGeneracional.getAspirantes(CarreraGuardar, AnioGuardar, periodo, function (result) {
        if (result) {
            cargarAspirantes(JSON.parse(result));
        } else {
            alert(nada);
        }

    },
        function (error) {
            alert("algo salio mal :c");
        }
    );
}

/*Funcion cargar tabla aspirantes*/
function cargarAspirantes(datos) {
    if (datos) { //Si hay datos entonces...
        $("#Aspirante1").val(datos["aFichas"]);
        $("#Aspirante2").val(datos["aPrope"]);
        $("#Aspirante3").val(datos["aAceptados"]);
        $("#Aspirante4").val(datos["aInscriFichas"]);
        $("#Aspirante5").val(datos["aInscriPrope"]);
        $("#Aspirante6").val(datos["aTotal"]);
        $("#Aspirante7").val(datos["aAbsorcion"]);
        $("#btnEditar").prop('disabled', false);
        $("#btnGuardar").prop('disabled', true);
        e = 0;
    }
    else {
        habilitar();
        $("#btnEditar").prop('disabled', true);
    }
}

/*Funcion insertar aspirantes*/
function insertar(carrera, ingreso, perin, fichas, prope, acep, insFicha, insPrope, total, abs) {
    WEB.webservices.wsTrayectoriaGeneracional.setAspirantes(carrera, ingreso, perin, fichas, prope, acep, insFicha, insPrope, total, abs, function (result) {
        TotalTMR = result;
        if (result == true) {
            deshabilitar();
            $("#btnEditar").prop('disabled', false);
            $("#btnGuardar").prop('disabled', true);
            alert("Información gurdada exitosamente");
        } else {
            alert("Error al guardar los datos, Intentelo de nuevo");
        }
    },
        function (error) {
            alert("algo salio mal :c");
        }
    );
}


// funciones para registrar los cambios en los imputs de aspirantes
function acep() {
    if ($("#Aspirante1").val() == "") {
        a = 0;
    } else {
        a = parseInt($("#Aspirante1").val());
    }

    if ($("#Aspirante2").val() == "") {
        b = 0;
    } else {
        b = parseInt($("#Aspirante2").val());
    }
    $("#Aspirante3").val(a + b);

    if ($("#Aspirante3").val() != "" && $("#Aspirante6").val() != "") {
        c = parseInt($("#Aspirante3").val());
        d = parseInt($("#Aspirante6").val());
        $("#Aspirante7").val(((d * 100) / c).toFixed(2) + "%");
    }
}

function total() {
    if ($("#Aspirante4").val() == "") {
        a = 0;
    } else {
        a = parseInt($("#Aspirante4").val());
    }

    if ($("#Aspirante5").val() == "") {
        b = 0;
    } else {
        b = parseInt($("#Aspirante5").val());
    }
    $("#Aspirante6").val(a + b);

    if ($("#Aspirante3").val() != "" && $("#Aspirante6").val() != "") {
        c = parseInt($("#Aspirante3").val());
        d = parseInt($("#Aspirante6").val());
        $("#Aspirante7").val(((d * 100) / c).toFixed(2) + "%");
    }
}

//Guarda informacion sobre aspirantes entre fichas y propedeutico
function Guardar() {
    var periodo, abso;
    if (SemestreGuardar == "ENE-JUN") {
        periodo = 2;

    } else if (SemestreGuardar == "AGO-DIC") {
        periodo = 1;
    }

    if ($("#Aspirante1").val() == "" || $("#Aspirante2").val() == "" || $("#Aspirante4").val() == "" || $("#Aspirante5").val() == "") {
        alert("Información incompleta");
    } else if (parseInt($("#Aspirante4").val()) > parseInt($("#Aspirante1").val())) {
        alert("Inscritos por fichas NO puede ser mayor que Fichas");
    } else if (parseInt($("#Aspirante5").val()) > parseInt($("#Aspirante2").val())) {
        alert("Inscritos por prope NO puede ser mayor que Propedeutico");
    } else {
        abso = ((parseInt($("#Aspirante6").val()) * 100) / parseInt($("#Aspirante3").val())).toFixed(2);
        insertar(CarreraGuardar, AnioGuardar, periodo, parseInt($("#Aspirante1").val()), parseInt($("#Aspirante2").val()), parseInt($("#Aspirante3").val()),
            parseInt($("#Aspirante4").val()), parseInt($("#Aspirante5").val()), parseInt($("#Aspirante6").val()), abso);
    }
}

//Editar tabla aspirantes
function Editar() {
    if ( e == 0) {
        habilitar();
        document.getElementById('btnEditar').innerHTML = "Actualizar";
    } else {
        var periodo, abso;
        if (SemestreGuardar == "ENE-JUN") {
            periodo = 2;

        } else if (SemestreGuardar == "AGO-DIC") {
            periodo = 1;
        }

        if ($("#Aspirante1").val() == "" || $("#Aspirante2").val() == "" || $("#Aspirante4").val() == "" || $("#Aspirante5").val() == "") {
            alert("Información incompleta");
        } else if (parseInt($("#Aspirante4").val()) > parseInt($("#Aspirante1").val())) {
            alert("Inscritos por fichas NO puede ser mayor que Fichas");
        } else if (parseInt($("#Aspirante5").val()) > parseInt($("#Aspirante2").val())) {
            alert("Inscritos por prope NO puede ser mayor que Propedeutico");
        } else {
            abso = ((parseInt($("#Aspirante6").val()) * 100) / parseInt($("#Aspirante3").val())).toFixed(2);
            editar(CarreraGuardar, AnioGuardar, periodo, parseInt($("#Aspirante1").val()), parseInt($("#Aspirante2").val()), parseInt($("#Aspirante3").val()),
                parseInt($("#Aspirante4").val()), parseInt($("#Aspirante5").val()), parseInt($("#Aspirante6").val()), abso);
        }

    }
}

/*Funcion editar aspirantes*/
function editar(carrera, ingreso, perin, fichas, prope, acep, insFicha, insPrope, total, abs) {
    WEB.webservices.wsTrayectoriaGeneracional.setAspirantesEdit(carrera, ingreso, perin, fichas, prope, acep, insFicha, insPrope, total, abs, function (result) {
        TotalTMR = result;
        if (result == true) {
            deshabilitar();
            document.getElementById('btnEditar').innerHTML = "Editar";
            alert("Información actualizada exitosamente");
        } else {
            alert("Error al actualizar los datos, Intentelo de nuevo");
        }
    },
        function (error) {
            alert("algo salio mal :c");
        }
    );
}

var tableToExcel = (function () {
    var uri = 'data:application/vnd.ms-excel;base64,'
        , template = '<html xmlns:o="urn:schemas-microsoft-com:office:office" xmlns:x="urn:schemas-microsoft-com:office:excel" xmlns="http://www.w3.org/TR/REC-html40"><head><!--[if gte mso 9]><xml><x:ExcelWorkbook><x:ExcelWorksheets><x:ExcelWorksheet><x:Name>{worksheet}</x:Name><x:WorksheetOptions><x:DisplayGridlines/></x:WorksheetOptions></x:ExcelWorksheet></x:ExcelWorksheets></x:ExcelWorkbook></xml><![endif]--><meta http-equiv="content-type" content="text/plain; charset=UTF-8"/></head><body><table>{table}</table></body></html>'
        , base64 = function (s) { return window.btoa(unescape(encodeURIComponent(s))) }
        , format = function (s, c) { return s.replace(/{(\w+)}/g, function (m, p) { return c[p]; }) }
    return function (table, name) {
        if (!table.nodeType) table = document.getElementById(table)
        var ctx = { worksheet: name || 'Worksheet', table: table.innerHTML }
        var link = document.createElement("a");
        var nombre = CarreraGuardar + " " + SemestreGuardar + " " + AnioGuardar;
        link.download = nombre;
        link.href = uri + base64(format(template, ctx))
        link.click();
        $("#btnExportar").prop('disabled', true);
    }
})()