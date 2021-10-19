$(document).ready(function () {
    configurarUI();
});

function configurarUI() {

    $('[data-toggle="tooltip"]').tooltip();

    $("#btnGuardar").click(function (e) {
        $(".form-control").removeClass('is-valid').removeClass('is-invalid');

        var validado = true
        e.preventDefault();

        /*
        if ($("#txtPassword").val().trim().length >= 8 && $("#txtNomTutorGto").val().trim().length <= 15) {
            $("#txtPassword").addClass("is-valid");
        } else {
            validado = false;
            $("#txtPassword").addClass("is-invalid");
        }

        if ($("#txtEmail").val().trim().length >= 3 && $("#txtEmail").val().trim().length <= 200 && validateEmail($("#txtEmail").val())) {
            $("#txtEmail").addClass("is-valid");
        } else {
            validado = false;
            $("#txtEmail").addClass("is-invalid");
        }
        */

        if(validado)
        {
            WEB.webservices.wsUsuarios.registrar(llenarModelo(), onSuccess, onError);
        }
    });

}

function validateEmail(email) {
    var re = /^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$/;
    return re.test(email);
}

function llenarModelo() {
    var usuario = {};
    usuario.username = $("#txtEmail").val();
    usuario.Password = $("#txtPassword").val();
    usuario.Rol = 1;
    return JSON.stringify(usuario);
}

function onSuccess(result) {
    // console.log("resultado ok");
    // console.log(result);
    alert("Tutor registrado exitosamente. \n Se ha enviado un mensaje a tu correo electrónico con la información de acceso.");
    window.location.href = "../admin/default.aspx";
}

function onError(e) {
    $("#mensaje").text("Se ha presentado un error al realizar la operación");
    $("#mensaje").show();
    alert("Se ha presentado un error al realizar la operación");
}