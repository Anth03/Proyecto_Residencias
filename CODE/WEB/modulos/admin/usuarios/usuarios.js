var bsDataTable;

$(document).ready(function () {
    $.when(inicializarDataTable())
        .then(cargarDatos());
});

function inicializarDataTable() {
    bsDataTable = $('#listado').DataTable({
        columns: [
            { title: "Id", data: "Id", render: $.fn.dataTable.render.number() }, //use of render can help mitigate XSS attacks (https://datatables.net/manual/security)
            { title: "Username", data: "Username", render: $.fn.dataTable.render.text() },
            { title: "Rol", data: "Rol", render: $.fn.dataTable.render.text() },
            {
                title: '', data: null, render: function (data, type, row) {
                    return '<div class="row justify-content-center">' +
                                '<button type="button" class="btn btn-primary btn-xs " onclick="onEditar(' + data.Id + ')" title="Editar">'+
                                    '<i class="glyphicon glyphicon-edit" aria-hidden="true"></i> Editar</button> ' +
                                '<br/><br/>' +
                                '<button type="button" class="btn btn-danger btn-xs " onclick="onEliminar(' + data.Id + ',\'' + data.Username + '\')" title="Eliminar">' +
                                    '<i class="glyphicon glyphicon-trash" aria-hidden="true"></i> Eliminar</button>' +
                        '</div>';
                }
            }
        ],
        language: {
            processing: "Procesando...",
            lengthMenu: "Mostrar _MENU_ registros",
            zeroRecords: "No se encontraron resultados",
            emptyTable: "Ningún dato disponible en esta tabla",
            info: "Mostrando registros del _START_ al _END_ de un total de _TOTAL_ registros",
            infoEmpty: "Mostrando registros del 0 al 0 de un total de 0 registros",
            infoFiltered: "(filtrado de un total de _MAX_ registros)",
            infoPostFix: "",
            search: "Buscar:",
            url: "",
            infoThousands: ",",
            loadingRecords: "Cargando...",
            paginate: {
                first: "Primero",
                last: "Último",
                next: "Siguiente",
                previous: "Anterior"
            }
        }
    });
}


function cargarDatos() {
    WEB.webservices.wsUsuarios.getTodos(
        function OnSuccess(response) {
            //var datos = [{ "Id": 1, "Nombre": "Fernando J. Martínez L.", "Password": "******", "Email": "fj.martinez@itsur.edu.mx", "Rol": "Administrador" }, { "Id": 2, "Nombre": "Luis Germán Gtz. Torres", "Password": "******", "Email": "licgerman@itsur.edu.mx", "Rol": "Analista" }];
            var datos = JSON.parse(response);
            bsDataTable.clear();
            bsDataTable.rows.add(datos).draw();
        },
        function OnError(response) {
            jError('Lo sentimos! Ocurrió un error al intentar recuperar datos.', 'Error durante la operación');
            console.log(response.status + " " + response.statusText);
        }
   );
}

function onInsertar() {
    location.replace("usuario.aspx");
}

function onEditar(id) {
    //Configurar Form para petición (el form debe existir en el html)
    var form = $('#frm');
    form.attr("method", "post"); //Metodo http a elegir
    form.attr("action", "usuario.aspx");  //Página destino

    //Configurar campo(s) a pasar
    var field = $('<input></input>');
    field.attr("type", "hidden");
    field.attr("name", "Id");
    field.attr("value", id);
    form.append(field);

    //Hacer el envío
    form.submit();
}

function onEliminar(id, info) {
    jConfirm('El usuario: <b>' + info + '</b> será removido.<br /> ¿Estás seguro de eliminarlo?', "Confirmación", function (result) {
        if (result) {
            WEB.webservices.wsUsuarios.eliminar(id, 
                function onDeleteSucceed(result) {
                    if (eval(result) == true) {
                        jSuccess('El usuario ha sido removido con éxito.', "Mensaje Informativo", function () {
                            cargarDatos();
                        });
                    } else {
                        jError('Lo sentimos! Ocurrió un error al intentar eliminar el registro.', 'Error durante la operación');
                        console.log(result);
                    }
                },
                function OnError(response) {
                    jError('Lo sentimos! Ocurrió un error al intentar eliminar el registro.', 'Error durante la operación');
                    console.log(response.status + " " + response.statusText);
                });
        }
    });
}