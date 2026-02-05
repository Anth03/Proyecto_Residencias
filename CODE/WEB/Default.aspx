<%@ Page Title="" Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WEB.Default" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>PLATAFORMA DE TRAYECTORIA ACADÉMICA</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="icon" href="<%= ResolveClientUrl("~/imgs/site-icon.png") %>" type="image/x-icon">

    <link href="<%= ResolveClientUrl("~/Content/bootstrap.min.css") %>" rel="stylesheet" type="text/css" />    
    <script src="<%= ResolveClientUrl("~/Scripts/jquery-1.12.4.min.js") %>" type="text/javascript"></script>
    <script src="<%= ResolveClientUrl("~/Scripts/bootstrap.min.js") %>" type="text/javascript"></script>

    <link href="https://fonts.googleapis.com/css?family=Montserrat" rel="stylesheet" type="text/css">
    <link href="https://fonts.googleapis.com/css?family=Lato" rel="stylesheet" type="text/css">

    <style>
        body, html { /*html, height & marging is for parallax effect*/
            height: 100%; 
            margin: 0; 
            font: 400 15px Lato, sans-serif;
            color: #818181;  
        }

        /*-----This block is for parallax effect-----*/
        .bgimg-1, .bgimg-2 {
            position: relative;
            background-attachment: fixed;
            background-position: center;
            background-repeat: no-repeat;
            background-size: cover;
        }
        .bgimg-1 {
            background-image: url("imgs/parallax-effect/Edificio-GOD.jpg");
            min-height: 400px;
        }
        .bgimg-2 {
            background-image: url("imgs/parallax-effect/img_parallax2.jpg");
            min-height: 300px;
        }
        /* Turn off parallax scrolling for tablets and phones */
        @media only screen and (max-device-width: 1024px) {
            .bgimg-1, .bgimg-2 {
                background-attachment: scroll;
            }
        }
        /*-----parallax effect block ends-----*/

        .jumbotron {
            font-family: Montserrat, sans-serif;
            background-color: #1B427A; /* Blue */
            color: #ffffff;
            padding-bottom:0em;
            margin-bottom:0em;
        }
        .jumbotron h1{
                font-size: 2em;
         }
        .jumbotron p{
                font-size: 1.2em;
         }
    
        .container-fluid {
            padding-top:60px;
        }

        .navbar {
            font-family: Montserrat, sans-serif;
            margin-bottom: 0;
            background-color: #1B427A;
            z-index: 9999;
            border: 0;
            font-size: 12px !important;
            line-height: 1.42857143 !important;
            letter-spacing: 4px;
            border-radius: 0;
        }

        .navbar li a, .navbar .navbar-brand {
            color: #fff !important;
        }

        .navbar-nav li a:hover, .navbar-nav li.active a {
            color: #1B427A !important;
            background-color: #fff !important;
        }

        .navbar-default .navbar-toggle {
            border-color: transparent;
            color: #fff !important;
        }

        /* Add background color to the footer */
        footer {
            background-color: #1B427A;
            color: white;
            padding: 32px;
        }
        </style>

    <script>
        $(document).ready(function(){
            //************************************************************************
            // Important script to Add smooth scrolling to all links in navbar + footer link
            //------------------------------------------------------------------------
            $(".navbar a, footer a[href='#defaultPage']").on('click', function(event) {

            // Make sure this.hash has a value before overriding default behavior
            if (this.hash !== "") {

            // Prevent default anchor click behavior
            event.preventDefault();

            // Store hash
            var hash = this.hash;

            // Using jQuery's animate() method to add smooth page scroll
            // The optional number (900) specifies the number of milliseconds it takes to scroll to the specified area
            $('html, body').animate({
                scrollTop: $(hash).offset().top
            }, 900, function(){

                // Add hash (#) to URL when done scrolling (default click behavior)
                window.location.hash = hash;
                });
            } // End if
            });
            //************************************************************************
        })
    </script> 

</head>

