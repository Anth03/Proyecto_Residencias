<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPageAdmin.Master" AutoEventWireup="true" CodeBehind="usuario.aspx.cs" Inherits="WEB.modulos.admin.usuarios.usuario" %>
<asp:Content ID="Content1" ContentPlaceHolderID="CPH_HEAD" runat="server">
    <link href="../../../Content/bootstrapValidator.min.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="CPH_BODY" runat="server">
        <div class="container mt-5 pt-3">

        <form id="frm" class="form-horizontal" role="form" runat="server">
                    
                <asp:ScriptManager ID="sm1" runat="server">
                    <Services>
                        <asp:ServiceReference Path="~/webservices/wsUsuarios.asmx" />
                    </Services>
                </asp:ScriptManager>

                <h3 class="text-center">Registro de Usuario</h3>
                    
                <div class="row">
	                    <button type="button" class="btn btn-success" id="btnGuardar" data-loading-text="<i class='glyphicon glyphicon-refresh'></i> Procesando"><i class="glyphicon glyphicon-floppy-disk"></i> Guardar</button>
	                    <button type="button" class="btn btn-secondary " id="btnBack"><i class="glyphicon glyphicon-arrow-left"></i> Regresar al listado</button>
                </div>
                <br />

                <div class="alert alert-warning alert-dismissible" role="alert">
                    <button type="button" class="close" data-dismiss="alert" aria-label="Cerrar"><span aria-hidden="true">&times;</span></button>
                    El <strong>asterisco (<span class="reqF1">*</span>)</strong> indica que el dato <strong>es requerido</strong>.
                </div>

                <input type="hidden" id="txtId" value="<%= Request["Id"]!=null?Request["Id"]:"0" %>" />
                    
		  		<div class="row">
			  		<div class="form-group col-lg-12 row">
						<label for="txtUsername" class="col-lg-2 control-label"><span class="reqF1">*</span> Username</label>
						<div class="col-lg-10">
							<input type="text" class="form-control" id="txtUsername" name="txtUsername" maxlength="45" placeholder="Nombre de usuario" autofocus="autofocus" />
						</div>
					</div>
				</div>

				<div class="row">
                    <div class="form-group col-lg-12 row">
                        <label class="col-lg-2 control-label"><span class="reqF1">*</span> Contraseña</label>
                        <div class="col-lg-10">
                            <input type="password" class="form-control" id="txtPassword" name="txtPassword" placeholder="Contraseña" maxlength="42"/>
                        </div>
                    </div>
				</div>

				<div class="row">
                    <div class="form-group col-lg-12 row">
                        <label class="col-lg-2 control-label">Confirmar contraseña</label>
                        <div class="col-lg-10">
                            <input type="password" class="form-control" id="txtConfirmPassword" name="txtConfirmPassword" />
                        </div>
                    </div>
				</div>

				<div class="row">
	                <div class="form-group col-lg-12 row">
                        <label class="col-lg-2 control-label" for="cboRol"><span class="reqF1">*</span> Rol</label>
                        <div class="col-lg-10">
                            <select class="form-control" id="cboRol" name="cboRol" data-placeholder="Elija un rol...">
                                <option value="0">--Elija un item--</option>
                            </select>
                        </div>
                    </div>
                </div>              
            </form>

        </div>
    
    <script src="../../../Scripts/dialogosjQuery.js"></script>
    <script src="../../../Scripts/bootstrapValidator.min.js"></script>
    <script src="usuario.js"></script>
</asp:Content>
