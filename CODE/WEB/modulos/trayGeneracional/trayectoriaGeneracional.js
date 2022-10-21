var anios;
var semestre;
var carreras;
var AnioGuardar;
var SemestreGuardar;
var CarreraGuardar;
var InicialCarrera;
var btn = document.getElementById('btnConsultar');


$(document).ready(function () {
    configurarUI();
    
});

function configurarUI() {
   
    /*Paso 1. Configurar validaciones*/
    /*
    $('#divSemestre').bootstrapValidator({
        framework: 'bootstrap',
        excluded: [':disabled', ':hidden'],
        message: 'Valor inválido',
        feedbackIcons: {
            valid: 'glyphicon glyphicon-ok',
            invalid: 'glyphicon glyphicon-remove',
            validating: 'glyphicon glyphicon-refresh'
        },
        fields: {
            cbSemestre: {
                validators: {
                    callback: {
                        message: 'Seleccione un rol',
                        callback: function (value, validator, $field) {
                            // Debe tener uno de los roles de la lista de roles
                            var valorActual = $('#cbSemestre').val();
                            return (listaRoles.filter(rol => rol.nombre == valorActual).length > 0); //¿esta el valor actual en la lista de roles?
                        }
                    }
                }
            }
        }
    })


    $('#divAnio').bootstrapValidator({
        framework: 'bootstrap',
        excluded: [':disabled', ':hidden'],
        message: 'Valor inválido',
        feedbackIcons: {
            valid: 'glyphicon glyphicon-ok',
            invalid: 'glyphicon glyphicon-remove',
            validating: 'glyphicon glyphicon-refresh'
        },
        fields: {
            cbAnio: {
                validators: {
                    callback: {
                        message: 'Seleccione un rol',
                        callback: function (value, validator, $field) {
                           // Debe tener uno de los roles de la lista de roles
                            var valorActual = $('#cbAnio').val();
                          //  return (anios.filter(anios => rol.nombre == valorActual).length > 0); //¿esta el valor actual en la lista de roles?
                        }
                    }
                }
            }
        }
    })


    $('#divCarrera').bootstrapValidator({
        framework: 'bootstrap',
        excluded: [':disabled', ':hidden'],
        message: 'Valor inválido',
        feedbackIcons: {
            valid: 'glyphicon glyphicon-ok',
            invalid: 'glyphicon glyphicon-remove',
            validating: 'glyphicon glyphicon-refresh'
        },
        fields: {
            cbCarrera: {
                validators: {
                    callback: {
                        message: 'Seleccione un rol',
                        callback: function (value, validator, $field) {
                            // Debe tener uno de los roles de la lista de roles
                            var valorActual = $('#cbCarrera').val();
                            return (listaRoles.filter(rol => rol.nombre == valorActual).length > 0); //¿esta el valor actual en la lista de roles?
                        }
                    }
                }
            }
        }
    })*/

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
        console.log(result);
        /*Paso 2: Cargar combos*/
        var opciones = '<option value="0">--Elija un semestre--</option>';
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
        console.log(result);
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
    /*

    tablaLista = $('#table2').dataTable({
        "lengthMenu": [[10, 25, -1], [10, 25, "Mostrar Todo"]],
        "destroy": true,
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
            { width: "2%", targets: [14] }],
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
    });*/
};



