
//Esta lista podría popularse desde una tabla de roles en el futuro
var listaRoles = [{ "id": 1, "nombre": "ADMINISTRADOR" }, { "id": 2, "nombre": "ADMINISTRATIVO" }, { "id": 3, "nombre": "DIRECCIÓN ACADÉMICA" }, { "id": 4, "nombre": "DOCENTE" },
                   { "id": 5, "nombre": "JEFATURA DE DIVISIÓN" }, { "id": 6, "nombre": "SUBDIRECCIÓN ACADÉMICA" }, { "id": 7, "nombre": "SUBDIRECCIÓN DE POSGRADO" }];

//Variables de inicio
var id = $('#txtId').val(),
    ok = "is-valid",
    err = "is-invalid";

$(document).ready(function () {
    configurarUI();
    if (id > 0) {
        WEB.webservices.wsUsuarios.getUno(id, cargarInfo, onError);
    } else {
        $('#btnGuardar').attr('disabled', true);
    }
});

function cargarInfo(result) {
    if (result.length > 0) {
        var obj = JSON.parse(result);
        $("#txtUsername").val(obj.Username);
        $("#txtPassword").val(obj.Password);
        $("#txtConfirmPassword").val(obj.Password);
        $("#cboRol").val(obj.Rol);
        $("#frm").data('bootstrapValidator').validate();
    }
}

function configurarUI() {

    /*Paso 1. Configurar validaciones*/

    $('#frm').bootstrapValidator({
        framework: 'bootstrap',
        excluded: [':disabled', ':hidden'],
        message: 'Valor inválido',
        feedbackIcons: {
            valid: 'glyphicon glyphicon-ok',
            invalid: 'glyphicon glyphicon-remove',
            validating: 'glyphicon glyphicon-refresh'
        },
        fields: {
            txtUsername: {
                validators: {
                    notEmpty: {
                        message: 'Es necesario proporcionar el nombre del usuario'
                    },
                    stringLength: {
                        message: 'Por favor introduzca de 2 a 40 caracteres',
                        max: 40,
                        min: 2,
                        trim: true
                    }
                }
            },
            txtPassword: {
                validators: {
                    notEmpty: {
                        message: 'Es necesario proporcionar un password'
                    },
                    stringLength: {
                        message: 'Por favor introduzca de 4 a 20 caracteres',
                        max: 20,
                        min: 4,
                        trim: true
                    },
                    identical: {
                        field: 'txtConfirmPassword',
                        message: 'Las contraseñas no coinciden'
                    }
                }
            },
            txtConfirmPassword: {
                validators: {
                    identical: {
                        field: 'txtPassword',
                        message: 'Las contraseñas no coinciden'
                    }
                }
            },
            cboRol: {
                validators: {
                    callback: {
                        message: 'Seleccione un rol',
                        callback: function (value, validator, $field) {
                            // Debe tener uno de los roles de la lista de roles
                            var valorActual = $('#cboRol').val();
                            return (listaRoles.filter(rol => rol.nombre == valorActual).length > 0); //¿esta el valor actual en la lista de roles?
                        }
                    }
                }
            }
        }
    });

    /*Paso 2: Cargar combos*/

    var opciones = '<option value="0">--Elija un item--</option>';
    for (var i in listaRoles) { //se utiliza la lista de roles definida previamente
        opciones += '<option value="' + listaRoles[i].nombre +'">' + listaRoles[i].nombre + '</option>';
    }
    $("#cboRol").html(opciones);

    /*Paso 3: Configurar eventos*/

    $("#btnBack").click(function () {
        location.replace("usuarios.aspx");
    });

    $("#btnGuardar").click(function (e) {
        e.preventDefault();

        var $this = this;
        processing(this);

        try {

            if (id > 0)
                WEB.webservices.wsUsuarios.actualizar(llenarModelo(),
                    onSaveSuccess,
                    function (e) {
                        processing($("#btnGuardar")[0]);
                        onError();
                    });
            else
                WEB.webservices.wsUsuarios.insertar(llenarModelo(),
                    onSaveSuccess,
                    function (e) {
                        processing($("#btnGuardar")[0]);
                        onError();
                    });
        }
        catch (e) {
            processing($this);
            onError();
        } finally {

        }
    });

    //Deshabilitar el boton de guardar cuando se tenga un form invalido
    $('#frm').on('status.field.bv', function (e, data) { //Este evento se invoca cada que se cambia el contenido de un campo del form 
        var formIsValid = $('#frm').data('bootstrapValidator').isValid();
        $('#btnGuardar').attr('disabled', !formIsValid);
    });

    //Programar las secuencias de focus cuando el usuario presione ENTER
    $('#txtUsername').keypress(function (e) {
        if (e.which == 13) { $('#txtPassword').focus(); return false; } // the enter key code
    });
    $('#txtPassword').keypress(function (e) {
        if (e.which == 13) { $('#txtConfirmPassword').focus(); return false; } // the enter key code
    });
    $('#txtConfirmPassword').keypress(function (e) {
        if (e.which == 13) { $('#cboRol').focus(); return false; } // the enter key code
    });
    $('#cboRol').keypress(function (e) {
        if (e.which == 13) { $('#btnGuardar').focus(); return false; } // the enter key code
    });
}

function llenarModelo() {
    var pojo = {};
    pojo.Id = parseInt($("#txtId").val());
    pojo.Username = $("#txtUsername").val().trim();
    pojo.Password = $("#txtPassword").val().trim();
    pojo.Rol = $('#cboRol').val();

    return JSON.stringify(pojo);
}

function onSaveSuccess(data) {
    if (data) {
        jSuccess('Los datos han sido almacenados exitosamente.', 'Mensaje Informativo', function () {
            location.replace("usuarios.aspx");
        });
    } else {
        onError();
        processing($("#btnGuardar")[0]);
    }
}

function processing(btn) {
    var ini = $(btn).html();
    var dis = !$(btn).attr("disabled");
    $(btn).attr("disabled", dis).html($(btn).attr('data-loading-text')).attr('data-loading-text', ini);
}

function onError(e) {
    jError('Lo sentimos! Ocurrió un error al procesar los datos.', 'Error durante la operación');
}