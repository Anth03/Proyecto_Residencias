using System;
using System.Collections.Generic;
using System.IO;
using System.IO.Compression;
using System.Text;
using System.Web.Script.Serialization;
using System.Web.Script.Services;
using System.Web.Services;
using System.Xml;

namespace WEB.webservices
{
    /// <summary>
    /// WebService para generar documento Word de Solicitud de Residencias Profesionales
    /// Genera un archivo .docx basado en la plantilla original con los datos del formulario
    /// </summary>
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    [System.Web.Script.Services.ScriptService]
    public class wsSolicitudResidencias : System.Web.Services.WebService
    {
        private const string NS_W = "http://schemas.openxmlformats.org/wordprocessingml/2006/main";
        private const int SEMESTRE_MINIMO_RESIDENCIAS = 9;

        /// <summary>
        /// Valida el acceso de un alumno al modulo de residencias y crea sesion
        /// </summary>
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string ValidarAccesoAlumno(string noControl)
        {
            JavaScriptSerializer serializer = new JavaScriptSerializer();
            try
            {
                // Consultar datos del alumno usando el servicio existente
                var daoTrayectoria = new DATA.DAOS.DaoTrayectoria();
                var alumnos = daoTrayectoria.getAlumnos(noControl);

                if (alumnos == null || alumnos.Count == 0)
                {
                    return serializer.Serialize(new { success = false, mensaje = "No se encontró ningún alumno con el número de control: " + noControl });
                }

                var alumno = alumnos[0];
                int semestre = alumno.pSem_actual_alu;

                // Validar semestre minimo
                if (semestre < SEMESTRE_MINIMO_RESIDENCIAS)
                {
                    return serializer.Serialize(new
                    {
                        success = false,
                        mensaje = "No eres elegible para residencias. Tu semestre actual: " + semestre + "°. Se requiere estar en " + SEMESTRE_MINIMO_RESIDENCIAS + "° semestre o superior."
                    });
                }

                // Alumno aprobado: crear sesion
                string nombreCompleto = ((alumno.pNombre ?? "") + " " + (alumno.pApe_paterno ?? "") + " " + (alumno.pApe_mterno ?? "")).Trim();
                string carrera = alumno.pCarrera_mobre ?? "";

                Session[SessionVariables.AlumnoResidenteNC] = noControl;
                Session[SessionVariables.AlumnoResidenteNombre] = nombreCompleto;
                Session[SessionVariables.AlumnoResidenteCarrera] = carrera;

                return serializer.Serialize(new
                {
                    success = true,
                    noControl = noControl,
                    nombre = nombreCompleto,
                    carrera = carrera,
                    semestre = semestre
                });
            }
            catch (Exception ex)
            {
                return serializer.Serialize(new { success = false, mensaje = "Error al conectar con la base de datos: " + ex.Message });
            }
        }

        /// <summary>
        /// Cierra la sesion del alumno residente
        /// </summary>
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public void CerrarSesionAlumno()
        {
            Session.Remove(SessionVariables.AlumnoResidenteNC);
            Session.Remove(SessionVariables.AlumnoResidenteNombre);
            Session.Remove(SessionVariables.AlumnoResidenteCarrera);
        }

        /// <summary>
        /// Devuelve los datos del alumno en sesion y destruye la sesion inmediatamente.
        /// La sesion solo sirve como puente temporal entre accesoResidencias y solicitudResidencias.
        /// </summary>
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string ObtenerDatosSesionAlumno()
        {
            JavaScriptSerializer serializer = new JavaScriptSerializer();
            if (Session[SessionVariables.AlumnoResidenteNC] == null)
            {
                return serializer.Serialize(new { autenticado = false });
            }

            // Leer datos antes de destruir
            string noControl = Session[SessionVariables.AlumnoResidenteNC].ToString();
            string nombre = Session[SessionVariables.AlumnoResidenteNombre].ToString();
            string carrera = Session[SessionVariables.AlumnoResidenteCarrera].ToString();

            // Destruir sesion inmediatamente (puente de una sola lectura)
            Session.Remove(SessionVariables.AlumnoResidenteNC);
            Session.Remove(SessionVariables.AlumnoResidenteNombre);
            Session.Remove(SessionVariables.AlumnoResidenteCarrera);

            return serializer.Serialize(new
            {
                autenticado = true,
                noControl = noControl,
                nombre = nombre,
                carrera = carrera
            });
        }

