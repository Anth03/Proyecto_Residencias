var anios;
var semestre;
var carreras;
var AnioGuardar;
var SemestreGuardar;
var CarreraGuardar;
var InicialCarrera;
var btn = document.getElementById('btnConsultar');
var a = 0, b = 0, c = 0, d = 0, e = 0;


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
            }, 40000));

        Promise.resolve()
            .then(setTimeout(function () {
                ocualtarModal();
            }, 40000));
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
    engraVerde.style.animationDuration = "40s";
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

    if(semestres > 13){
        semestres = 13;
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

    llenarTAE(CarreraGuardar, AnioGuardar, peri);
}

/*Funcion eficiencia terminal*/
function llenarEficiencia(carrera, ingreso , perin, anio, peri, semestre) {
    WEB.webservices.wsTrayectoriaGeneracional.getEficienciaTerminal(carrera, ingreso, perin, anio, peri, function (result) {
        TotalEficiencia = JSON.parse(result);

        document.getElementById("Esem" + semestre).value = TotalEficiencia;
        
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

        document.getElementById("Btemp" + index).value = TotalBT;
       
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

        document.getElementById("CFA" + semestre).value = TotalCalifAprobacion;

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

        document.getElementById("Bdef" + index).value = TotalBD;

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

        document.getElementById("Apro" + semestre).value = TotalApro;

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

        document.getElementById("Repro" + semestre).value = TotalReprobacion;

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

        document.getElementById("TMI" + semestre).value = TotalTMI;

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

        document.getElementById("CFR" + semestre).value = TotalTMR;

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
    for (i = 1; i <= 13; i++) {
        var total = document.getElementById("Esem" + i).value;
        var tmi = document.getElementById("TMI" + i).value;
        //Bajas temporales
        var Btemporal = document.getElementById("Btemp" + i).value;
        //Bajas definitivas
        var Bdefini = document.getElementById("Bdef" + i).value;
        //Aprobación
        var Aprob = document.getElementById("Apro" + i).value;
        //Reprobación
        var Reprob = document.getElementById("Repro" + i).value;
        //materias reprobadas
        var tmr = document.getElementById("CFR" + i).value;
        var tma = document.getElementById("CFA" + i).value;
        if (total == null || total=='0' || total== '') {
            document.getElementById("Btemp" + i + "Prom").value = "";
            document.getElementById("Bdef" + i + "Prom").value = "";
            document.getElementById("Apro" + i + "Prom").value = "";
            document.getElementById("Repro" + i + "Prom").value = "";
            document.getElementById("CFA" + i + "Prom").value = "";
            document.getElementById("CFR" + i + "Prom").value = "";

        } else {
            //Bajas temporales
            var r = ((Btemporal * 100) / total).toFixed(2);
            document.getElementById("Btemp" + i + "Prom").value = r + "%";
            //Bajas definitivas
            var r = ((Bdefini * 100) / total).toFixed(2);
            document.getElementById("Bdef" + i + "Prom").value = r + "%";
            //Aprobación
            var r = ((Aprob * 100) / total).toFixed(2);
            document.getElementById("Apro" + i + "Prom").value = r + "%";
            //Reprobación
            var r = ((Reprob * 100) / total).toFixed(2);
            document.getElementById("Repro" + i + "Prom").value = r + "%";
            //Materias reprobadas
            var r = ((tmr * 100) / tmi).toFixed(2);
            document.getElementById("CFR" + i + "Prom").value = r + "%";
            //Materias aprobadas
            var r = ((tma * 100) / tmi).toFixed(2);
            document.getElementById("CFA" + i + "Prom").value = r + "%";
        }              	             
    }

    var ingresos = document.getElementById("Esem1").value;
    var egre = document.getElementById("TotalEG").value;
    var r = ((egre * 100) / ingresos).toFixed(2);
    document.getElementById("TotalEGP").value = r + "%";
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
    if (datos) { //Si hay datos entonces...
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

    $("#Esem1").val(""); $("#Esem2").val(""); $("#Esem3").val(""); $("#Esem4").val(""); $("#Esem5").val("");
    $("#Esem6").val(""); $("#Esem7").val(""); $("#Esem8").val(""); $("#Esem9").val(""); $("#Esem10").val("");
    $("#Esem11").val(""); $("#Esem12").val(""); $("#Esem13").val("");

    $("#Btemp1").val(""); $("#Btemp2").val(""); $("#Btemp3").val(""); $("#Btemp4").val(""); $("#Btemp5").val("");
    $("#Btemp6").val(""); $("#Btemp7").val(""); $("#Btemp8").val(""); $("#Btemp9").val(""); $("#Btemp10").val("");
    $("#Btemp11").val(""); $("#Btemp12").val(""); $("#Btemp13").val("");

    $("#Btemp1Prom").val(""); $("#Btemp2Prom").val(""); $("#Btemp3Prom").val(""); $("#Btemp4Prom").val(""); $("#Btemp5Prom").val("");
    $("#Btemp6Prom").val(""); $("#Btemp7Prom").val(""); $("#Btemp8Prom").val(""); $("#Btemp9Prom").val(""); $("#Btemp10Prom").val("");
    $("#Btemp11Prom").val(""); $("#Btemp12Prom").val(""); $("#Btemp13Prom").val("");

    $("#Bdef1").val(""); $("#Bdef2").val(""); $("#Bdef3").val(""); $("#Bdef4").val(""); $("#Bdef5").val("");
    $("#Bdef6").val(""); $("#Bdef7").val(""); $("#Bdef8").val(""); $("#Bdef9").val(""); $("#Bdef10").val("");
    $("#Bdef11").val(""); $("#Bdef12").val(""); $("#Bdef13").val("");

    $("#Bdef1Prom").val(""); $("#Bdef2Prom").val(""); $("#Bdef3Prom").val(""); $("#Bdef4Prom").val(""); $("#Bdef5Prom").val("");
    $("#Bdef6Prom").val(""); $("#Bdef7Prom").val(""); $("#Bdef8Prom").val(""); $("#Bdef9Prom").val(""); $("#Bdef10Prom").val("");
    $("#Bdef11Prom").val(""); $("#Bdef12Prom").val(""); $("#Bdef13Prom").val("");

    $("#Apro1").val(""); $("#Apro2").val(""); $("#Apro3").val(""); $("#Apro4").val(""); $("#Apro5").val("");
    $("#Apro6").val(""); $("#Apro7").val(""); $("#Apro8").val(""); $("#Apro9").val(""); $("#Apro10").val("");
    $("#Apro11").val(""); $("#Apro12").val(""); $("#Apro13").val("");

    $("#Apro1Prom").val(""); $("#Apro2Prom").val(""); $("#Apro3Prom").val(""); $("#Apro4Prom").val(""); $("#Apro5Prom").val("");
    $("#Apro6Prom").val(""); $("#Apro7Prom").val(""); $("#Apro8Prom").val(""); $("#Apro9Prom").val(""); $("#Apro10Prom").val("");
    $("#Apro11Prom").val(""); $("#Apro12Prom").val(""); $("#Apro13Prom").val("");

    $("#Repro1").val(""); $("#Repro2").val(""); $("#Repro3").val(""); $("#Repro4").val(""); $("#Repro5").val("");
    $("#Repro6").val(""); $("#Repro7").val(""); $("#Repro8").val(""); $("#Repro9").val(""); $("#Repro10").val("");
    $("#Repro11").val(""); $("#Repro12").val(""); $("#Repro13").val("");

    $("#Repro1Prom").val(""); $("#Repro2Prom").val(""); $("#Repro3Prom").val(""); $("#Repro4Prom").val(""); $("#Repro5Prom").val("");
    $("#Repro6Prom").val(""); $("#Repro7Prom").val(""); $("#Repro8Prom").val(""); $("#Repro9Prom").val(""); $("#Repro10Prom").val("");
    $("#Repro11Prom").val(""); $("#Repro12Prom").val(""); $("#Repro13Prom").val("");

    $("#TMI1").val(""); $("#TMI2").val(""); $("#TMI3").val(""); $("#TMI4").val(""); $("#TMI5").val("");
    $("#TMI6").val(""); $("#TMI7").val(""); $("#TMI8").val(""); $("#TMI9").val(""); $("#TMI10").val("");
    $("#TMI11").val(""); $("#TMI12").val(""); $("#TMI13").val("");

    $("#CFA1").val(""); $("#CFA2").val(""); $("#CFA3").val(""); $("#CFA4").val(""); $("#CFA5").val("");
    $("#CFA6").val(""); $("#CFA7").val(""); $("#CFA8").val(""); $("#CFA9").val(""); $("#CFA10").val("");
    $("#CFA11").val(""); $("#CFA12").val(""); $("#CFA13").val("");

    $("#CFA1Prom").val(""); $("#CFA2Prom").val(""); $("#CFA3Prom").val(""); $("#CFA4Prom").val(""); $("#CFA5Prom").val("");
    $("#CFA6Prom").val(""); $("#CFA7Prom").val(""); $("#CFA8Prom").val(""); $("#CFA9Prom").val(""); $("#CFA10Prom").val("");
    $("#CFA11Prom").val(""); $("#CFA12Prom").val(""); $("#CFA13Prom").val("");

    $("#CFR1").val(""); $("#CFR2").val(""); $("#CFR3").val(""); $("#CFR4").val(""); $("#CFR5").val("");
    $("#CFR6").val(""); $("#CFR7").val(""); $("#CFR8").val(""); $("#CFR9").val(""); $("#CFR10").val("");
    $("#CFR11").val(""); $("#CFR12").val(""); $("#CFR13").val("");

    $("#CFR1Prom").val(""); $("#CFR2Prom").val(""); $("#CFR3Prom").val(""); $("#CFR4Prom").val(""); $("#CFR5Prom").val("");
    $("#CFR6Prom").val(""); $("#CFR7Prom").val(""); $("#CFR8Prom").val(""); $("#CFR9Prom").val(""); $("#CFR10Prom").val("");
    $("#CFR11Prom").val(""); $("#CFR12Prom").val(""); $("#CFR13Prom").val("");

    $("#TotalEG").val(""); $("#TotalEGP").val("");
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
    var year = fecha.getFullYear();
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

/*Funcion cargar estudiantes en la tabla*/
function cargarMaterias(datos) {
    if (datos) { //Si hay datos entonces...
        tablaLista = $('#tblMaterias').dataTable({
            "lengthMenu": [[10, 25, -1], [10, 25, "Mostrar Todo"]],
            "destroy": true,
            data: datos,
            columnDefs: [
                { width: "3%", targets: [0] },
                { width: "6%", targets: [1] },
                { width: "3%", targets: [2] },],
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
        e = 0;
    }
    else {
        habilitar();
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