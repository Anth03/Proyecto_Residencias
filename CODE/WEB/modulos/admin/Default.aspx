<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPageAdmin.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WEB.modulos.admin.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="CPH_HEAD" runat="server">

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="CPH_BODY" runat="server">

    <div id="opciones" class="container-fluid text-center bg-grey" style="background:none;">
        <h2><strong>BIENVENIDO</strong></h2>

        <div class="alert alert-success">
            <strong>Administrador!</strong> Mediante esta plataforma podrás acceder a lo(s) siguiente(s) módulo(s):
        </div>

        <div class="row text-center">
            <div class="col-sm-2"></div>
            <div class="col-sm-4">
                <div id="accesoAdministrarUsuarios" runat="server" class="thumbnail">
                    <a href="../admin/usuarios/usuarios.aspx">
                    <img src="<%= ResolveClientUrl("~/imgs/admin-usuarios.png")%>" alt="Administrar Usuarios" style="max-width:150px;">
                    <h4><strong>Administrar Usuarios</strong></h4>
                    <div class="alert alert-info">
                        Módulo que permite agregar y editar información de usuarios de la aplicación.
                    </div>
                    </a>
                </div>
            </div>
            <div class="col-sm-4">
                <div id="Div1" runat="server" class="thumbnail" >
    
                    <a href="../BDimport/bd_import.aspx">
                    <img src="<%= ResolveClientUrl("~/imgs/admin-usuarios.png")%>" alt="Importar desde SICE" style="max-width:150px;">
                    <h4><strong>Importar desde SICE</strong></h4>
                    <div class="alert alert-info">
                         Módulo que permite Importar la base de datos del SICE.
                    </div>
                    </a>
                </div>
            </div>
<%--            <div class="col-sm-4">
                <div id="accesoOtroModulo" runat="server" class="thumbnail" >
                    <a href="../nombreModulo/inicio.aspx">
                    <img src="<%= ResolveClientUrl("~/imgs/admin-usuarios.png")%>" alt="Otro módulo" style="max-width:150px;">
                    <h4><strong>Otro módulo</strong></h4>
                    <div class="alert alert-info">
                        Módulo que permite ...
                    </div>
                    </a>
                </div>
            </div>
            <div class="col-sm-2"></div>--%>
        </div>

        <div class="row text-center">
            <div class="col-sm-2"></div>
            <div class="col-sm-4">
                <div id="Div2" runat="server" class="thumbnail">
                    <a href="../trayindividual/trayectoriaindividual.aspx">
                    <img src="<%= ResolveClientUrl("~/imgs/admin-usuarios.png")%>" alt="Trayectoria Individual" style="max-width:150px;">
                    <h4><strong>Trayectoria Individual</strong></h4>
                    <div class="alert alert-info">
                        Módulo que permite revisar la trayectoria individual de un alumno especifico.
                    </div>
                    </a>
                </div>
            </div>
            <div class="col-sm-4">
                <div id="Div3" runat="server" class="thumbnail" >
    
                    <a href="../BDimport/bd_import.aspx">
                    <img src="<%= ResolveClientUrl("~/imgs/admin-usuarios.png")%>" alt="Trayectoria Generacional" style="max-width:150px;">
                    <h4><strong>Trayectoria Generacional</strong></h4>
                    <div class="alert alert-info">
                         Módulo que permite revisar la trayectoria generacional por carrera.
                    </div>
                    </a>
                </div>
            </div>
<%--            <div class="col-sm-4">
                <div id="accesoOtroModulo" runat="server" class="thumbnail" >
                    <a href="../nombreModulo/inicio.aspx">
                    <img src="<%= ResolveClientUrl("~/imgs/admin-usuarios.png")%>" alt="Otro módulo" style="max-width:150px;">
                    <h4><strong>Otro módulo</strong></h4>
                    <div class="alert alert-info">
                        Módulo que permite ...
                    </div>
                    </a>
                </div>
            </div>
            <div class="col-sm-2"></div>--%>
        </div>
        <h4>algo</h4>
        

    </div>

</asp:Content>
