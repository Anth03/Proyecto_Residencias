<%@ Page Language="C#" MasterPageFile="~/MasterPageUsers.Master" AutoEventWireup="true" CodeBehind="solicitudResidencias.aspx.cs" Inherits="WEB.modulos.solicitudResidencias.solicitudResidencias" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="CPH_HEAD" runat="server">

    <style type="text/css">
        .panel-solicitud {
            border: 2px solid #1B427A;
            border-radius: 5px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }

        .panel-heading-solicitud {
            background-color: #1B427A;
            color: white;
            padding: 15px;
            font-size: 16pt;
            font-family: Montserrat, sans-serif;
            font-weight: bold;
            border-radius: 3px;
        }

        .panel-body-solicitud {
            padding: 20px;
            background-color: #f9f9f9;
        }

        .form-group-solicitud {
            margin-bottom: 15px;
        }

        .label-solicitud {
            font-family: Montserrat, sans-serif;
            font-weight: bold;
            color: #1B427A;
            margin-bottom: 8px;
            display: block;
        }

        .form-control-solicitud {
            border: 1px solid #ddd;
            border-radius: 4px;
            padding: 10px;
            font-family: Lato, sans-serif;
            font-size: 13pt;
        }

        .form-control-solicitud:focus {
            border-color: #1B427A;
            box-shadow: 0 0 5px rgba(27, 66, 122, 0.3);
            outline: none;
        }

        .btn-solicitud {
            background-color: #1B427A;
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 4px;
            font-family: Montserrat, sans-serif;
            font-weight: bold;
            font-size: 13pt;
            cursor: pointer;
            transition: background-color 0.3s;
            margin-right: 10px;
        }

        .btn-solicitud:hover {
            background-color: #142d52;
            color: white;
        }

        .btn-exportar {
            background-color: #28a745;
            color: white;
            padding: 12px 30px;
            border: none;
            border-radius: 4px;
            font-family: Montserrat, sans-serif;
            font-weight: bold;
            font-size: 13pt;
            cursor: pointer;
            transition: background-color 0.3s;
            margin-right: 10px;
        }

        .btn-exportar:hover {
            background-color: #218838;
            color: white;
        }

        .titulo-formulario {
            text-align: center;
            color: #1B427A;
            font-family: Montserrat, sans-serif;
            font-size: 22pt;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .subtitulo-formulario {
            text-align: center;
            color: #666;
            font-family: Lato, sans-serif;
            font-size: 12pt;
            margin-bottom: 30px;
        }

        .row-solicitud {
            display: flex;
            gap: 20px;
            margin-bottom: 15px;
        }

        .col-solicitud-50 {
            flex: 1;
            min-width: 0;
        }

        .col-solicitud-33 {
            flex: 1;
            min-width: 0;
        }

        .divider {
            border-top: 2px solid #ddd;
            margin: 25px 0;
        }

        .required {
            color: red;
            font-weight: bold;
        }

        .hr-solicitud {
            border: 0;
            border-top: 2px solid #1B427A;
            margin: 20px 0;
        }

        .table-datos {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        .table-datos td {
            padding: 10px;
            border: 1px solid #ddd;
            font-family: Lato, sans-serif;
            font-size: 12pt;
        }

        .table-datos .label-cell {
            background-color: #E8EAEE;
            font-weight: bold;
            color: #1B427A;
            width: 25%;
        }

        .loader {
            display: none;
            text-align: center;
            margin: 20px 0;
        }

        .loader img {
            max-width: 100px;
        }

        .alert-mensajes {
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 4px;
            font-family: Lato, sans-serif;
        }

        .alert-exito {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .alert-error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        .seccion-titulo {
            background-color: #1B427A;
            color: white;
            padding: 10px 15px;
            margin-top: 20px;
            margin-bottom: 15px;
            border-radius: 3px;
            font-family: Montserrat, sans-serif;
            font-weight: bold;
        }

        @media only screen and (max-width: 768px) {
            .row-solicitud {
                flex-direction: column;
            }
        }
    </style>

    <script src="solicitudResidencias.js"></script>

</asp:Content>

<asp:Content ID="ContentBody" ContentPlaceHolderID="CPH_BODY" runat="server">

    <div class="container" style="margin-top: 30px; margin-bottom: 50px;">

        <div class="titulo-formulario">
            <strong>FORMATO DE SOLICITUD DE RESIDENCIAS PROFESIONALES</strong>
        </div>
        <div class="subtitulo-formulario">
            Instituto Tecnológico Superior del Sur de Guanajuato
        </div>

        <div id="mensajeAlerta" class="alert-mensajes" style="display: none;"></div>

        <div class="panel panel-solicitud">
            <div class="panel-heading-solicitud">
                DATOS DEL RESIDENTE
            </div>
            <div class="panel-body-solicitud">

                <div class="row-solicitud">
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Nombre Completo <span class="required">*</span></label>
                        <input type="text" class="form-control form-control-solicitud" id="txtNombre" placeholder="Nombre completo del residente" required />
                    </div>
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">No. de Control <span class="required">*</span></label>
                        <input type="text" class="form-control form-control-solicitud" id="txtNoControl" placeholder="Ej: S2112184" required />
                    </div>
                </div>

                <div class="row-solicitud">
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Carrera <span class="required">*</span></label>
                        <input type="text" class="form-control form-control-solicitud" id="txtCarrera" placeholder="Ingeniería en Sistemas Computacionales" required />
                    </div>
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Semestre Actual <span class="required">*</span></label>
                        <select class="form-control form-control-solicitud" id="ddlSemestre" required>
                            <option value="">Selecciona un semestre</option>
                            <option value="5">5to Semestre</option>
                            <option value="6">6to Semestre</option>
                            <option value="7">7mo Semestre</option>
                            <option value="8">8vo Semestre</option>
                        </select>
                    </div>
                </div>

                <div class="row-solicitud">
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Domicilio <span class="required">*</span></label>
                        <input type="text" class="form-control form-control-solicitud" id="txtDomicilio" placeholder="Calle y número" required />
                    </div>
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Colonia <span class="required">*</span></label>
                        <input type="text" class="form-control form-control-solicitud" id="txtColonia" placeholder="Colonia" required />
                    </div>
                </div>

                <div class="row-solicitud">
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Ciudad <span class="required">*</span></label>
                        <input type="text" class="form-control form-control-solicitud" id="txtCiudad" placeholder="Ej: Uriangato, Guanajuato" required />
                    </div>
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">C.P. <span class="required">*</span></label>
                        <input type="text" class="form-control form-control-solicitud" id="txtCP" placeholder="Código Postal" required />
                    </div>
                </div>

                <div class="row-solicitud">
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Email <span class="required">*</span></label>
                        <input type="email" class="form-control form-control-solicitud" id="txtEmail" placeholder="correo@itsur.edu.mx" required />
                    </div>
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Teléfono (con clave de área) <span class="required">*</span></label>
                        <input type="text" class="form-control form-control-solicitud" id="txtTelefono" placeholder="Ej: 445-110-8808" required />
                    </div>
                </div>

            </div>
        </div>

        <div class="panel panel-solicitud">
            <div class="panel-heading-solicitud">
                INFORMACIÓN DE LA RESIDENCIA
            </div>
            <div class="panel-body-solicitud">

                <div class="row-solicitud">
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Lugar <span class="required">*</span></label>
                        <input type="text" class="form-control form-control-solicitud" id="txtLugar" placeholder="Ej: Uriangato, Gto." required />
                    </div>
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Fecha <span class="required">*</span></label>
                        <input type="date" class="form-control form-control-solicitud" id="txtFecha" required />
                    </div>
                </div>

                <div class="row-solicitud">
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Período Proyectado <span class="required">*</span></label>
                        <input type="text" class="form-control form-control-solicitud" id="txtPeriodo" placeholder="Ej: Enero - Junio 2026" required />
                    </div>
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Número de Residentes <span class="required">*</span></label>
                        <input type="number" class="form-control form-control-solicitud" id="txtNumResiduentes" placeholder="1" min="1" required />
                    </div>
                </div>

                <div class="row-solicitud">
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Nombre del Proyecto <span class="required">*</span></label>
                        <textarea class="form-control form-control-solicitud" id="txtNombreProyecto" rows="3" placeholder="Descripción del proyecto" required></textarea>
                    </div>
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Opción Elegida <span class="required">*</span></label>
                        <div style="margin-top: 8px;">
                            <div style="margin-bottom: 8px;">
                                <input type="radio" name="opcionElegida" value="Banco de Proyectos" /> Banco de Proyectos
                            </div>
                            <div style="margin-bottom: 8px;">
                                <input type="radio" name="opcionElegida" value="Propuesta propia" /> Propuesta propia
                            </div>
                            <div style="margin-bottom: 8px;">
                                <input type="radio" name="opcionElegida" value="Trabajador" /> Trabajador
                            </div>
                        </div>
                    </div>
                </div>

                <div class="row-solicitud">
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Jefe de la Div. de Estudios Profesionales <span class="required">*</span></label>
                        <input type="text" class="form-control form-control-solicitud" id="txtJefeDivEstudios" placeholder="Ej: MCA. Miguel Cruz Pineda" required />
                    </div>
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Jefe de la División de la Carrera <span class="required">*</span></label>
                        <input type="text" class="form-control form-control-solicitud" id="txtJefeDivCarrera" placeholder="Ej: MCA. Miguel Cruz Pineda" required />
                    </div>
                </div>

            </div>
        </div>

        <div class="panel panel-solicitud">
            <div class="panel-heading-solicitud">
                DATOS DE LA EMPRESA
            </div>
            <div class="panel-body-solicitud">

                <div class="row-solicitud">
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Nombre de la Empresa <span class="required">*</span></label>
                        <input type="text" class="form-control form-control-solicitud" id="txtNombreEmpresa" placeholder="Instituto Tecnológico Superior del Sur de Guanajuato" required />
                    </div>
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">R.F.C. <span class="required">*</span></label>
                        <input type="text" class="form-control form-control-solicitud" id="txtRFC" placeholder="RFC de la empresa" required />
                    </div>
                </div>

                <div class="row-solicitud">
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Giro/Ramo <span class="required">*</span></label>
                        <div style="margin-top: 8px;">
                            <div style="margin-bottom: 8px;">
                                <input type="radio" name="giroEmpresa" value="Industrial" /> Industrial
                            </div>
                            <div style="margin-bottom: 8px;">
                                <input type="radio" name="giroEmpresa" value="Servicios" /> Servicios
                            </div>
                            <div style="margin-bottom: 8px;">
                                <input type="radio" name="giroEmpresa" value="Público" /> Público
                            </div>
                            <div style="margin-bottom: 8px;">
                                <input type="radio" name="giroEmpresa" value="Privado" /> Privado
                            </div>
                            <div style="margin-bottom: 8px;">
                                <input type="radio" name="giroEmpresa" value="Otro" /> Otro
                            </div>
                        </div>
                    </div>
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Domicilio Empresa <span class="required">*</span></label>
                        <input type="text" class="form-control form-control-solicitud" id="txtDomicilioEmpresa" placeholder="Av. Educación Superior No.2000" required />
                    </div>
                </div>

                <div class="row-solicitud">
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Colonia Empresa <span class="required">*</span></label>
                        <input type="text" class="form-control form-control-solicitud" id="txtColoniaEmpresa" placeholder="Benito Juárez" required />
                    </div>
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Ciudad Empresa <span class="required">*</span></label>
                        <input type="text" class="form-control form-control-solicitud" id="txtCiudadEmpresa" placeholder="Uriangato, Guanajuato" required />
                    </div>
                </div>

                <div class="row-solicitud">
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">C.P. Empresa <span class="required">*</span></label>
                        <input type="text" class="form-control form-control-solicitud" id="txtCPEmpresa" placeholder="38980" required />
                    </div>
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Teléfono Empresa <span class="required">*</span></label>
                        <input type="text" class="form-control form-control-solicitud" id="txtTelefonoEmpresa" placeholder="445-5577468" required />
                    </div>
                </div>

                <div class="row-solicitud">
                    <div class="col-solicitud-50">
                        <label class="label-solicitud">Misión de la Empresa <span class="required">*</span></label>
                        <textarea class="form-control form-control-solicitud" id="txtMisionEmpresa" rows="3" placeholder="Descripción de la misión de la empresa" required></textarea>
                    </div>
                </div>

            </div>
        </div>

        <div class="panel panel-solicitud">
            <div class="panel-heading-solicitud">
                DATOS DE LOS INVOLUCRADOS
            </div>
            <div class="panel-body-solicitud">

                <div style="margin-bottom: 20px;">
                    <h4 style="color: #1B427A; font-weight: bold;">Titular de la Empresa</h4>
                    <div class="row-solicitud">
                        <div class="col-solicitud-50">
                            <label class="label-solicitud">Nombre <span class="required">*</span></label>
                            <input type="text" class="form-control form-control-solicitud" id="txtNombreTitular" placeholder="Nombre del titular" required />
                        </div>
                        <div class="col-solicitud-50">
                            <label class="label-solicitud">Puesto <span class="required">*</span></label>
                            <input type="text" class="form-control form-control-solicitud" id="txtPuestoTitular" placeholder="Ej: Director General" required />
                        </div>
                    </div>
                </div>

                <div style="margin-bottom: 20px;">
                    <h4 style="color: #1B427A; font-weight: bold;">Asesor de la Empresa</h4>
                    <div class="row-solicitud">
                        <div class="col-solicitud-50">
                            <label class="label-solicitud">Nombre <span class="required">*</span></label>
                            <input type="text" class="form-control form-control-solicitud" id="txtNombreAsesor" placeholder="Nombre del asesor" required />
                        </div>
                        <div class="col-solicitud-50">
                            <label class="label-solicitud">Puesto <span class="required">*</span></label>
                            <input type="text" class="form-control form-control-solicitud" id="txtPuestoAsesor" placeholder="Ej: Docente" required />
                        </div>
                    </div>
                </div>

                <div style="margin-bottom: 20px;">
                    <h4 style="color: #1B427A; font-weight: bold;">Asesor Externo (si aplica)</h4>
                    <div class="row-solicitud">
                        <div class="col-solicitud-50">
                            <label class="label-solicitud">Nombre</label>
                            <input type="text" class="form-control form-control-solicitud" id="txtNombreAsesorExterno" placeholder="Nombre del asesor externo" />
                        </div>
                        <div class="col-solicitud-50">
                            <label class="label-solicitud">Puesto</label>
                            <input type="text" class="form-control form-control-solicitud" id="txtPuestoAsesorExterno" placeholder="Puesto del asesor externo" />
                        </div>
                    </div>
                </div>

            </div>
        </div>

        <div id="divBotones" style="text-align: center; margin-bottom: 40px;">
            <button class="btn btn-solicitud" onclick="guardarSolicitud()">
                <i class="glyphicon glyphicon-floppy-disk"></i> GUARDAR SOLICITUD
            </button>
            <button class="btn btn-exportar" onclick="exportarSolicitud()" style="display: none;" id="btnExportar">
                <i class="glyphicon glyphicon-download-alt"></i> EXPORTAR A PDF
            </button>
            <button class="btn btn-default" onclick="limpiarFormulario()">
                <i class="glyphicon glyphicon-remove"></i> LIMPIAR
            </button>
        </div>

        <div id="divCargando" class="loader">
            <p>Procesando solicitud...</p>
        </div>

    </div>

</asp:Content>