/*Se agregan las funciones que hara el boton consultar, se cargaran las opciones de los combos */
function Consultar() {
    //btn.disabled = true;
    var ComboAnio = document.getElementById("cbAnio");
    /*console.log(ComboAnio.options[ComboAnio.selectedIndex].text);*/
    /*console.log(ComboAnio.options[ComboAnio.selectedIndex].text);*/
    AnioGuardar = parseInt(ComboAnio.options[ComboAnio.selectedIndex].text);


    var ComboSemestre = document.getElementById("cbSemestre");
    /* console.log(ComboSemestre.options[ComboSemestre.selectedIndex].text);*/
    SemestreGuardar = (ComboSemestre.options[ComboSemestre.selectedIndex].text);


    var ComboCarrera = document.getElementById("cbCarrera");
    /*  console.log(ComboCarrera.options[ComboCarrera.selectedIndex].text);*/
    CarreraGuardar = (ComboCarrera.options[ComboCarrera.selectedIndex].text);


    Promise.resolve()
        .then(BuscarCarrera())
        .then(llenarSemestres(SemestreGuardar, AnioGuardar))
        .then(setTimeout(function(){
            porcentajes();
        },18000));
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
        console.log(semestres)
        console.log((i + 1));
        console.log(Anio);
        if (SemInicial == "ENE-JUN") {
            document.getElementById("Sem" + (i + 1)).innerHTML = "Semestre" + " " + (i + 1) + "<br/>" + "ENE-JUN" + " " + Anio;
            SemInicial = "AGO-DIC";
            
           
            llenarEficiencia(InicialCarrera, (i + 1), Anio, 2);
            llenarBT(InicialCarrera, peri, Anio, 2, (i + 1));
            llenarCalifAprob(InicialCarrera, 2, Anio, (i+1));
            llenarDeserciones(InicialCarrera, peri, 2, Anio, (i + 1));
            llenarBD(InicialCarrera, peri, Anio, 2, (i + 1));
            llenarCalifAprobacion(InicialCarrera, Anio, 2, (i + 1));
            llenarAprobacion(InicialCarrera, (i + 1), Anio, 2);
            llenarReprobacion(InicialCarrera, (i + 1), Anio, 2);
   
                              
        } else if (SemInicial == "AGO-DIC") {
            document.getElementById("Sem" + (i + 1)).innerHTML = "Semestre" + " " + (i + 1) + "<br/>" + "AGO-DIC" + " " + Anio;
            SemInicial = "ENE-JUN";
           
            
            llenarEficiencia(InicialCarrera, (i + 1), Anio, 1);
            llenarBT(InicialCarrera, peri, Anio, 1, (i + 1));
            llenarCalifAprob(InicialCarrera, 1, Anio, (i + 1));
            llenarDeserciones(InicialCarrera, peri, 1, Anio, (i + 1));
            llenarBD(InicialCarrera,peri, Anio, 1, (i + 1));
            llenarCalifAprobacion(InicialCarrera, Anio, 1, (i + 1));
            llenarAprobacion(InicialCarrera, (i + 1), Anio, 1);
            llenarReprobacion(InicialCarrera, (i + 1), Anio, 1);
            Anio++;
        } 
    }
}


// funciones de cada dato
//function llenarMateriasAprobadasXSemestre(matri, sem, peri, anio) {

   
//    WEB.webservices.wsTrayectoriaGeneracional.getMateriasAprobatoriasXSemestre(matri, sem, peri, anio, function (result) {
//        TotalAprobadas = JSON.parse(result);

//        document.getElementById("Apro"+sem).value = TotalAprobadas;
       
//    },
//        function (error) {
//            alert("algo salio mal :c");
//        }
//    );
//}


function llenarEficiencia(carreraAnio, semestre, anio, peri) {
    WEB.webservices.wsTrayectoriaGeneracional.getEficienciaTerminal(carreraAnio, semestre, anio, peri, function (result) {
        TotalEficiencia = JSON.parse(result);

        document.getElementById("Esem" + semestre).value = TotalEficiencia;
        
    },
        function (error) {
            alert("algo salio mal :c");
        }
    );
}


function llenarBT(carreraAnio, periodo, anio, semestre, index) {
    WEB.webservices.wsTrayectoriaGeneracional.getBTxSemestre(carreraAnio, periodo, anio, semestre, function (result) {
        TotalBT = JSON.parse(result);

        document.getElementById("Btemp" + index).value = TotalBT;
       
    },
        function (error) {
            alert("algo salio mal :c");
        }
    );

}


function llenarCalifAprob(carreraAnio, per, anio, semestre) {
    WEB.webservices.wsTrayectoriaGeneracional.getCalificacionFinAprob(carreraAnio, per, anio, semestre, function (result) {
        TotalCalifAprob = JSON.parse(result);

        document.getElementById("CFAProm" + semestre).value = TotalCalifAprob + "%";
       
    },
        function (error) {
            alert("algo salio mal :c");
        }
    );
}


function llenarDeserciones(carreraAnio, periodo, semestreTermino, anioTermino, index) {
    WEB.webservices.wsTrayectoriaGeneracional.getDeserciones(carreraAnio, periodo, semestreTermino, anioTermino, function (result) {
        TotalDes = JSON.parse(result);

        document.getElementById("Des" + index).value = TotalDes;

    },
        function (error) {
            alert("algo salio mal :c");
        }
    );
}


function llenarCalifAprobacion(carreraAnio, anio, periodo, semestre) {
    WEB.webservices.wsTrayectoriaGeneracional.getMateriasAprobacionSuma(carreraAnio, anio, periodo, semestre, function (result) {
        TotalCalifAprobacion = JSON.parse(result);

        document.getElementById("CFA" + semestre).value = TotalCalifAprobacion;

    },
        function (error) {
            alert("algo salio mal :c");
        }
    );
}


function llenarBD(carreraAnio, periodoIng, anio, per, index) {
    WEB.webservices.wsTrayectoriaGeneracional.getBD(carreraAnio, periodoIng, anio, per, function (result) {
        TotalBD = JSON.parse(result);

        document.getElementById("Bdef" + index).value = TotalBD;

    },
        function (error) {
            alert("algo salio mal :c");
        }
    );
}


