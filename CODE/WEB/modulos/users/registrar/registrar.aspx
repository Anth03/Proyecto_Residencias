<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPageUsers.Master" AutoEventWireup="true" CodeBehind="registrar.aspx.cs" Inherits="WEB.modulos.usuario.registrar.WebForm1" %>

<asp:Content ID="Content3" ContentPlaceHolderID="CPH_HEAD" runat="server">

    <style type="text/css">
        .col-form-label{
        	font-weight: bold;
        }
        .card{
        	margin-top:1rem;
        	margin-bottom:1rem;
        }
        .numero{
        	background: #FFC107;
        	color: #000;
        	padding: .5em .9em;
        }
    </style>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="CPH_BODY" runat="server">

    <form id="frmRegistro" method="post" role="form" runat="server">
        <asp:ScriptManager ID="sm1" runat="server">
            <Services>
                <asp:ServiceReference Path="~/webservices/wsUsuarios.asmx"/>
            </Services>
        </asp:ScriptManager>
        
        <div  class="container-fluid text-center">

            <h2>Registrate como nuevo usuario</h2>

	        <div style="max-width:400px; margin:auto;">
			    <div class="form-group">
				    <label for="txtEmail">Email</label>
				    <input type="email" class="form-control" id="txtEmail" placeholder="Email" autocomplete="username email">
			    </div>
			    <div class="form-group">
			        <label for="txtPassword">Password</label>
			        <input type="password" class="form-control" id="txtPassword" placeholder="Password" autocomplete="current-password">
                </div>
            </div>  
                             
            <div>
	            <div>
	                <button id="btnGuardar" type="button" class="btn btn-success btn-lg ml-auto mr-auto"> Guardar</button>
	            </div>	                    
            </div>
        </div>
    </form>

<script src="registrar.js"></script>   
</asp:Content>