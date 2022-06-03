
function initUI() {
    $('#btnEntrar').on('click',
        function () {
            u = $('#txtEmail').val();
            p = $('#txtPassword').val()

            if (u === '' || p === '') {
                $('#frmU').addClass('has-danger'); $('#txtEmail').addClass('form-control-danger'); $('#txtPassword').addClass('form-control-danger');
                //$('.form-control-feedback').text('Ingrese todos los campos.'); $('.form-control-feedback').show();
                $('#alrtEC').show();
                $('#pEC').text("Ingrese todos los campos");

                return;
            }
            autenticar(u, p);
        }
     );

}

initUI();

function customErrClient(codError, pvdr) {
    if (codError === 'auth/account-exists-with-different-credential') {
        if (pvdr==='facebook.com')
            return { code: codError, nivel: 1, msg: 'El correo electrónico de tu red social ya esta registrado en este sistema. Intenta ingresar a través de correo electrónico o con otra red social' };
        else if (true) 
            return { code: codError, msg: 'otro' };
            
    } else if (codError === 'auth/cancelled-popup-request') {
        return { code: codError, nivel: 1, msg: 'Solo abre una venta de autenticación con red social.' };
    } else if (codError === 'auth/popup-closed-by-user') {
        return { code: codError, nivel: 1, msg: 'Debes autenticarte con tu red social para registrarte e ingresar a la encuesta.' };
    } else if (codError === 'auth/auth-domain-config-required') {
        return { code: codError, nivel: 2, msg: 'El sistema no esta configurado para autenticación con redes sociales. Contacte a su administrador.' };
    } else if (codError === 'auth/popup-blocked') {
        return { code: codError, nivel: 2, msg: 'Debes permitir mostrar ventanas ememrgentes en este sitio para  registrarte/ingresar con redes sociales.' };
    } else if (codError === 'auth/unauthorized-domain') {
        return { code: codError, nivel: 2, msg: 'El sistema no esta autorizado para autenticación con redes sociales. Contacte a su administrador.' };
    } else if (codError === 'auth/sistema') {
        return { code: codError, nivel: 2, msg: 'El sistema no puede atenderte. Contacta al administrador.' };
    } else if (codError === 'auth/email-already-in-use') {
        return { code: codError, nivel: 3, msg: 'El correo electrónico ya esta en uso. Intente con otro.' };
    } else if (codError === 'auth/invalid-email') {
        return { code: codError, nivel: 1, msg: 'Formato de correo electrónico incorrecto.' };
    } else if (codError === 'auth/weak-password') {
        return { code: codError, nivel: 1, msg: 'Contraseña muy simple. Utiliza letras y números. Mínimo 6 caracteres.' };
    }
}

function hideMesh() {
    console.log('ocultar');
    $('#alrtEC').addClass('invisible');
}

function cleanStyleUser() {
    $('#frmU').removeClass('has-danger'); $('#txtEmail').removeClass('form-control-danger'); $('#txtPassword').removeClass('form-control-danger');
    $('.form-control-feedback').hide();
}

function autenticar(user, pass) {

    WEB.webservices.wsAutenticacionSesion.autenticar(user, pass,
         function (r) {
             if (r) {
                 //AQUI SE DEBE MANDAR LLAMAR LA PAGINA DE INICIO DE ADMINISTRACION 
                 console.log("SUCCEED");
                 window.location.href = "../admin/Default.aspx";
             } else {
                 console.log("NOT VALID USER OR PWD");
                 console.log(r);
                 $('#frmU').addClass('has-danger'); $('#txtEmail').addClass('form-control-danger'); $('#txtPassword').addClass('form-control-danger');

                 //$('.form-control-feedback').text('Usuario o contraseña incorrecto. ¡Verifique!'); $('.form-control-feedback').show();
                 $('#alrtEC').show();
                 $('#pEC').text("Usuario o contraseña incorrecto. ¡Verifique!");
             }
         },
         function (e) {
             console.log(e);

             eCustom = customErrClient('auth/sistema', 'sistema');
             $('#alrtEC').show();
             if (eCustom.nivel == 2) {
                 $('#alrtEC').removeClass('invisible');
                 $('#alrtEC').removeClass('alert-warning');
                 $('#alrtEC').addClass('alert-danger');
             } else {
                 console.log("Entro al else del error del sistema.");
             }
             $('#pEC').text(eCustom.msg);
         }
       );
}