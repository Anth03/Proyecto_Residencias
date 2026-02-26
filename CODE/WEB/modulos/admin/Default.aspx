<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPageAdmin.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WEB.modulos.admin.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="CPH_HEAD" runat="server">

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="CPH_BODY" runat="server">

    <div id="opciones" class="container-fluid text-center bg-grey" style="background:none;">
        <h2><strong>BIENVENIDO</strong></h2>

        <div class="alert alert-success">
            <strong><%= Session[WEB.SessionVariables.UsuarioAutenticado]%></strong> Mediante esta plataforma podrás acceder a lo(s) siguiente(s) módulo(s):
        </div>

        <div id="accesoAdministrarUsuarios" runat="server" class="row text-center">
            <div class="col-sm-2"></div>
            <div class="col-sm-4">
                <div  class="thumbnail">
                    <a href="usuarios/usuarios.aspx">
                    <img src="<%= ResolveClientUrl("~/imgs/arbol-usuarios.png")%>" alt="Administrar Usuarios" style="max-width:150px;">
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
                    <img src="<%= ResolveClientUrl("~/imgs/base-datos.png")%>" alt="Importar desde SICE" style="max-width:150px; max-height:150px;">
                    <h4><strong>Importar desde SICE</strong></h4>
                    <div class="alert alert-info">
                         Módulo que permite Importar la base de datos del SICE.
                    </div>
                    </a>
                </div>
            </div>
        </div>

        <div class="row text-center">
            <div class="col-sm-2"></div>
            <div class="col-sm-4">
                <div id="Div2" runat="server" class="thumbnail">
                    <a href="../trayindividual/trayectoriaindividual.aspx">
                    <img src="<%= ResolveClientUrl("~/imgs/documento.png")%>" alt="Trayectoria Individual" style="max-width:150px;">
                    <h4><strong>Trayectoria Individual</strong></h4>
                    <div class="alert alert-info">
                        Módulo que permite revisar la trayectoria individual de un alumno especifico.
                    </div>
                    </a>
                </div>
            </div>
            <div class="col-sm-4">
                <div id="Div3" runat="server" class="thumbnail" >

                    <a href="../trayGeneracional/trayectoriaGeneracional.aspx">
                    <img src="<%= ResolveClientUrl("~/imgs/documentos.png")%>" alt="Trayectoria Generacional" style="max-width:150px;">
                    <h4><strong>Trayectoria Generacional</strong></h4>
                    <div class="alert alert-info">
                         Módulo que permite revisar la trayectoria generacional por carrera.
                    </div>
                    </a>
                </div>
            </div>
        </div>

        <div class="row text-center">
            <div class="col-sm-2"></div>
            <div class="col-sm-4">
                <div class="thumbnail">
                    <a href="residentes/residentes.aspx">
                    <img src="<%= ResolveClientUrl("~/imgs/documentos.png")%>" alt="Residentes Profesionales" style="max-width:150px;">
                    <h4><strong>Residentes Profesionales</strong></h4>
                    <div class="alert alert-info">
                        Módulo que permite consultar alumnos en proceso de residencias y egresados.
                    </div>
                    </a>
                </div>
            </div>
            <div class="col-sm-6"></div>
        </div>

    </div>

</asp:Content>
