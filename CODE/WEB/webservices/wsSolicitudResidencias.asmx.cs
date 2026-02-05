using System;
using System.IO;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.Script.Services;
using System.Web.Services;
using iTextSharp.text;
using iTextSharp.text.pdf;

namespace WEB.webservices
{
    /// <summary>
    /// WebService para generar PDF de Solicitud de Residencias Profesionales
    /// </summary>
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    [System.Web.Script.Services.ScriptService]
    public class wsSolicitudResidencias : System.Web.Services.WebService
    {
        // Colores institucionales
        private static BaseColor colorGrisClaro = new BaseColor(232, 234, 238);

        /// <summary>
        /// Genera el PDF de la solicitud de residencias y devuelve la ruta del archivo
        /// </summary>
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string GenerarPDF(string datosJSON)
        {
            string resultado = "";
            try
            {
                // Deserializar los datos
                JavaScriptSerializer serializer = new JavaScriptSerializer();
                dynamic datos = serializer.Deserialize<dynamic>(datosJSON);

                // Crear nombre del archivo
                string nombreArchivo = "SolicitudResidencias_" + datos["noControl"] + "_" + DateTime.Now.ToString("yyyyMMddHHmmss") + ".pdf";
                string rutaCarpeta = Server.MapPath("~/temp/");
                
                // Crear carpeta temp si no existe
                if (!Directory.Exists(rutaCarpeta))
                {
                    Directory.CreateDirectory(rutaCarpeta);
                }

                string rutaCompleta = Path.Combine(rutaCarpeta, nombreArchivo);

                // Generar el PDF
                GenerarDocumentoPDF(rutaCompleta, datos);

                // Devolver la ruta relativa
                resultado = serializer.Serialize(new { success = true, archivo = "temp/" + nombreArchivo });
            }
            catch (Exception ex)
            {
                JavaScriptSerializer serializer = new JavaScriptSerializer();
                resultado = serializer.Serialize(new { success = false, error = ex.Message });
            }
            return resultado;
        }