        /// <summary>
        /// Genera el documento Word de la solicitud de residencias
        /// </summary>
        [WebMethod(EnableSession = true)]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string GenerarWord(string datosJSON)
        {
            string resultado = "";
            try
            {
                JavaScriptSerializer serializer = new JavaScriptSerializer();
                serializer.MaxJsonLength = Int32.MaxValue;
                dynamic datos = serializer.Deserialize<dynamic>(datosJSON);

                string nombreArchivo = "SolicitudResidencias_" + datos["noControl"] + "_" + DateTime.Now.ToString("yyyyMMddHHmmss") + ".docx";

                // Generar el documento en memoria (sin guardar en disco)
                byte[] archivoBytes = GenerarDocumentoWord(datos);
                string archivoBase64 = Convert.ToBase64String(archivoBytes);

                resultado = serializer.Serialize(new { success = true, nombreArchivo = nombreArchivo, archivoBase64 = archivoBase64 });
            }
            catch (Exception ex)
            {
                JavaScriptSerializer serializer = new JavaScriptSerializer();
                resultado = serializer.Serialize(new { success = false, error = ex.Message });
            }
            return resultado;
        }

        /// <summary>
        /// Genera el documento Word copiando la plantilla original e inyectando los datos del formulario
        /// </summary>
        private byte[] GenerarDocumentoWord(dynamic datos)
        {
            // Obtener valores del formulario
            string lugar = ObtenerValor(datos, "lugar");
            string fecha = FormatearFecha(ObtenerValor(datos, "fecha"));
            string jefeDivEstudios = ObtenerValor(datos, "jefeDivEstudios");
            string jefeDivCarrera = ObtenerValor(datos, "jefeDivCarrera");
            string carrera = ObtenerValor(datos, "carrera");
            string nombreProyecto = ObtenerValor(datos, "nombreProyecto");
            string opcionElegida = ObtenerValor(datos, "opcionElegida");
            string periodo = ObtenerValor(datos, "periodo");
            string numResidentes = ObtenerValor(datos, "numResiduentes");
            string nombreEmpresa = ObtenerValor(datos, "nombreEmpresa");
            string giroEmpresa = ObtenerValor(datos, "giroEmpresa");
            string rfc = ObtenerValor(datos, "rfc");
            string domicilioEmpresa = ObtenerValor(datos, "domicilioEmpresa");
            string coloniaEmpresa = ObtenerValor(datos, "coloniaEmpresa");
            string cpEmpresa = ObtenerValor(datos, "cpEmpresa");
            string ciudadEmpresa = ObtenerValor(datos, "ciudadEmpresa");
            string telefonoEmpresa = ObtenerValor(datos, "telefonoEmpresa");
            string misionEmpresa = ObtenerValor(datos, "misionEmpresa");
            string nombreTitular = ObtenerValor(datos, "nombreTitular");
            string puestoTitular = ObtenerValor(datos, "puestoTitular");
            string nombreAsesor = ObtenerValor(datos, "nombreAsesor");
            string puestoAsesor = ObtenerValor(datos, "puestoAsesor");
            string nombreAsesorExterno = ObtenerValor(datos, "nombreAsesorExterno");
            string puestoAsesorExterno = ObtenerValor(datos, "puestoAsesorExterno");
            string nombreResidente = ObtenerValor(datos, "nombreResidente");
            string noControl = ObtenerValor(datos, "noControl");
            string domicilio = ObtenerValor(datos, "domicilio");
            string colonia = ObtenerValor(datos, "colonia");
            string ciudad = ObtenerValor(datos, "ciudad");
            string email = ObtenerValor(datos, "email");
            string telefono = ObtenerValor(datos, "telefono");
            string seguridadSocial = ObtenerValor(datos, "seguridadSocial");
            string noSeguroSocial = ObtenerValor(datos, "noSeguroSocial");

            // Leer la plantilla original (no se modifica, solo se usa como base)
            string rutaPlantilla = Server.MapPath("~/modulos/solicitudResidencias/plantillas/01._SOLICITUD-RESIDENCIAS.docx");
            byte[] plantillaBytes = File.ReadAllBytes(rutaPlantilla);

            using (MemoryStream ms = new MemoryStream())
            {
                ms.Write(plantillaBytes, 0, plantillaBytes.Length);

                using (ZipArchive zip = new ZipArchive(ms, ZipArchiveMode.Update, true))
                {
                    // Reemplazar la imagen del encabezado con la del proyecto
                    string rutaImagen = Server.MapPath("~/modulos/solicitudResidencias/img/Encabezado_ITSUR.png");
                    if (File.Exists(rutaImagen))
                    {
                        byte[] imagenBytes = File.ReadAllBytes(rutaImagen);
                        ZipArchiveEntry imgEntry = zip.GetEntry("word/media/image1.png");
                        if (imgEntry != null)
                        {
                            imgEntry.Delete();
                        }
                        ZipArchiveEntry newImgEntry = zip.CreateEntry("word/media/image1.png", CompressionLevel.Optimal);
                        using (Stream imgStream = newImgEntry.Open())
                        {
                            imgStream.Write(imagenBytes, 0, imagenBytes.Length);
                        }
                    }

                    // Leer el document.xml de la plantilla
                    ZipArchiveEntry entry = zip.GetEntry("word/document.xml");
                    string docXml;
                    using (Stream s = entry.Open())
                    using (StreamReader sr = new StreamReader(s, Encoding.UTF8))
                    {
                        docXml = sr.ReadToEnd();
                    }

                    // Parsear el XML y preparar namespace
                    XmlDocument xmlDoc = new XmlDocument();
                    xmlDoc.PreserveWhitespace = true;
                    xmlDoc.LoadXml(docXml);

                    XmlNamespaceManager ns = new XmlNamespaceManager(xmlDoc.NameTable);
                    ns.AddNamespace("w", NS_W);

                    XmlNodeList tablas = xmlDoc.SelectNodes("//w:tbl", ns);

                    // ========== PAGINA 1 ==========

                    // Tabla 0: Lugar y Fecha (7 columnas)
                    InsertarTextoEnCelda(tablas[0], 0, 2, lugar, ns);
                    InsertarTextoEnCelda(tablas[0], 0, 6, fecha, ns);

                    // Tabla 1: Jefes de Division (2 columnas, 3 filas)
                    // Fila 0: Nombres con subrayado
                    ReemplazarContenidoCelda(tablas[1], 0, 0, jefeDivEstudios, ns, tamano: 22, subrayado: true);
                    XmlNode celdaAtn = ObtenerCelda(tablas[1], 0, 1, ns);
                    if (celdaAtn != null)
                    {
                        LimpiarRuns(celdaAtn, ns);
                        XmlNode pAtn = celdaAtn.SelectSingleNode("w:p", ns);
                        if (pAtn != null)
                        {
                            AgregarRun(pAtn, " AT'N: ", false, 22);
                            AgregarRun(pAtn, jefeDivCarrera, false, 22, true);
                        }
                    }
                    // Fila 2: Etiqueta con nombre de carrera
                    ReemplazarContenidoCelda(tablas[1], 2, 1, "Jefe de la división de " + carrera, ns, tamano: 22);

                    // Tabla 2: NOMBRE DEL PROYECTO (3 columnas)
                    InsertarTextoEnCelda(tablas[2], 0, 2, nombreProyecto, ns, negrita: true);

                    // Tabla 3: Etiqueta OPCION ELEGIDA (solo label, no se modifica)

                    // Tabla 4: Checkboxes de opcion elegida (8 columnas, tabla flotante)
                    ReemplazarContenidoCelda(tablas[4], 0, 1, opcionElegida == "Banco de Proyectos" ? "X" : " ", ns, fuente: "Arial Black");
                    ReemplazarContenidoCelda(tablas[4], 0, 4, opcionElegida == "Propuesta propia" ? "X" : " ", ns, fuente: "Arial Black");
                    ReemplazarContenidoCelda(tablas[4], 0, 7, opcionElegida == "Trabajador" ? "X" : " ", ns, fuente: "Arial Black");

                    // Tabla 5: PERIODO PROYECTADO (5 columnas)
                    InsertarTextoEnCelda(tablas[5], 0, 2, periodo, ns, negrita: true);
                    InsertarTextoEnCelda(tablas[5], 0, 4, numResidentes, ns);

                    // Tabla 6: Datos de la empresa e involucrados (12 columnas, 9 filas)
                    // Fila 0: Nombre empresa
                    InsertarTextoEnCelda(tablas[6], 0, 1, nombreEmpresa, ns);
                    // Fila 1: Giro/Ramo + RFC
                    LlenarGiroEmpresa(tablas[6], 1, 1, giroEmpresa, ns);
                    InsertarTextoEnCelda(tablas[6], 1, 3, rfc, ns);
                    // Fila 2: Domicilio empresa
                    InsertarTextoEnCelda(tablas[6], 2, 1, domicilioEmpresa, ns);
                    // Fila 3: Colonia / CP
                    InsertarTextoEnCelda(tablas[6], 3, 1, coloniaEmpresa, ns);
                    InsertarTextoEnCelda(tablas[6], 3, 3, cpEmpresa, ns);
                    // Fila 4: Ciudad / Telefono
                    InsertarTextoEnCelda(tablas[6], 4, 1, ciudadEmpresa, ns);
                    InsertarTextoEnCelda(tablas[6], 4, 3, telefonoEmpresa, ns);
                    // Fila 5: Mision
                    InsertarTextoEnCelda(tablas[6], 5, 1, misionEmpresa, ns);
                    // Fila 6: Titular / Puesto
                    InsertarTextoEnCelda(tablas[6], 6, 1, nombreTitular, ns);
                    InsertarTextoEnCelda(tablas[6], 6, 3, puestoTitular, ns);
                    // Fila 7: Asesor Externo / Puesto
                    InsertarTextoEnCelda(tablas[6], 7, 1, nombreAsesor, ns);
                    InsertarTextoEnCelda(tablas[6], 7, 3, puestoAsesor, ns);
                    // Fila 8: Persona que firma / Puesto
                    InsertarTextoEnCelda(tablas[6], 8, 1, nombreAsesorExterno, ns);
                    InsertarTextoEnCelda(tablas[6], 8, 3, puestoAsesorExterno, ns);

                    // ========== PAGINA 2 ==========

                    // Tabla 7: Datos del Residente (7 columnas, 6 filas con vMerge)
                    // Fila 0: Nombre residente
                    InsertarTextoEnCelda(tablas[7], 0, 1, nombreResidente, ns);
                    // Fila 1: Carrera / No. de control
                    InsertarTextoEnCelda(tablas[7], 1, 1, carrera, ns);
                    InsertarTextoEnCelda(tablas[7], 1, 3, noControl, ns);
                    // Fila 2: Domicilio
                    InsertarTextoEnCelda(tablas[7], 2, 1, domicilio + ". Colonia " + colonia, ns);
                    // Fila 3: E-mail (celda con vMerge)
                    InsertarTextoEnCelda(tablas[7], 3, 1, email, ns);
                    // Seguridad Social: buscar celdas por contenido (IMSS, ISSSTE, OTROS, No.)
                    LlenarSeguridadSocial(tablas[7], seguridadSocial, noSeguroSocial, ns);
                    // Fila 5: Ciudad / Telefono
                    InsertarTextoEnCelda(tablas[7], 5, 1, ciudad, ns);
                    InsertarTextoEnCelda(tablas[7], 5, 3, telefono, ns);

                    // Sustituir "Firma de alumno(a)" por el nombre del residente
                    XmlNodeList todosLosParrafos = xmlDoc.SelectNodes("//w:p", ns);
                    foreach (XmlNode p in todosLosParrafos)
                    {
                        if (p.InnerText.Contains("Firma de alumno"))
                        {
                            // Limpiar el contenido existente del parrafo
                            List<XmlNode> nodosEliminar = new List<XmlNode>();
                            foreach (XmlNode child in p.ChildNodes)
                            {
                                if (child.LocalName == "r" || child.LocalName == "proofErr")
                                {
                                    nodosEliminar.Add(child);
                                }
                            }
                            foreach (XmlNode nodo in nodosEliminar)
                            {
                                p.RemoveChild(nodo);
                            }

                            // Insertar el nombre del residente con el mismo formato centrado
                            AgregarRun(p, nombreResidente);
                            break;
                        }
                    }

                    // Guardar el document.xml modificado en el ZIP
                    entry.Delete();
                    ZipArchiveEntry newEntry = zip.CreateEntry("word/document.xml", CompressionLevel.Optimal);
                    using (Stream newStream = newEntry.Open())
                    {
                        xmlDoc.Save(newStream);
                    }
                }

                // Devolver los bytes del documento generado en memoria
                return ms.ToArray();
            }
        }

