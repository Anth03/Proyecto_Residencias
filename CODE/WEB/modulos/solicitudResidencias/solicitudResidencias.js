// Funciones para el modulo de Solicitud de Residencias

$(document).ready(function () {
    console.log("Modulo de Solicitud de Residencias cargado");

    // Establecer fecha de hoy como valor por defecto
    var hoy = new Date();
    var fecha = hoy.getFullYear() + '-' + 
                String(hoy.getMonth() + 1).padStart(2, '0') + '-' + 
                String(hoy.getDate()).padStart(2, '0');
    $('#txtFecha').val(fecha);

    // Configurar periodo proyectado
    cargarPeriodos();

    // Cargar datos del alumno desde la sesion del servidor
    cargarDatosSesion();
});

// Muestra el anio actual y combina periodo + anio en el hidden
function cargarPeriodos() {
    var anioActual = new Date().getFullYear();
    $('#spanAnio').text(anioActual);

    // Al seleccionar un periodo, combinar con el anio en el campo hidden
    $('#selectPeriodo').on('change', function () {
        var periodo = $(this).val();
        if (periodo) {
            $('#txtPeriodo').val(periodo + ' ' + anioActual);
        } else {
            $('#txtPeriodo').val('');
        }
    });
}

// Convierte un texto a formato Titulo (primera letra de cada palabra en mayuscula, resto minusculas)
function toTitleCase(str) {
    if (!str) return '';
    return str.toLowerCase().replace(/\b\w/g, function (c) { return c.toUpperCase(); });
}

// Carga los datos del alumno autenticado desde la sesion del servidor
function cargarDatosSesion() {
    $.ajax({
        type: "POST",
        url: "../../webservices/wsSolicitudResidencias.asmx/ObtenerDatosSesionAlumno",
        data: "{}",
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (response) {
            var datos = JSON.parse(response.d);
            if (datos.autenticado) {
                $('#txtNoControl').val(datos.noControl);
                $('#txtNombre').val(toTitleCase(datos.nombre));
                $('#txtCarrera').val(toTitleCase(datos.carrera));
            } else {
                // Sin sesion, redirigir al login
                window.location.replace("accesoResidencias.aspx");
            }
        },
        error: function () {
            window.location.replace("accesoResidencias.aspx");
        }
    });
}