        /// <summary>
        /// Genera el documento PDF con iTextSharp
        /// </summary>
        private void GenerarDocumentoPDF(string rutaArchivo, dynamic datos)
        {
            // Crear documento tamanio CARTA con margenes para replica 1:1 del Word
            Document documento = new Document(PageSize.LETTER, 40, 40, 25, 25);
            PdfWriter writer = PdfWriter.GetInstance(documento, new FileStream(rutaArchivo, FileMode.Create));

            documento.Open();

            // Fuentes Arial (usando Helvetica que es equivalente)
            // Titulos: Arial 11 negritas
            // Normal: Arial 10
            // Secciones: Arial 10 negritas
            BaseFont bfArial = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
            BaseFont bfArialBold = BaseFont.CreateFont(BaseFont.HELVETICA_BOLD, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
            
            Font fuenteTitulo = new Font(bfArialBold, 11);
            Font fuenteNormal = new Font(bfArial, 10);
            Font fuenteNegrita = new Font(bfArialBold, 10);
            Font fuentePequena = new Font(bfArial, 8);
            Font fuenteNormal11 = new Font(bfArial, 11); // Para textos de jefes de division

            // ========== PAGINA 1: INFORMACION DE LA EMPRESA Y PROYECTO ==========
            
            // Agregar encabezado con imagen
            AgregarEncabezado(documento);

            // Titulos centrados - Arial 11 negritas
            Paragraph titulos = new Paragraph();
            titulos.Alignment = Element.ALIGN_CENTER;
            titulos.Add(new Chunk("INSTITUTO TECNOLOGICO SUPERIOR DEL SUR DE GUANAJUATO\n", fuenteTitulo));
            titulos.Add(new Chunk("DIVISION DE ESTUDIOS PROFESIONALES\n", fuenteTitulo));
            titulos.Add(new Chunk("RESIDENCIAS PROFESIONALES\n", fuenteTitulo));
            titulos.Add(new Chunk("SOLICITUD DE RESIDENCIAS PROFESIONALES", fuenteTitulo));
            titulos.SpacingAfter = 12; // Un renglon de espacio
            documento.Add(titulos);

            // Seccion Lugar y Fecha (sin bordes, con subrayado)
            PdfPTable tablaLugarFecha = new PdfPTable(4);
            tablaLugarFecha.WidthPercentage = 100;
            tablaLugarFecha.SetWidths(new float[] { 8, 42, 8, 42 });
            tablaLugarFecha.SpacingAfter = 6; // Medio renglon

            AgregarCeldaSinBorde(tablaLugarFecha, "Lugar", fuenteNormal);
            AgregarCeldaSubrayada(tablaLugarFecha, ObtenerValor(datos, "lugar"), fuenteNormal);
            AgregarCeldaSinBorde(tablaLugarFecha, "Fecha:", fuenteNormal);
            AgregarCeldaSubrayada(tablaLugarFecha, ObtenerValor(datos, "fecha"), fuenteNormal);
            documento.Add(tablaLugarFecha);

            // Seccion Jefes de Division (sin bordes, con subrayado)
            PdfPTable tablaDivision = new PdfPTable(2);
            tablaDivision.WidthPercentage = 100;
            tablaDivision.SetWidths(new float[] { 50, 50 });
            tablaDivision.SpacingAfter = 12; // Un renglon de espacio

            // Fila 1: Nombres con subrayado
            AgregarCeldaSubrayada(tablaDivision, ObtenerValor(datos, "jefeDivEstudios"), fuenteNormal);
            PdfPCell celdaATN = new PdfPCell();
            celdaATN.Border = Rectangle.BOTTOM_BORDER;
            celdaATN.BorderWidth = 0.5f;
            celdaATN.Padding = 3;
            Paragraph pATN = new Paragraph();
            pATN.Add(new Chunk("AT'N: ", fuenteNormal));
            pATN.Add(new Chunk(ObtenerValor(datos, "jefeDivCarrera"), fuenteNormal));
            celdaATN.AddElement(pATN);
            tablaDivision.AddCell(celdaATN);

            // Fila 2: Titulos de puesto - Arial 11 normal
            AgregarCeldaSinBorde(tablaDivision, "Jefe de la Div. de Estudios Profesionales", fuenteNormal11);
            AgregarCeldaSinBorde(tablaDivision, "Jefe de la division de " + ObtenerValor(datos, "carrera"), fuenteNormal11);
            documento.Add(tablaDivision);

            // Nombre del Proyecto
            PdfPTable tablaProyecto = new PdfPTable(2);
            tablaProyecto.WidthPercentage = 100;
            tablaProyecto.SetWidths(new float[] { 28, 72 });
            tablaProyecto.SpacingAfter = 12; // Un renglon de espacio

            AgregarCelda(tablaProyecto, "NOMBRE DEL PROYECTO:", fuenteNegrita, true);
            PdfPCell celdaProyecto = new PdfPCell(new Phrase(ObtenerValor(datos, "nombreProyecto"), fuenteNormal));
            celdaProyecto.MinimumHeight = 50;
            celdaProyecto.VerticalAlignment = Element.ALIGN_TOP;
            celdaProyecto.Padding = 5;
            tablaProyecto.AddCell(celdaProyecto);
            documento.Add(tablaProyecto);

            // Opcion Elegida
            PdfPTable tablaOpcion = new PdfPTable(7);
            tablaOpcion.WidthPercentage = 100;
            tablaOpcion.SetWidths(new float[] { 22, 20, 6, 18, 6, 16, 12 });
            tablaOpcion.SpacingAfter = 12; // Un renglon de espacio

            string opcionElegida = ObtenerValor(datos, "opcionElegida");
            AgregarCelda(tablaOpcion, "OPCION ELEGIDA:", fuenteNegrita, true);
            AgregarCelda(tablaOpcion, "Banco de Proyectos", fuenteNormal, false);
            AgregarCelda(tablaOpcion, opcionElegida == "Banco de Proyectos" ? "X" : "", fuenteNegrita, false, 1, Element.ALIGN_CENTER);
            AgregarCelda(tablaOpcion, "Propuesta propia", fuenteNormal, false);
            AgregarCelda(tablaOpcion, opcionElegida == "Propuesta propia" ? "X" : "", fuenteNegrita, false, 1, Element.ALIGN_CENTER);
            AgregarCelda(tablaOpcion, "Trabajador", fuenteNormal, false);
            AgregarCelda(tablaOpcion, opcionElegida == "Trabajador" ? "X" : "", fuenteNegrita, false, 1, Element.ALIGN_CENTER);
            documento.Add(tablaOpcion);

            // Periodo Proyectado
            PdfPTable tablaPeriodo = new PdfPTable(4);
            tablaPeriodo.WidthPercentage = 100;
            tablaPeriodo.SetWidths(new float[] { 28, 40, 20, 12 });
            tablaPeriodo.SpacingAfter = 12; // Un renglon de espacio

            AgregarCelda(tablaPeriodo, "PERIODO PROYECTADO:", fuenteNegrita, true);
            AgregarCelda(tablaPeriodo, ObtenerValor(datos, "periodo"), fuenteNormal, false);
            AgregarCelda(tablaPeriodo, "Numero de Residentes", fuenteNegrita, true);
            AgregarCelda(tablaPeriodo, ObtenerValor(datos, "numResiduentes"), fuenteNormal, false, 1, Element.ALIGN_CENTER);
            documento.Add(tablaPeriodo);

            // Datos de la Empresa
            PdfPTable tablaEmpresa = new PdfPTable(4);
            tablaEmpresa.WidthPercentage = 100;
            tablaEmpresa.SetWidths(new float[] { 18, 40, 15, 27 });
            tablaEmpresa.SpacingAfter = 12; // Un renglon de espacio


            // Encabezado - Arial 10 negritas, SIN color de fondo
            PdfPCell celdaEncabezadoEmpresa = new PdfPCell(new Phrase("Datos de la empresa:", fuenteNegrita));
            celdaEncabezadoEmpresa.Colspan = 4;
            celdaEncabezadoEmpresa.Border = Rectangle.NO_BORDER;
            celdaEncabezadoEmpresa.Padding = 5;
            tablaEmpresa.AddCell(celdaEncabezadoEmpresa);

            AgregarCelda(tablaEmpresa, "Nombre:", fuenteNegrita, true);
            AgregarCeldaColspan(tablaEmpresa, ObtenerValor(datos, "nombreEmpresa"), fuenteNormal, false, 3);

            // Giro de la empresa con checkboxes
            string giroEmpresa = ObtenerValor(datos, "giroEmpresa");
            AgregarCelda(tablaEmpresa, "Giro, Ramo o Sector:", fuenteNegrita, true);
            string giroTexto = "Industrial (" + (giroEmpresa == "Industrial" ? "X" : " ") + ")  " +
                              "Servicios (" + (giroEmpresa == "Servicios" ? "X" : " ") + ")  " +
                              "Otro (" + (giroEmpresa == "Otro" ? "X" : " ") + ")\n" +
                              "Publico (" + (giroEmpresa == "Publico" ? "X" : " ") + ")  " +
                              "Privado (" + (giroEmpresa == "Privado" ? "X" : " ") + ")";
            AgregarCeldaColspan(tablaEmpresa, giroTexto, fuentePequena, false, 2);
            AgregarCelda(tablaEmpresa, "R.F.C.", fuenteNegrita, true);

            AgregarCelda(tablaEmpresa, "", fuenteNormal, false);
            AgregarCeldaColspan(tablaEmpresa, "", fuenteNormal, false, 2);
            AgregarCelda(tablaEmpresa, ObtenerValor(datos, "rfc"), fuenteNormal, false);

            AgregarCelda(tablaEmpresa, "Domicilio:", fuenteNegrita, true);
            AgregarCeldaColspan(tablaEmpresa, ObtenerValor(datos, "domicilioEmpresa"), fuenteNormal, false, 3);

            AgregarCelda(tablaEmpresa, "Colonia:", fuenteNegrita, true);
            AgregarCelda(tablaEmpresa, ObtenerValor(datos, "coloniaEmpresa"), fuenteNormal, false);
            AgregarCelda(tablaEmpresa, "C.P.", fuenteNegrita, true);
            AgregarCelda(tablaEmpresa, ObtenerValor(datos, "cpEmpresa"), fuenteNormal, false);

            AgregarCelda(tablaEmpresa, "Ciudad:", fuenteNegrita, true);
            AgregarCelda(tablaEmpresa, ObtenerValor(datos, "ciudadEmpresa"), fuenteNormal, false);
            AgregarCelda(tablaEmpresa, "Telefono (no celular)", fuenteNegrita, true);
            AgregarCelda(tablaEmpresa, ObtenerValor(datos, "telefonoEmpresa"), fuenteNormal, false);

            AgregarCelda(tablaEmpresa, "Mision de la Empresa:", fuenteNegrita, true);
            PdfPCell celdaMision = new PdfPCell(new Phrase(ObtenerValor(datos, "misionEmpresa"), fuenteNormal));
            celdaMision.Colspan = 3;
            celdaMision.MinimumHeight = 50;
            celdaMision.VerticalAlignment = Element.ALIGN_TOP;
            celdaMision.Padding = 5;
            tablaEmpresa.AddCell(celdaMision);

            documento.Add(tablaEmpresa);

            // Involucrados
            PdfPTable tablaInvolucrados = new PdfPTable(4);
            tablaInvolucrados.WidthPercentage = 100;
            tablaInvolucrados.SetWidths(new float[] { 30, 38, 10, 22 });
            tablaInvolucrados.SpacingAfter = 12; // Un renglon de espacio

            AgregarCelda(tablaInvolucrados, "Nombre del Titular de la empresa:", fuenteNegrita, true);
            AgregarCelda(tablaInvolucrados, ObtenerValor(datos, "nombreTitular"), fuenteNormal, false);
            AgregarCelda(tablaInvolucrados, "Puesto:", fuenteNegrita, true);
            AgregarCelda(tablaInvolucrados, ObtenerValor(datos, "puestoTitular"), fuenteNormal, false);

            AgregarCelda(tablaInvolucrados, "Nombre del Asesor Externo:", fuenteNegrita, true);
            AgregarCelda(tablaInvolucrados, ObtenerValor(datos, "nombreAsesor"), fuenteNormal, false);
            AgregarCelda(tablaInvolucrados, "Puesto:", fuenteNegrita, true);
            AgregarCelda(tablaInvolucrados, ObtenerValor(datos, "puestoAsesor"), fuenteNormal, false);

            AgregarCelda(tablaInvolucrados, "Nombre de la persona que firmara el acuerdo de trabajo Alumno-Escuela-Empresa:", fuenteNegrita, true);
            AgregarCelda(tablaInvolucrados, ObtenerValor(datos, "nombreAsesorExterno"), fuenteNormal, false);
            AgregarCelda(tablaInvolucrados, "Puesto:", fuenteNegrita, true);
            AgregarCelda(tablaInvolucrados, ObtenerValor(datos, "puestoAsesorExterno"), fuenteNormal, false);

            documento.Add(tablaInvolucrados);

            // Pie de pagina 1
            Paragraph pie1 = new Paragraph("Julio 2017", fuentePequena);
            pie1.Alignment = Element.ALIGN_RIGHT;
            pie1.SpacingBefore = 15;
            documento.Add(pie1);

            // ========== PAGINA 2: DATOS DEL RESIDENTE ==========
            documento.NewPage();

            // Agregar encabezado con imagen
            AgregarEncabezado(documento);

            // Datos del Residente
            PdfPTable tablaResidente = new PdfPTable(4);
            tablaResidente.WidthPercentage = 100;
            tablaResidente.SetWidths(new float[] { 15, 35, 20, 30 });
            tablaResidente.SpacingAfter = 0;

            // Encabezado - Arial 10 negritas, SIN color de fondo
            PdfPCell celdaEncabezadoResidente = new PdfPCell(new Phrase("Datos del Residente:", fuenteNegrita));
            celdaEncabezadoResidente.Colspan = 4;
            celdaEncabezadoResidente.Border = Rectangle.NO_BORDER;
            celdaEncabezadoResidente.Padding = 5;
            tablaResidente.AddCell(celdaEncabezadoResidente);

            AgregarCelda(tablaResidente, "Nombre:", fuenteNegrita, true);
            AgregarCeldaColspan(tablaResidente, ObtenerValor(datos, "nombreResidente"), fuenteNormal, false, 3);

            AgregarCelda(tablaResidente, "Carrera:", fuenteNegrita, true);
            AgregarCelda(tablaResidente, ObtenerValor(datos, "carrera"), fuenteNormal, false);
            AgregarCelda(tablaResidente, "No. de control", fuenteNegrita, true);
            AgregarCelda(tablaResidente, ObtenerValor(datos, "noControl"), fuenteNormal, false);

            AgregarCelda(tablaResidente, "Domicilio:", fuenteNegrita, true);
            AgregarCeldaColspan(tablaResidente, ObtenerValor(datos, "domicilio") + ". Colonia " + ObtenerValor(datos, "colonia"), fuenteNormal, false, 3);

            AgregarCelda(tablaResidente, "E-mail:", fuenteNegrita, true);
            AgregarCelda(tablaResidente, ObtenerValor(datos, "email"), fuenteNormal, false);
            AgregarCelda(tablaResidente, "Para Seguridad Social acudir", fuenteNegrita, true);
            AgregarCelda(tablaResidente, "IMSS (X)  ISSSTE ( )\nOTROS( )", fuentePequena, false);

            AgregarCelda(tablaResidente, "", fuenteNormal, false);
            AgregarCelda(tablaResidente, "", fuenteNormal, false);
            AgregarCelda(tablaResidente, "No.:", fuenteNegrita, true);
            AgregarCelda(tablaResidente, "", fuenteNormal, false);

            AgregarCelda(tablaResidente, "Ciudad:", fuenteNegrita, true);
            AgregarCelda(tablaResidente, ObtenerValor(datos, "ciudad") + ".", fuenteNormal, false);
            AgregarCelda(tablaResidente, "Telefono: (no celular)", fuenteNegrita, true);
            AgregarCelda(tablaResidente, ObtenerValor(datos, "telefono"), fuenteNormal, false);

            documento.Add(tablaResidente);

            // Espacio para firma
            Paragraph espacioFirma = new Paragraph("\n\n\n\n\n\n\n\n", fuenteNormal);
            documento.Add(espacioFirma);

            // Nombre del alumno centrado con linea
            Paragraph nombreAlumno = new Paragraph(ObtenerValor(datos, "nombreResidente"), fuenteNormal);
            nombreAlumno.Alignment = Element.ALIGN_CENTER;
            documento.Add(nombreAlumno);

            // Linea de firma
            PdfPTable tablaFirma = new PdfPTable(1);
            tablaFirma.WidthPercentage = 40;
            tablaFirma.HorizontalAlignment = Element.ALIGN_CENTER;

            PdfPCell celdaLineaFirma = new PdfPCell(new Phrase("", fuenteNormal));
            celdaLineaFirma.Border = Rectangle.TOP_BORDER;
            celdaLineaFirma.BorderWidth = 1;
            celdaLineaFirma.PaddingTop = 5;
            tablaFirma.AddCell(celdaLineaFirma);

            documento.Add(tablaFirma);

            // Pie de pagina 2
            Paragraph pie2 = new Paragraph("Julio 2017", fuentePequena);
            pie2.Alignment = Element.ALIGN_RIGHT;
            pie2.SpacingBefore = 50;
            documento.Add(pie2);

            documento.Close();
        }

        /// <summary>
        /// Agrega el encabezado con la imagen institucional (de borde a borde)
        /// </summary>
        private void AgregarEncabezado(Document documento)
        {
            try
            {
                string rutaImagen = Server.MapPath("~/modulos/solicitudResidencias/img/Encabezado_ITSUR.png");
                if (File.Exists(rutaImagen))
                {
                    Image imagen = Image.GetInstance(rutaImagen);
                    // Imagen de borde a borde (ancho completo de la pagina menos margenes minimos)
                    float anchoDisponible = documento.PageSize.Width - documento.LeftMargin - documento.RightMargin;
                    imagen.ScaleToFit(anchoDisponible, 80);
                    imagen.Alignment = Element.ALIGN_CENTER;
                    imagen.SpacingAfter = 12;
                    documento.Add(imagen);
                }
            }
            catch (Exception)
            {
                // Si no se puede cargar la imagen, continuar sin ella
            }
        }

        /// <summary>
        /// Obtiene el valor de un campo del objeto dinamico
        /// </summary>
        private string ObtenerValor(dynamic datos, string campo)
        {
            try
            {
                if (datos.ContainsKey(campo) && datos[campo] != null)
                {
                    return datos[campo].ToString();
                }
            }
            catch { }
            return "";
        }

        /// <summary>
        /// Agrega una celda simple a la tabla
        /// </summary>
        private void AgregarCelda(PdfPTable tabla, string texto, Font fuente, bool esEncabezado, int colspan = 1, int alineacion = Element.ALIGN_LEFT)
        {
            PdfPCell celda = new PdfPCell(new Phrase(texto, fuente));
            celda.Colspan = colspan;
            celda.Padding = 3;
            celda.HorizontalAlignment = alineacion;
            celda.VerticalAlignment = Element.ALIGN_MIDDLE;
            if (esEncabezado)
            {
                celda.BackgroundColor = colorGrisClaro;
            }
            tabla.AddCell(celda);
        }

        /// <summary>
        /// Agrega una celda con colspan a la tabla
        /// </summary>
        private void AgregarCeldaColspan(PdfPTable tabla, string texto, Font fuente, bool esEncabezado, int colspan)
        {
            PdfPCell celda = new PdfPCell(new Phrase(texto, fuente));
            celda.Colspan = colspan;
            celda.Padding = 3;
            celda.VerticalAlignment = Element.ALIGN_MIDDLE;
            if (esEncabezado)
            {
                celda.BackgroundColor = colorGrisClaro;
            }
            tabla.AddCell(celda);
        }

        /// <summary>
        /// Agrega una celda sin bordes
        /// </summary>
        private void AgregarCeldaSinBorde(PdfPTable tabla, string texto, Font fuente)
        {
            PdfPCell celda = new PdfPCell(new Phrase(texto, fuente));
            celda.Border = Rectangle.NO_BORDER;
            celda.Padding = 3;
            celda.VerticalAlignment = Element.ALIGN_MIDDLE;
            tabla.AddCell(celda);
        }

        /// <summary>
        /// Agrega una celda con texto subrayado (borde inferior solamente)
        /// </summary>
        private void AgregarCeldaSubrayada(PdfPTable tabla, string texto, Font fuente)
        {
            PdfPCell celda = new PdfPCell(new Phrase(texto, fuente));
            celda.Border = Rectangle.BOTTOM_BORDER;
            celda.BorderWidth = 0.5f;
            celda.Padding = 3;
            celda.VerticalAlignment = Element.ALIGN_MIDDLE;
            tabla.AddCell(celda);
        }
    }
}
