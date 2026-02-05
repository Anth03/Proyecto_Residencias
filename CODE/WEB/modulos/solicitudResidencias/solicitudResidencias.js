// Funciones para el modulo de Solicitud de Residencias

$(document).ready(function () {
    // Inicializaciones cuando se carga la pagina
    console.log("Modulo de Solicitud de Residencias cargado");

    // Establecer fecha de hoy como valor por defecto
    var hoy = new Date();
    var fecha = hoy.getFullYear() + '-' + 
                String(hoy.getMonth() + 1).padStart(2, '0') + '-' + 
                String(hoy.getDate()).padStart(2, '0');
    $('#txtFecha').val(fecha);
});

// Funcion para guardar la solicitud
function guardarSolicitud() {
    // Validar que todos los campos requeridos esten llenos
    if (!validarFormulario()) {
        mostrarMensaje("Por favor completa todos los campos requeridos (*)", "error");
        return;
    }

    // Mostrar cargando
    $('#divCargando').show();

    // Recolectar datos del formulario
    var datos = recolectarDatos();

    console.log("Datos a guardar:", datos);

    // Guardar datos en sessionStorage para el PDF
    sessionStorage.setItem('solicitudResidencias', JSON.stringify(datos));

    // Simular envio (aqui ira la BD despues)
    setTimeout(function () {
        $('#divCargando').hide();
        mostrarMensaje("Solicitud guardada exitosamente. Ya puedes exportar a PDF.", "exito");
        $('#btnExportar').show();
    }, 1000);
}

// Funcion para recolectar datos del formulario
function recolectarDatos() {
    var datos = {
        // Datos del residente
        nombreResidente: $('#txtNombre').val(),
        noControl: $('#txtNoControl').val(),
        carrera: $('#txtCarrera').val(),
        semestre: $('#ddlSemestre').val(),
        domicilio: $('#txtDomicilio').val(),
        colonia: $('#txtColonia').val(),
        ciudad: $('#txtCiudad').val(),
        cp: $('#txtCP').val(),
        email: $('#txtEmail').val(),
        telefono: $('#txtTelefono').val(),

        // Informacion de residencia
        lugar: $('#txtLugar').val(),
        fecha: $('#txtFecha').val(),
        periodo: $('#txtPeriodo').val(),
        numResiduentes: $('#txtNumResiduentes').val(),
        nombreProyecto: $('#txtNombreProyecto').val(),
        opcionElegida: $('input[name="opcionElegida"]:checked').val(),

        // Jefes de Division
        jefeDivEstudios: $('#txtJefeDivEstudios').val(),
        jefeDivCarrera: $('#txtJefeDivCarrera').val(),

        // Datos de empresa
        nombreEmpresa: $('#txtNombreEmpresa').val(),
        rfc: $('#txtRFC').val(),
        giroEmpresa: $('input[name="giroEmpresa"]:checked').val(),
        domicilioEmpresa: $('#txtDomicilioEmpresa').val(),
        coloniaEmpresa: $('#txtColoniaEmpresa').val(),
        ciudadEmpresa: $('#txtCiudadEmpresa').val(),
        cpEmpresa: $('#txtCPEmpresa').val(),
        telefonoEmpresa: $('#txtTelefonoEmpresa').val(),
        misionEmpresa: $('#txtMisionEmpresa').val(),

        // Involucrados
        nombreTitular: $('#txtNombreTitular').val(),
        puestoTitular: $('#txtPuestoTitular').val(),
        nombreAsesor: $('#txtNombreAsesor').val(),
        puestoAsesor: $('#txtPuestoAsesor').val(),
        nombreAsesorExterno: $('#txtNombreAsesorExterno').val(),
        puestoAsesorExterno: $('#txtPuestoAsesorExterno').val()
    };

    return datos;
}