        // ========== Metodos auxiliares para manipulacion del XML ==========

        /// <summary>
        /// Obtiene una celda especifica de una tabla por indice de fila y columna
        /// </summary>
        private XmlNode ObtenerCelda(XmlNode tabla, int fila, int celda, XmlNamespaceManager ns)
        {
            XmlNodeList filas = tabla.SelectNodes("w:tr", ns);
            if (fila >= filas.Count) return null;

            XmlNodeList celdas = filas[fila].SelectNodes("w:tc", ns);
            if (celda >= celdas.Count) return null;

            return celdas[celda];
        }

        /// <summary>
        /// Inserta texto en una celda vacia (agrega un run al primer parrafo sin modificar lo existente)
        /// </summary>
        private void InsertarTextoEnCelda(XmlNode tabla, int fila, int celda, string texto, XmlNamespaceManager ns, bool negrita = false, int tamano = 20)
        {
            XmlNode celdaNode = ObtenerCelda(tabla, fila, celda, ns);
            if (celdaNode == null) return;

            XmlNode parrafo = celdaNode.SelectSingleNode("w:p", ns);
            if (parrafo == null) return;

            AgregarRun(parrafo, texto, negrita, tamano);
        }

        /// <summary>
        /// Reemplaza todo el contenido de una celda (limpia runs existentes y agrega nuevo texto)
        /// </summary>
        private void ReemplazarContenidoCelda(XmlNode tabla, int fila, int celda, string texto, XmlNamespaceManager ns, bool negrita = false, int tamano = 20, bool subrayado = false, string fuente = "Arial")
        {
            XmlNode celdaNode = ObtenerCelda(tabla, fila, celda, ns);
            if (celdaNode == null) return;

            LimpiarRuns(celdaNode, ns);

            XmlNode parrafo = celdaNode.SelectSingleNode("w:p", ns);
            if (parrafo == null) return;

            AgregarRun(parrafo, texto, negrita, tamano, subrayado, fuente);
        }

