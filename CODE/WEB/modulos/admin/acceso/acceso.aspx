<%@ Page Title="" Language="C#" AutoEventWireup="true" CodeBehind="acceso.aspx.cs" Inherits="WEB.modulos.admin.acceso.acceso" %>

<head>
    <title></title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link rel="icon" href="<%= ResolveClientUrl("~/imgs/site-icon.png") %>" type="image/x-icon">
    <link href="<%= ResolveClientUrl("~/MasterPageAdmin.css") %>" rel="stylesheet" type="text/css" />
    <link href="<%= ResolveClientUrl("~/Content/bootstrap.min.css") %>" rel="stylesheet" type="text/css" />    
    <script src="<%= ResolveClientUrl("~/Scripts/jquery-1.12.4.min.js") %>" type="text/javascript"></script>
    <script src="<%= ResolveClientUrl("~/Scripts/bootstrap.min.js") %>" type="text/javascript"></script>

    <link href="https://fonts.googleapis.com/css?family=Montserrat" rel="stylesheet" type="text/css">
</head>

<body>
    <form id="form1" runat="server" >
        <asp:ScriptManager ID="ScriptManager1" runat="server">
            <Services>
                <asp:ServiceReference Path="~/webservices/wsAccesoAdmin.asmx" />
            </Services>
        </asp:ScriptManager>
    </form>
     <div id="Header">            
        <div class="banner-plataforma">
            <div class="titulo-plataforma">PLATAFORMA DE TRAYECTORIA ACADÉMICA</div>
        </div>
        <div class="subtitulo-plataforma">
            <span>TECNOLÓGICO NACIONAL DE MÉXICO - Instituto Tecnológico Superior del Sur de Guanajuato</span>
        </div>
    </div>
    <br />
    <div id="formularioAcceso" class="container-fluid ">
        <!-- Content here -->
        <div class="row text-center">
            <div class="col-sm-8 col-sm-offset-2 col-xs-10 col-xs-offset-1">
                <form class="form-signin card-blocks">
                    <h2 class="form-signin-heading">Ingreso Administrativo</h2>
                    <div id="frmU" class="form-group">
                        <label for="txtUser" class="sr-only">Usuario</label>
                        <input type="text" id="txtUser" class="form-control" placeholder="Usuario" required="required" autofocus="autofocus"/>
                        <label for="txtPassword" class="sr-only">Contraseña</label>
                        <input type="password" id="txtPassword" class="form-control" placeholder="Contraseña"  required="required"/>
                        <div class="form-control-feedback" style="display:none;" >Debes ingresar todos los campos</div>
                    </div>
                    <br />
                    <button id="btnEntrar" class="btn btn-lg btn-primary btn-block" type="button" >Entrar</button>
                    <br/>
                    <div id="mensaje" class="alert alert-danger collapse" role="alert">
                        <strong>¡Lo sentimos!</strong>  
                        <p id="mensaje_texto"></p>
                    </div>
                 </form>                
            </div>
        </div> 
    </div>

    <div id="Footer" class="container-fluid text-center">
        <p><a href="http://www.itsur.edu.mx/" target="_blank" style="color:navajowhite" >Instituto Tecnológico Superior del Sur de Guanajuato </a></p>

        <a id="ToTopBtn" class="btn btn-danger rounded-circle grow" href="#Header" title="To Top">
            <strong style="font-size:1.5em;">^</strong>
        </a>
    </div>

    
    <div id="accesoExitoso" style="display:none;">
        <div style="display: flex; flex-direction: column; align-items: center;">
            <h1 class="loading" style="color:forestgreen">¡Autenticación Exitosa!</h1>
            <h4>Espera mientras tus datos son cargados</h4>
        </div>
    </div>
             
    <script>
        function initUI() {

            $("#btnEntrar").click(function (e) {
                e.preventDefault();
                $("#btnEntrar").attr("disabled", true);

                var user = $("#txtUser").val();
                var password = $("#txtPassword").val();

                WEB.webservices.wsAccesoAdmin.autenticar(user, password, onSuccess, onError);
            });

            $('#txtUser').keypress(function (e) {
                var key = e.which;
                if (key == 13)  // the enter key code
                {
                    $('#txtPassword').focus();
                    return false;
                }
            });
            $('#txtPassword').keypress(function (e) {
                var key = e.which;
                if (key == 13 && $('#btnEntrar').is(':enabled'))  // the enter key code
                {
                    $('#btnEntrar').click();
                    return false;
                }
            });

        }

        function onSuccess(result) {
            if (result) {
                $("#formularioAcceso").hide(1000);
                $("#accesoExitoso").show();
                //AQUI SE DEBE MANDAR LLAMAR LA PAGINA DE INICIO 
                setTimeout(function () { //espera 3 segundos para que se lea el mensaje de acceso exitoso.
                    window.location.replace("/modulos/admin/default.aspx");
                }, 3000);
                
            } else {
                $('#txtUser').focus();
                $("#mensaje_texto").text('El usuario o el password no coinciden.');
                $("#mensaje").show("fast");
                setTimeout(function () { //espera 3 segundos para que se lea el mensaje
                    $("#mensaje").slideUp();
                    $("#btnEntrar").attr("disabled", false);
                }, 3000);                
            }
        }

        function onError(e) {
            $('#txtUser').focus();
            $("#mensaje_texto").text('Se ha presentado un error al realizar la operación, ¡Comunícate con el personal de apoyo!');
            $("#mensaje").show("fast");
            setTimeout(function () { //espera 6 segundos para que se lea el mensaje
                $("#mensaje").slideUp();
                $("#btnEntrar").attr("disabled", false);
            }, 6000);

        }

        initUI();
    </script>
    <style>
        .loading:after {
            content: ' .';
            animation: dots 3s steps(1, end) infinite;
        }
        @keyframes dots {
            0%, 12.5% {
                opacity: 0;
            }
            25% {
                opacity: 1;
            }
            50% {
                text-shadow: .5em 0;
            }
            75% {
                text-shadow: .5em 0, 1em 0;
            }
                
        }
    </style>
</body>