// Funcion para validar el formulario
function validarFormulario() {
    var campos = [
        'txtNombre',
        'txtNoControl',
        'txtCarrera',
        'ddlSemestre',
        'txtDomicilio',
        'txtColonia',
        'txtCiudad',
        'txtCP',
        'txtEmail',
        'txtTelefono',
        'txtLugar',
        'txtFecha',
        'txtPeriodo',
        'txtNumResiduentes',
        'txtNombreProyecto',
        'txtJefeDivEstudios',
        'txtJefeDivCarrera',
        'txtNombreEmpresa',
        'txtRFC',
        'txtDomicilioEmpresa',
        'txtColoniaEmpresa',
        'txtCiudadEmpresa',
        'txtCPEmpresa',
        'txtTelefonoEmpresa',
        'txtMisionEmpresa',
        'txtNombreTitular',
        'txtPuestoTitular',
        'txtNombreAsesor',
        'txtPuestoAsesor'
    ];

    for (var i = 0; i < campos.length; i++) {
        if ($('#' + campos[i]).val().trim() === '') {
            $('#' + campos[i]).focus();
            return false;
        }
    }

    // Validar que se seleccione opcion elegida
    if ($('input[name="opcionElegida"]:checked').length === 0) {
        mostrarMensaje("Por favor selecciona una opcion elegida", "error");
        return false;
    }

    // Validar que se seleccione giro
    if ($('input[name="giroEmpresa"]:checked').length === 0) {
        mostrarMensaje("Por favor selecciona el giro/ramo de la empresa", "error");
        return false;
    }

    return true;
}

// Funcion para exportar la solicitud (PDF) usando iTextSharp del servidor
function exportarSolicitud() {
    console.log("Generando PDF con iTextSharp...");
    
    // Obtener datos de sessionStorage
    var datosJSON = sessionStorage.getItem('solicitudResidencias');
    
    if (!datosJSON) {
        mostrarMensaje("Error: No hay datos para exportar. Completa y guarda la solicitud primero.", "error");
        return;
    }

    // Mostrar cargando
    $('#divCargando').show();

    // Llamar al WebService para generar el PDF
    $.ajax({
        type: "POST",
        url: "../../webservices/wsSolicitudResidencias.asmx/GenerarPDF",
        data: JSON.stringify({ datosJSON: datosJSON }),
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (response) {
            $('#divCargando').hide();
            
            var resultado = JSON.parse(response.d);
            
            if (resultado.success) {
                // Descargar el PDF
                var rutaPDF = "../../" + resultado.archivo;
                mostrarMensaje("PDF generado exitosamente. Descargando...", "exito");
                
                // Abrir el PDF en una nueva ventana o descargarlo
                window.open(rutaPDF, '_blank');
            } else {
                mostrarMensaje("Error al generar el PDF: " + resultado.error, "error");
            }
        },
        error: function (xhr, status, error) {
            $('#divCargando').hide();
            console.error("Error en la llamada al WebService:", error);
            console.error("Response:", xhr.responseText);
            mostrarMensaje("Error al conectar con el servidor: " + error, "error");
        }
    });
}

// Funcion para limpiar el formulario
function limpiarFormulario() {
    if (confirm("Deseas limpiar todos los datos del formulario?")) {
        document.querySelectorAll('input[type="text"], input[type="email"], input[type="number"], input[type="date"], textarea').forEach(function (element) {
            element.value = '';
        });

        document.querySelectorAll('input[type="radio"]').forEach(function (element) {
            element.checked = false;
        });

        $('#ddlSemestre').val('');

        // Establecer fecha de hoy nuevamente
        var hoy = new Date();
        var fecha = hoy.getFullYear() + '-' +
            String(hoy.getMonth() + 1).padStart(2, '0') + '-' +
            String(hoy.getDate()).padStart(2, '0');
        $('#txtFecha').val(fecha);

        $('#mensajeAlerta').hide();
        $('#btnExportar').hide();

        $('#txtNombre').focus();
        mostrarMensaje("Formulario limpiado correctamente", "exito");
    }
}

// Funcion para mostrar mensajes
function mostrarMensaje(mensaje, tipo) {
    var $alerta = $('#mensajeAlerta');
    $alerta.removeClass('alert-exito alert-error');

    if (tipo === "exito") {
        $alerta.addClass('alert-exito');
    } else if (tipo === "error") {
        $alerta.addClass('alert-error');
    }

    $alerta.html(mensaje);
    $alerta.show();

    // Auto cerrar despues de 5 segundos si es exito
    if (tipo === "exito") {
        setTimeout(function () {
            $alerta.fadeOut();
        }, 5000);
    }
}