        /// <summary>
        /// Elimina todos los runs y elementos de revision de todos los parrafos de una celda
        /// </summary>
        private void LimpiarRuns(XmlNode celda, XmlNamespaceManager ns)
        {
            XmlNodeList parrafos = celda.SelectNodes("w:p", ns);
            foreach (XmlNode p in parrafos)
            {
                List<XmlNode> nodosAEliminar = new List<XmlNode>();
                foreach (XmlNode child in p.ChildNodes)
                {
                    string nombre = child.LocalName;
                    if (nombre == "r" || nombre == "proofErr" || nombre == "bookmarkStart" || nombre == "bookmarkEnd")
                    {
                        nodosAEliminar.Add(child);
                    }
                }
                foreach (XmlNode nodo in nodosAEliminar)
                {
                    p.RemoveChild(nodo);
                }
            }
        }

        /// <summary>
        /// Agrega un run de texto a un parrafo con formato Arial
        /// </summary>
        private void AgregarRun(XmlNode parrafo, string texto, bool negrita = false, int tamano = 20, bool subrayado = false, string fuente = "Arial")
        {
            XmlDocument doc = parrafo.OwnerDocument;
            string bXml = negrita ? "<w:b/>" : "";
            string uXml = subrayado ? "<w:u w:val='single'/>" : "";
            string textoEscapado = EscaparXml(texto);

            string runXml = "<w:r xmlns:w='" + NS_W + "'>"
                + "<w:rPr>"
                + "<w:rFonts w:ascii='" + fuente + "' w:eastAsia='" + fuente + "' w:hAnsi='" + fuente + "' w:cs='" + fuente + "'/>"
                + bXml + uXml
                + "<w:sz w:val='" + tamano + "'/><w:szCs w:val='" + tamano + "'/>"
                + "</w:rPr>"
                + "<w:t xml:space='preserve'>" + textoEscapado + "</w:t>"
                + "</w:r>";

            XmlDocumentFragment frag = doc.CreateDocumentFragment();
            frag.InnerXml = runXml;
            parrafo.AppendChild(frag);
        }