function llenarAprobacion(carreraAnio, semestre, anio, periodo) {
    WEB.webservices.wsTrayectoriaGeneracional.getAprobacion(carreraAnio, semestre, anio, periodo, function (result) {
        TotalApro = JSON.parse(result);

        document.getElementById("Apro" + semestre).value = TotalApro;

    },
        function (error) {
            alert("algo salio mal :c");
        }
    );
}


function llenarReprobacion(carreraAnio, semestre, anio, periodo) {
    WEB.webservices.wsTrayectoriaGeneracional.getReprobacion(carreraAnio, semestre, anio, periodo, function (result) {
        TotalReprobacion = JSON.parse(result);

        document.getElementById("Repro" + semestre).value = TotalReprobacion;

    },
        function (error) {
            alert("algo salio mal :c");
        }
    );
}


function porcentajes() {
    for (i = 1; i <= 13; i++) {
        //Desercion
        var total = document.getElementById("Esem" + i).value;
        var discersion = document.getElementById("Des" + i).value;
        var r = ((discersion * 100) / total).toFixed(2);
        console.log(total + "-" + discersion);
        document.getElementById("Des" + i + "Prom").value = r + "%";

        //Bajas temporales	      
            var Btemporal = document.getElementById("Btemp" + i).value;
            var r = ((Btemporal * 100) / total).toFixed(2);
            console.log(total + "-" + Btemporal);
            document.getElementById("Btemp" + i + "Prom").value = r + "%";

        //Bajas definitivas
            var Bdefini = document.getElementById("Bdef" + i).value;
            var r = ((Bdefini * 100) / total).toFixed(2);
            console.log(total + "-" + Bdefini);
            document.getElementById("Bdef" + i + "Prom").value = r + "%";

        //Aprobación
            var Aprob = document.getElementById("Apro" + i).value;
            var r = ((Aprob * 100) / total).toFixed(2);
            console.log(total + "-" + Aprob);
            document.getElementById("Apro" + i + "Prom").value = r + "%";

        //Reprobación
            var Reprob = document.getElementById("Repro" + i).value;
            var r = ((Reprob * 100) / total).toFixed(2);
            console.log(total + "-" + Reprob);
            document.getElementById("Repro" + i + "Prom").value = r + "%";


    }
}



function BuscarCarrera() {
    switch (CarreraGuardar) {
        case "INGENIERIA INDUSTRIAL":
            InicialCarrera="D"
            break;
        case        
            "LICENCIATURA EN INFORMATICA":
            InicialCarrera = "I"
            break;
        case "INGENIERIA EN SISTEMAS COMPUTACIONALES":
            InicialCarrera = "S"
            break;
        case "INGENIERIA AMBIENTAL":
            InicialCarrera = "A"
            break;
        case "INGENIERIA EN GESTION EMPRESARIAL":
            InicialCarrera = "G"
            break;
        case "INGENIERIA ELECTRONICA":
            InicialCarrera = "E"
            break;
        case "INGENIERÍA EN SISTEMAS AUTOMOTRICES":
            InicialCarrera = "T"
            break;
        case "GASTRONOMÍA":
            InicialCarrera = "M"
            break;
    }

    var anio = parseInt(AnioGuardar) - 2000;
    if (anio < 10) {
        var tmp = "0" + anio;
        anio = tmp;
    }


    InicialCarrera += anio;
    InicialCarrera += "%";
}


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
        //document.getElementById("Btemp" + index).value = TotalBT;
    },
       function (error) {
           alert("algo salio mal :c");
       }
   );
}


function cargarEstudiantes(datos) {
    if (datos) { //Si hay datos entonces...
        tablaLista = $('#tableStudents').dataTable({
            "lengthMenu": [[10, 25, -1], [10, 25, "Mostrar Todo"]],
            columnDefs: [
                { width: "2%", targets: [0] },
                { width: "7%", targets: [1] },
                { width: "7%", targets: [2] },
                { width: "8%", targets: [3] },
                { width: "5%", targets: [4] },],
            columns: [
                { title: "Matricula", data: "matri", render: $.fn.dataTable.render.text() },
                { title: "Nombre", data: "pOficial", render: $.fn.dataTable.render.text() },
                { title: "Apellidos", data: "pMateria", render: $.fn.dataTable.render.text() },
                { title: "Estatus", data: "pCdts", render: $.fn.dataTable.render.text() },
                { title: "Opciones", data: "pCalif", render: $.fn.dataTable.render.text() },
            ],
            "language": {
                "url": "../../../Content/jquery.dataTables_i18n.spanish.json"
            }
        });
    }


}

