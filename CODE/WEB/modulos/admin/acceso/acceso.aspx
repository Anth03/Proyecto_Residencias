<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="acceso.aspx.cs" Inherits="WEB.modulos.plataformaadmon.acceso" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server" >
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
    
    <link rel="icon" href="<%= ResolveClientUrl("~/imgs/sices-logo-original.min.svg") %>" type="image/x-icon"/>
    
    <title>Acceso Administrativo</title>
    <!-- Bootstrap -->
    <link href="<%= ResolveClientUrl("~/Content/bootstrap.min.css") %>" rel="stylesheet" type="text/css" />    
    <script src="<%= ResolveClientUrl("~/Scripts/jquery-1.12.4.min.js") %>" type="text/javascript"></script>
    <script src="<%= ResolveClientUrl("~/Scripts/bootstrap.min.js") %>" type="text/javascript"></script>

    <link href="acceso.css" rel="stylesheet" />

</head>
<body>
        
    <form id="form1" runat="server" >
        <asp:ScriptManager ID="ScriptManager1" runat="server">
            <Services>
                <asp:ServiceReference Path="~/webservices/wsAutenticacionSesion.asmx" />
            </Services>
        </asp:ScriptManager>
    </form>
    
    <div id="Header" class="jumbotron text-center">            
        <h1>Encabezado de la plataforma</h1>
    </div>

    <div class="container-fluid ">
        <!-- Content here -->
        <div class="row text-center">
            <div class="col-lg-4 col-lg-offset-4 col-md-6 col-md-offset-3 col-sm-8 col-sm-offset-2 col-xs-12">
                <form class="form-signin card-blocks">
                    <h2 class="form-signin-heading">Ingreso</h2>
                    <div id="frmU" class="form-group">
                        <label for="txtEmail" class="sr-only">Usuario</label>
                        <input type="text" id="txtEmail" class="form-control" placeholder="Usuario" oninput="cleanStyleUser();" required="required" autofocus="autofocus"/>
                        <label for="txtPassword" class="sr-only">Contraseña</label>
                        <input type="password" id="txtPassword" class="form-control" placeholder="Contraseña" oninput="cleanStyleUser();"  required="required"/>
                        <div class="form-control-feedback" style="display:none;" >Debes ingresar todos los campos</div>
                    </div>
                    <br />
                    <button id="btnEntrar" class="btn btn-lg btn-primary btn-block" type="button" >Entrar</button>
                    <br/>
                    <div id="alrtEC" class="alert alert-warning collapse" role="alert">
                        <strong>¡Lo sentimos!</strong>  
                        <p id="pEC"></p>
                    </div>
                 </form>                
            </div>
        </div> 
    </div>
    

    <div id="Footer" class="container-fluid text-center">
        <p
            style="color:#12C3DA;            
            font-family: Helvetica, sans-serif;
            font-size:9pt;
            margin-bottom: 0px;">
            Nombre de la Plataforma</p>

         <p
            style="color:#FFF;
            font-family: Helvetica, sans-serif;
            font-size:8pt;
            margin-bottom: 0px;">
            Reportar Incidencias a los Tels. ###### o al correo: x@dominio</p>

         <p
            style="color:#12C3DA;
            font-family: Helvetica, sans-serif;
            font-size:7pt;
            margin-bottom: 0px;">
            Nombre del Cliente</p>
    </div>           

    <script src="acceso.js"></script>
</body>
</html>