        /// <summary>
        /// Llena la celda de Giro/Ramo/Sector con las marcas X correspondientes
        /// </summary>
        private void LlenarGiroEmpresa(XmlNode tabla, int fila, int celda, string giroEmpresa, XmlNamespaceManager ns)
        {
            XmlNode celdaNode = ObtenerCelda(tabla, fila, celda, ns);
            if (celdaNode == null) return;

            LimpiarRuns(celdaNode, ns);

            XmlNodeList parrafos = celdaNode.SelectNodes("w:p", ns);

            string marcaIndustrial = (giroEmpresa == "Industrial") ? " X " : "   ";
            string marcaServicios = (giroEmpresa == "Servicios") ? " X " : "   ";
            string marcaOtro = (giroEmpresa == "Otro") ? " X " : "  ";
            string marcaPublico = (giroEmpresa == "Público" || giroEmpresa == "Publico") ? " X " : "   ";
            string marcaPrivado = (giroEmpresa == "Privado") ? " X " : "   ";

            string linea1 = "            Industrial (" + marcaIndustrial + ")      Servicios (" + marcaServicios + ")       Otro  (" + marcaOtro + ")";
            string linea2 = "             Público (" + marcaPublico + ")      Privado (" + marcaPrivado + ")";

            if (parrafos.Count >= 2)
            {
                AgregarRun(parrafos[0], linea1);
                AgregarRun(parrafos[1], linea2);
            }
            else if (parrafos.Count >= 1)
            {
                AgregarRun(parrafos[0], linea1 + " " + linea2);
            }
        }