<body id="defaultPage" data-spy="scroll" data-target=".navbar" data-offset="60">


    <nav class="navbar navbar-default navbar-fixed-top">
        <div class="container">
            <div class="navbar-header">
                <button type="button" class="navbar-toggle" data-toggle="collapse" data-target="#myNavbar">
                <span class="icon-bar"></span>
                <span class="icon-bar"></span>
                <span class="icon-bar"></span>
                </button>
            </div>
            <ul class="nav navbar-nav navbar-left">
                <li>
                    <img src="<%= ResolveClientUrl("~/imgs/logo-itsur.png")%>" alt="Logo Itsur" style="max-width:75px;" />
                </li>
            </ul>

            <div class="collapse navbar-collapse" id="myNavbar">
                <ul class="nav navbar-nav navbar-right">
                    <li><a href="#inicio">INICIO</a></li>
                    <%-- <li><a href="#opciones">SECCION 1</a></li>
                    <%--<li><a href="#preguntasfrecuentes">SECCION 2</a></li>--%>
                </ul>
            </div>
        </div>
    </nav>

    <div id="inicio" class="jumbotron text-center">
      <h1 id="titulo">PLATAFORMA DE TRAYECTORIA ACADÉMICA</h1>
    </div>

    <!--Imagen 1 Para el efecto parallax-->
    <div class="bgimg-1">

        <div  class="container-fluid text-center" style="background:none; padding-top:20px;">
            <span class="border" style="font-size:24pt; letter-spacing:3px; color:#1B427A;"><strong>¡Bienvenido a la plataforma!</strong></span><br /><br />
            <span style="font-size:14pt; color:#666666;">Selecciona el módulo que deseas acceder</span><br /><br />
            <div class="row text-center">
                <div class="col-sm-6 col-md-5 "></div>
                <div class="col-sm-12 col-md-2 " style="margin-bottom: 20px;">
                    <div class="thumbnail" style="background-color:whitesmoke;">
                    <a href="modulos/admin/acceso/acceso.aspx" style="color: #1B427A">
                        <h2><strong>Ingresar</strong></h2>
                        <h3>Acceso a la plataforma</h3>
                    </a>
                    </div>
                </div>
                <div class="col-sm-12 col-md-2 " style="margin-bottom: 20px;">
                    <div class="thumbnail" style="background-color:whitesmoke;">
                    <a href="modulos/solicitudResidencias/solicitudResidencias.aspx" style="color: #1B427A">
                        <h2><strong>Solicitudes</strong></h2>
                        <h3>Solicitud de Residencias</h3>
                    </a>
                    </div>
                </div>
                <div class="col-sm-6 col-md-5"></div>
            </div>
        </div>
    </div>

    <%-- 
    <div id="opciones" class="container-fluid text-center bg-grey" style="background:none;">
        <h2><strong>SECCION 1</strong></h2>
        <div class="row text-center">

        <div class="col-lg-2"></div>

        <div class="col-sm-4 col-lg-2">
          <div class="thumbnail" style="background-color:whitesmoke;">
                <h3><strong>Link a otro recurso 1</strong></h3>
                <h4>Descripción general del recurso que se visitará.</h4>
          </div>
        </div>
        <div class="col-lg-1"></div>
        <div class="col-sm-4 col-lg-2">
          <div class="thumbnail">
                <h3><strong>Link a otro recurso 2</strong></h3>
                <h4>Descripción general del recurso que se visitará.</h4>
          </div>
        </div>
        <div class="col-lg-1"></div>
        <div class="col-sm-4 col-lg-2">
          <div class="thumbnail">
                <h3><strong>Link a otro recurso 3</strong></h3>
                <h4>Descripción general del recurso que se visitará.</h4>
          </div>
        </div>
        <div class="col-lg-2""></div>
       </div>
    </div> --%>

    <!--Imagen 2 Para el efecto parallax-->
    <div class="bgimg-1"></div>

    
    <!--SECCION 2-->
    <%--<div id="preguntasfrecuentes" class="container-fluid text-center">

        <div class="col-sm-2 col-md-3 "></div>
        <div class="col-sm-4 col-md-3 ">
            <div class="thumbnail">
                <h2>Preguntas Frecuentes</h2>
                <h3><strong>¿Tienes alguna duda?</strong> Aquí podrías resolverla</h3>
            </div>
        </div>
        <div class="col-sm-4 col-md-3 ">
            <div class="thumbnail">
                <h2>Materiales de Difusión</h2>
                <h3><strong>Descarga</strong> los maeriales de difusión oficiales.</h3>
            </div>
        </div>
        <div class="col-sm-2 col-md-3"></div>
    </div> --%>

    <footer class="container-fluid text-center">
        <a href="#defaultPage" title="To Top" class="btn btn-danger rounded-circle grow"">
            <strong style="font-size:1.5em;">^</strong>
        </a>

        <p
            style="font-size:12pt;
            margin-bottom: 0px;">
            Plataforma Trayectoria Académica</p>

         <%--<p
            style="font-size:11pt;
            margin-bottom: 0px;">
            Tels. XXXXX <a href="mailto:a@dominio" target="_blank">a@dominio</a></p>--%>

         <p
            style="font-size:10pt;
            margin-bottom: 0px;">
            <a href="http://www.itsur.edu.mx/" style="color:white">Instituto Tecnológico Superior del Sur de Guanajuato</a></p>
    </footer> 
</body>
</html>
