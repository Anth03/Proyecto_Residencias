// Modulo de Residentes Profesionales

var datosResidencias = [];
var datosEgresados   = [];
var egresadosCargados = false;

$(document).ready(function () {
    cargarCarreras();
    consultar();

    // Al cambiar de tab, cargar datos si aun no se han cargado
    $('#tabsResidentes a[data-toggle="tab"]').on('shown.bs.tab', function (e) {
        var tab = $(e.target).attr('href');
        if (tab === '#tabEgresados' && !egresadosCargados) {
            cargarEgresados();
        }
    });

    // Buscar al presionar Enter en el campo de texto
    $('#txtBuscar').on('keypress', function (e) {
        if (e.which === 13) consultar();
    });
});

// Carga el combo de carreras
function cargarCarreras() {
    $.ajax({
        type: "POST",
        url: "../../../webservices/wsResidentes.asmx/getCarreras",
        data: "{}",
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (response) {
            var carreras = JSON.parse(response.d);
            var html = '<option value="">-- Todas las carreras --</option>';
            for (var i = 0; i < carreras.length; i++) {
                html += '<option value="' + carreras[i] + '">' + toTitleCase(carreras[i]) + '</option>';
            }
            $('#cbCarrera').html(html);
        }
    });
}

// Boton Consultar: recarga el tab activo y el otro si ya estaba cargado
function consultar() {
    var tabActiva = $('#tabsResidentes .active a').attr('href');
    egresadosCargados = false;

    if (tabActiva === '#tabEnResidencias') {
        cargarResidencias();
    } else {
        cargarEgresados();
    }
}

// Carga los alumnos en semestre 9+
function cargarResidencias() {
    var carrera = $('#cbCarrera').val();
    $('#cargandoResidencias').show();
    $('#tbodyResidencias').html('');
    $('#contadorResidencias').html('');

    $.ajax({
        type: "POST",
        url: "../../../webservices/wsResidentes.asmx/getAlumnosEnResidencias",
        data: JSON.stringify({ carrera: carrera }),
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (response) {
            $('#cargandoResidencias').hide();
            datosResidencias = JSON.parse(response.d);
            renderTabla(datosResidencias, '#tbodyResidencias', '#contadorResidencias');
        },
        error: function () {
            $('#cargandoResidencias').hide();
            $('#tbodyResidencias').html('<tr><td colspan="7" class="sin-resultados">Error al cargar los datos. Intenta de nuevo.</td></tr>');
        }
    });
}

// Carga los alumnos egresados
function cargarEgresados() {
    var carrera = $('#cbCarrera').val();
    $('#cargandoEgresados').show();
    $('#tbodyEgresados').html('');
    $('#contadorEgresados').html('');

    $.ajax({
        type: "POST",
        url: "../../../webservices/wsResidentes.asmx/getEgresados",
        data: JSON.stringify({ carrera: carrera }),
        contentType: "application/json; charset=utf-8",
        dataType: "json",
        success: function (response) {
            $('#cargandoEgresados').hide();
            datosEgresados = JSON.parse(response.d);
            egresadosCargados = true;
            renderTabla(datosEgresados, '#tbodyEgresados', '#contadorEgresados');
        },
        error: function () {
            $('#cargandoEgresados').hide();
            $('#tbodyEgresados').html('<tr><td colspan="7" class="sin-resultados">Error al cargar los datos. Intenta de nuevo.</td></tr>');
        }
    });
}

// Renderiza filas en la tabla aplicando el filtro de busqueda local
function renderTabla(datos, tbodySelector, contadorSelector) {
    var busqueda = $('#txtBuscar').val().toLowerCase().trim();

    var filtrados = datos;
    if (busqueda) {
        filtrados = datos.filter(function (a) {
            return a.noControl.toLowerCase().indexOf(busqueda) >= 0 ||
                   a.nombre.toLowerCase().indexOf(busqueda) >= 0;
        });
    }

    $(contadorSelector).html(
        '<i class="glyphicon glyphicon-user"></i> Total: <strong>' + filtrados.length + '</strong> alumno(s) encontrado(s)'
    );

    if (filtrados.length === 0) {
        $(tbodySelector).html('<tr><td colspan="7" class="sin-resultados">No se encontraron registros con los filtros aplicados.</td></tr>');
        return;
    }

    var html = '';
    for (var i = 0; i < filtrados.length; i++) {
        var a = filtrados[i];
        html += '<tr>';
        html += '<td class="text-center">' + (i + 1) + '</td>';
        html += '<td>' + a.noControl + '</td>';
        html += '<td>' + toTitleCase(a.nombre) + '</td>';
        html += '<td>' + toTitleCase(a.carrera) + '</td>';
        html += '<td class="text-center">' + a.semestre + '</td>';
        html += '<td class="text-center"><span class="label ' + getEstatusLabel(a.estatus) + '">' + a.estatus + '</span></td>';
        html += '<td class="text-center">' + a.anioIngreso + '</td>';
        html += '</tr>';
    }

    $(tbodySelector).html(html);
}

// Limpia los filtros y vacia las tablas
function limpiarFiltros() {
    $('#cbCarrera').val('');
    $('#txtBuscar').val('');
    $('#tbodyResidencias').html('<tr><td colspan="7" class="sin-resultados">Selecciona los filtros y presiona <strong>Consultar</strong>.</td></tr>');
    $('#tbodyEgresados').html('<tr><td colspan="7" class="sin-resultados">Selecciona los filtros y presiona <strong>Consultar</strong>.</td></tr>');
    $('#contadorResidencias').html('');
    $('#contadorEgresados').html('');
    datosResidencias = [];
    datosEgresados   = [];
    egresadosCargados = false;
}

// Devuelve la clase de Bootstrap label segun el estatus del alumno
function getEstatusLabel(estatus) {
    if (!estatus) return 'label-desconocido';
    var e = estatus.toUpperCase();
    if (e.indexOf('EGRES') >= 0)   return 'label-egresado';
    if (e.indexOf('VIGENTE') >= 0) return 'label-vigente';
    if (e.indexOf('BAJA') >= 0)    return 'label-baja';
    return 'label-desconocido';
}

// Formatea texto a Titulo (primera letra de cada palabra en mayuscula)
function toTitleCase(str) {
    if (!str) return '';
    return str.toLowerCase().replace(/\b\w/g, function (c) { return c.toUpperCase(); });
}