        /// <summary>
        /// Llena las celdas de Seguridad Social buscando por contenido de texto en la tabla.
        /// Busca celdas que contengan IMSS, ISSSTE, OTROS o No.: y reemplaza su contenido.
        /// </summary>
        private void LlenarSeguridadSocial(XmlNode tabla, string seguridadSocial, string noSeguroSocial, XmlNamespaceManager ns)
        {
            string marcaIMSS = (seguridadSocial == "IMSS") ? " X " : "   ";
            string marcaISSSTE = (seguridadSocial == "ISSSTE") ? " X " : "   ";
            string marcaOTROS = (seguridadSocial == "OTROS") ? " X " : "   ";

            XmlNodeList todasCeldas = tabla.SelectNodes(".//w:tc", ns);
            foreach (XmlNode celda in todasCeldas)
            {
                string texto = celda.InnerText;

                // Saltar la celda etiqueta "Para Seguridad Social acudir"
                if (texto.Contains("Seguridad")) continue;

                // Celda que contiene IMSS y ISSSTE juntos
                if (texto.Contains("IMSS") && texto.Contains("ISSSTE"))
                {
                    LimpiarRuns(celda, ns);
                    XmlNodeList parrafos = celda.SelectNodes("w:p", ns);
                    if (parrafos.Count >= 1)
                        AgregarRun(parrafos[0], "IMSS (" + marcaIMSS + ")   ISSSTE (" + marcaISSSTE + ")");
                    if (texto.Contains("OTROS") && parrafos.Count >= 2)
                        AgregarRun(parrafos[1], "OTROS (" + marcaOTROS + ")");
                    if (texto.Contains("No.:") && parrafos.Count >= 3)
                        AgregarRun(parrafos[2], "No.: " + noSeguroSocial);
                    else if (texto.Contains("No.:") && parrafos.Count >= 2 && !texto.Contains("OTROS"))
                        AgregarRun(parrafos[1], "No.: " + noSeguroSocial);
                    continue;
                }

                // Celda que contiene solo IMSS
                if (texto.Contains("IMSS") && !texto.Contains("ISSSTE"))
                {
                    LimpiarRuns(celda, ns);
                    XmlNode p = celda.SelectSingleNode("w:p", ns);
                    if (p != null) AgregarRun(p, "IMSS (" + marcaIMSS + ")");
                    continue;
                }

                // Celda que contiene solo ISSSTE
                if (texto.Contains("ISSSTE") && !texto.Contains("IMSS"))
                {
                    LimpiarRuns(celda, ns);
                    XmlNode p = celda.SelectSingleNode("w:p", ns);
                    if (p != null) AgregarRun(p, "ISSSTE (" + marcaISSSTE + ")");
                    continue;
                }

                // Celda que contiene OTROS (sin IMSS/ISSSTE)
                if (texto.Contains("OTROS"))
                {
                    LimpiarRuns(celda, ns);
                    XmlNodeList parrafos = celda.SelectNodes("w:p", ns);
                    if (parrafos.Count >= 1)
                        AgregarRun(parrafos[0], "OTROS (" + marcaOTROS + ")");
                    if (texto.Contains("No.:") && parrafos.Count >= 2)
                        AgregarRun(parrafos[1], "No.: " + noSeguroSocial);
                    continue;
                }

                // Celda que contiene solo No.: (independiente)
                if (texto.Contains("No.:") && !texto.Contains("Nombre") && !texto.Contains("control") && !texto.Contains("Proyecto"))
                {
                    LimpiarRuns(celda, ns);
                    XmlNode p = celda.SelectSingleNode("w:p", ns);
                    if (p != null) AgregarRun(p, "No.: " + noSeguroSocial);
                    continue;
                }
            }
        }

        /// <summary>
        /// Escapa caracteres especiales de XML
        /// </summary>
        private string EscaparXml(string texto)
        {
            if (string.IsNullOrEmpty(texto)) return "";
            return texto
                .Replace("&", "&amp;")
                .Replace("<", "&lt;")
                .Replace(">", "&gt;")
                .Replace("\"", "&quot;")
                .Replace("'", "&apos;");
        }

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

        private string FormatearFecha(string fechaStr)
        {
            try
            {
                DateTime fecha;
                if (DateTime.TryParse(fechaStr, out fecha))
                {
                    string[] meses = { "enero", "febrero", "marzo", "abril", "mayo", "junio",
                                       "julio", "agosto", "septiembre", "octubre", "noviembre", "diciembre" };
                    return fecha.Day + " de " + meses[fecha.Month - 1] + " de " + fecha.Year;
                }
            }
            catch { }
            return fechaStr;
        }
    }
}