// Funcion para guardar la solicitud
function guardarSolicitud() {
    // Validar que todos los campos requeridos esten llenos
    var errorValidacion = validarFormulario();
    if (errorValidacion) {
        mostrarMensaje(errorValidacion, "error");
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
        domicilio: $('#txtDomicilio').val(),
        colonia: $('#txtColonia').val(),
        ciudad: $('#txtCiudad').val(),
        cp: $('#txtCP').val(),
        email: $('#txtEmail').val(),
        telefono: $('#txtTelefono').val(),
        seguridadSocial: $('input[name="seguridadSocial"]:checked').val(),
        noSeguroSocial: $('#txtNoSeguroSocial').val(),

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
// Retorna null si todo esta bien, o un string con el mensaje de error
function validarFormulario() {
    // Campos y radios en el mismo orden que aparecen en el formulario
    var campos = [
        // Datos del residente
        { id: 'txtDomicilio',        nombre: 'Domicilio' },
        { id: 'txtColonia',          nombre: 'Colonia' },
        { id: 'txtCiudad',           nombre: 'Ciudad' },
        { id: 'txtCP',               nombre: 'Codigo Postal' },
        { id: 'txtEmail',            nombre: 'Email' },
        { id: 'txtTelefono',         nombre: 'Telefono' },
        { radio: 'seguridadSocial',  nombre: 'Seguridad Social (IMSS, ISSSTE, OTROS)' },
        { id: 'txtNoSeguroSocial',   nombre: 'No. de Seguridad Social' },
        // Informacion de la residencia
        { id: 'txtLugar',            nombre: 'Lugar' },
        { id: 'txtFecha',            nombre: 'Fecha' },
        { id: 'txtPeriodo',          nombre: 'Periodo Proyectado', focusId: 'selectPeriodo' },
        { id: 'txtNumResiduentes',   nombre: 'Numero de Residentes' },
        { id: 'txtNombreProyecto',   nombre: 'Nombre del Proyecto' },
        { radio: 'opcionElegida',    nombre: 'Opcion Elegida (Banco de Proyectos, Propuesta propia, Trabajador)' },
        { id: 'txtJefeDivEstudios',  nombre: 'Jefe de la Div. de Estudios Profesionales' },
        { id: 'txtJefeDivCarrera',   nombre: 'Jefe de la Division de la Carrera' },
        // Datos de la empresa
        { id: 'txtNombreEmpresa',    nombre: 'Nombre de la Empresa' },
        { id: 'txtRFC',              nombre: 'R.F.C.' },
        { radio: 'giroEmpresa',      nombre: 'Giro/Ramo de la empresa' },
        { id: 'txtDomicilioEmpresa', nombre: 'Domicilio Empresa' },
        { id: 'txtColoniaEmpresa',   nombre: 'Colonia Empresa' },
        { id: 'txtCiudadEmpresa',    nombre: 'Ciudad Empresa' },
        { id: 'txtCPEmpresa',        nombre: 'Codigo Postal Empresa' },
        { id: 'txtTelefonoEmpresa',  nombre: 'Telefono Empresa' },
        { id: 'txtMisionEmpresa',    nombre: 'Mision de la Empresa' },
        // Datos de los involucrados
        { id: 'txtNombreTitular',    nombre: 'Nombre del Titular' },
        { id: 'txtPuestoTitular',    nombre: 'Puesto del Titular' },
        { id: 'txtNombreAsesor',     nombre: 'Nombre del Asesor Externo' },
        { id: 'txtPuestoAsesor',     nombre: 'Puesto del Asesor Externo' }
    ];

    for (var i = 0; i < campos.length; i++) {
        var campo = campos[i];

        if (campo.radio) {
            // Validar grupo de radio buttons
            if ($('input[name="' + campo.radio + '"]:checked').length === 0) {
                marcarRadioFaltante(campo.radio);
                return "Selecciona una opcion de " + campo.nombre;
            }
        } else {
            // Validar campo de texto
            var valor = $('#' + campo.id).val();
            if (!valor || valor.trim() === '') {
                var elementoFocus = campo.focusId ? '#' + campo.focusId : '#' + campo.id;
                marcarCampoFaltante(elementoFocus);
                return "El campo '" + campo.nombre + "' es obligatorio";
            }
        }
    }

    return null;
}

// Resalta el campo faltante con borde rojo y hace scroll hacia el
function marcarCampoFaltante(selector) {
    var $elemento = $(selector).first();
    if ($elemento.length === 0) return;

    // Aplicar borde y sombra roja antes de animar (sin llamar .focus() para no interferir con el scroll)
    $elemento.css({ 'border': '2px solid #dc3545', 'box-shadow': '0 0 8px rgba(220, 53, 69, 0.6)' });

    // Scroll animado al elemento (.stop evita que animaciones anteriores se acumulen en cola)
    $('html, body').stop(true, true).animate({
        scrollTop: $elemento.offset().top - 150
    }, 500);

    // Quitar resaltado despues de 3 segundos
    setTimeout(function () {
        $elemento.css({ 'border': '', 'box-shadow': '' });
    }, 3000);
}

// Resalta el contenedor de un grupo de radio buttons con borde rojo y hace scroll hacia el
// (los inputs tipo radio no admiten estilos visuales en los navegadores, por eso se marca el div contenedor)
function marcarRadioFaltante(nombre) {
    var $primero = $('input[name="' + nombre + '"]').first();
    if ($primero.length === 0) return;

    var $contenedor = $primero.parent().parent();

    // Aplicar borde y sombra roja al contenedor visible
    $contenedor.css({ 'border': '2px solid #dc3545', 'border-radius': '4px', 'padding': '5px', 'box-shadow': '0 0 8px rgba(220, 53, 69, 0.6)' });

    // Scroll animado al grupo de radios
    $('html, body').stop(true, true).animate({
        scrollTop: $primero.offset().top - 150
    }, 500);

    // Quitar resaltado despues de 3 segundos
    setTimeout(function () {
        $contenedor.css({ 'border': '', 'border-radius': '', 'padding': '', 'box-shadow': '' });
    }, 3000);
}

// Funcion para exportar la solicitud (Word) usando plantilla
function exportarSolicitud() {
    console.log("Generando documento Word...");
    
    // Obtener datos de sessionStorage
    var datosJSON = sessionStorage.getItem('solicitudResidencias');
    
    if (!datosJSON) {
        mostrarMensaje("Error: No hay datos para exportar. Completa y guarda la solicitud primero.", "error");
        return;
    }

    // Mostrar cargando
    $('#divCargando').show();

    // Llamar al WebService para generar el Word
    $.ajax({
        type: "POST",
        url: "../../webservices/wsSolicitudResidencias.asmx/GenerarWord",
        data: JSON.stringify({ datosJSON: datosJSON }),
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (response) {
            $('#divCargando').hide();

            var resultado = JSON.parse(response.d);

            if (resultado.success) {
                // Convertir base64 a Blob y descargar directamente (sin guardar en servidor)
                var byteCharacters = atob(resultado.archivoBase64);
                var byteNumbers = new Array(byteCharacters.length);
                for (var i = 0; i < byteCharacters.length; i++) {
                    byteNumbers[i] = byteCharacters.charCodeAt(i);
                }
                var byteArray = new Uint8Array(byteNumbers);
                var blob = new Blob([byteArray], { type: 'application/vnd.openxmlformats-officedocument.wordprocessingml.document' });

                // Crear enlace temporal para descarga
                var link = document.createElement('a');
                link.href = URL.createObjectURL(blob);
                link.download = resultado.nombreArchivo;
                document.body.appendChild(link);
                link.click();
                document.body.removeChild(link);
                URL.revokeObjectURL(link.href);

                mostrarMensaje("Documento Word generado exitosamente. Descargando...", "exito");
            } else {
                mostrarMensaje("Error al generar el documento: " + resultado.error, "error");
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

        // Resetear select de periodo
        $('#selectPeriodo').val('');
        $('#txtPeriodo').val('');

        // Establecer fecha de hoy nuevamente
        var hoy = new Date();
        var fecha = hoy.getFullYear() + '-' +
            String(hoy.getMonth() + 1).padStart(2, '0') + '-' +
            String(hoy.getDate()).padStart(2, '0');
        $('#txtFecha').val(fecha);

        // Recargar datos del alumno desde sesion
        cargarDatosSesion();

        $('#mensajeAlerta').hide();
        $('#btnExportar').hide();

        $('#txtDomicilio').focus();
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
