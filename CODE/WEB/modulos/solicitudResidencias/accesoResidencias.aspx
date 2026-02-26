<%@ Page Title="" Language="C#" AutoEventWireup="true" CodeBehind="accesoResidencias.aspx.cs" Inherits="WEB.modulos.solicitudResidencias.accesoResidencias" %>

<head>
    <title>Acceso - Solicitud de Residencias</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link rel="icon" href="<%= ResolveClientUrl("~/imgs/site-icon.png") %>" type="image/x-icon">
    <link href="<%= ResolveClientUrl("~/Content/bootstrap.min.css") %>" rel="stylesheet" type="text/css" />
    <script src="<%= ResolveClientUrl("~/Scripts/jquery-1.12.4.min.js") %>" type="text/javascript"></script>
    <script src="<%= ResolveClientUrl("~/Scripts/bootstrap.min.js") %>" type="text/javascript"></script>

    <link href="https://fonts.googleapis.com/css?family=Montserrat" rel="stylesheet" type="text/css">

    <style>
        body {
            padding-bottom: 100px;
            padding-top: 0px;
            font-family: Montserrat, sans-serif;
            background-color: #f5f5f5;
        }

        #Header {
            position: relative;
            padding-top: 10px;
            top: 0px;
            left: 0px;
            width: 100%;
            background-color: #1B427A;
            color: #ffffff;
            text-align: center;
            padding-bottom: 15px;
        }

        #Header h1 {
            font-size: 2em;
            margin: 10px 0 5px 0;
        }

        #Header p {
            font-size: 1.2em;
            margin: 0;
        }

        #Footer {
            margin: 0;
            padding: 3px 0;
            position: fixed;
            bottom: 0px;
            left: 0px;
            width: 100%;
            background-color: #00559B;
            z-index: 1000000;
            text-align: center;
        }

        .card-acceso {
            max-width: 500px;
            margin: 60px auto;
            background: white;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.15);
            overflow: hidden;
        }

        .card-acceso-header {
            background-color: #1B427A;
            color: white;
            padding: 25px;
            text-align: center;
        }

        .card-acceso-header h2 {
            margin: 0 0 5px 0;
            font-size: 1.4em;
        }

        .card-acceso-header p {
            margin: 0;
            font-size: 0.9em;
            opacity: 0.85;
        }

        .card-acceso-body {
            padding: 30px;
        }

        .card-acceso-body label {
            font-weight: bold;
            color: #1B427A;
            margin-bottom: 8px;
            display: block;
        }

        .card-acceso-body .form-control {
            padding: 12px;
            font-size: 14pt;
            border: 2px solid #ddd;
            border-radius: 4px;
        }

        .card-acceso-body .form-control:focus {
            border-color: #1B427A;
            box-shadow: 0 0 5px rgba(27, 66, 122, 0.3);
        }

        .btn-acceso {
            background-color: #1B427A;
            color: white;
            padding: 14px;
            border: none;
            border-radius: 4px;
            font-weight: bold;
            font-size: 13pt;
            cursor: pointer;
            width: 100%;
            transition: background-color 0.3s;
            margin-top: 15px;
        }

        .btn-acceso:hover {
            background-color: #142d52;
            color: white;
        }

        .btn-acceso:disabled {
            background-color: #999;
            cursor: not-allowed;
        }

        .mensaje-resultado {
            margin-top: 20px;
            padding: 12px;
            border-radius: 4px;
            display: none;
            font-size: 11pt;
        }

        .mensaje-exito {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .mensaje-error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        .link-volver {
            text-align: center;
            margin-top: 20px;
        }

        .link-volver a {
            color: #1B427A;
            font-size: 11pt;
        }

        .loading:after {
            content: ' .';
            animation: dots 3s steps(1, end) infinite;
        }

        @keyframes dots {
            0%, 12.5% { opacity: 0; }
            25% { opacity: 1; }
            50% { text-shadow: .5em 0; }
            75% { text-shadow: .5em 0, 1em 0; }
        }
    </style>
</head>

<body>
    <div id="Header">
        <h1>SOLICITUD DE RESIDENCIAS PROFESIONALES</h1>
        <p>Instituto Tecnologico Superior del Sur de Guanajuato</p>
    </div>

    <div id="formularioAcceso">
        <div class="card-acceso">
            <div class="card-acceso-header">
                <h2><span class="glyphicon glyphicon-education"></span> Acceso para Alumnos</h2>
                <p>Ingresa tu numero de control para verificar tu elegibilidad</p>
            </div>
            <div class="card-acceso-body">
                <label for="txtNoControl">No. de Control</label>
                <input type="text" id="txtNoControl" class="form-control" placeholder="Ej. S21120103" required autofocus />

                <button id="btnVerificar" class="btn btn-acceso" type="button" onclick="verificarAlumno()">
                    <span class="glyphicon glyphicon-log-in"></span> VERIFICAR Y ACCEDER
                </button>

                <div id="mensajeResultado" class="mensaje-resultado"></div>

                <div class="link-volver">
                    <a href="<%= ResolveClientUrl("~/Default.aspx") %>">
                        <span class="glyphicon glyphicon-arrow-left"></span> Volver al inicio
                    </a>
                </div>
            </div>
        </div>
    </div>

    <div id="accesoExitoso" style="display:none;">
        <div style="display: flex; flex-direction: column; align-items: center; margin-top: 100px;">
            <h1 class="loading" style="color:forestgreen">Verificacion Exitosa!</h1>
            <h4 style="color: #666;">Espera mientras se carga tu formulario de solicitud</h4>
        </div>
    </div>

    <div id="Footer">
        <p><a href="http://www.itsur.edu.mx/" target="_blank" style="color:white; font-size:12px;">Instituto Tecnologico Superior del Sur de Guanajuato</a></p>
    </div>

    <script>
        // Permitir Enter para verificar
        $('#txtNoControl').on('keypress', function (e) {
            if (e.which === 13) {
                e.preventDefault();
                verificarAlumno();
            }
        });

        function verificarAlumno() {
            var noControl = $('#txtNoControl').val().trim();

            if (noControl === '') {
                mostrarMensaje("Por favor ingresa tu numero de control.", "error");
                $('#txtNoControl').focus();
                return;
            }

            // Deshabilitar boton
            $('#btnVerificar').prop('disabled', true).html('<span class="glyphicon glyphicon-refresh"></span> Verificando...');
            $('#mensajeResultado').hide();

            $.ajax({
                type: "POST",
                url: "../../webservices/wsSolicitudResidencias.asmx/ValidarAccesoAlumno",
                data: JSON.stringify({ noControl: noControl }),
                contentType: "application/json; charset=utf-8",
                dataType: "json",
                success: function (response) {
                    var resultado = JSON.parse(response.d);

                    if (resultado.success) {
                        mostrarMensaje("Alumno verificado: " + resultado.nombre + " — Semestre " + resultado.semestre + "°", "exito");

                        // Mostrar pantalla de exito y redirigir
                        setTimeout(function () {
                            $("#formularioAcceso").hide(800);
                            $("#accesoExitoso").show();
                            setTimeout(function () {
                                window.location.replace("solicitudResidencias.aspx");
                            }, 2000);
                        }, 1000);
                    } else {
                        mostrarMensaje(resultado.mensaje, "error");
                        $('#btnVerificar').prop('disabled', false).html('<span class="glyphicon glyphicon-log-in"></span> VERIFICAR Y ACCEDER');
                    }
                },
                error: function (xhr, status, error) {
                    mostrarMensaje("Error al conectar con el servidor. Intenta de nuevo.", "error");
                    $('#btnVerificar').prop('disabled', false).html('<span class="glyphicon glyphicon-log-in"></span> VERIFICAR Y ACCEDER');
                    console.error("Error:", error);
                }
            });
        }

        function mostrarMensaje(texto, tipo) {
            var $msg = $('#mensajeResultado');
            $msg.removeClass('mensaje-exito mensaje-error');
            $msg.addClass(tipo === "exito" ? 'mensaje-exito' : 'mensaje-error');
            $msg.html(texto).show();
        }
    </script>
</body>
