using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace COMMONS
{
    class Comunes
    {
    }
}

/*
'*********************************************************************************
'Proyecto:                  ITSUR-ADMISION 
'Documento de diseño:       
'Casos de uso:              Global
'Requerimiento:             Global
'Descripción:               En esta sección de código se encuentran todas 
'                           las clases y enumerados requeridos para que los 
'                           proyectos de VISTA, DATOS y MODELO funcionen 
'                           correctamente.
'*********************************************************************************

''' <summary>
''' Enumerado que se utiliza para identificar el tipo de dato de la clave de 
''' una tabla.
''' </summary>
''' <remarks></remarks>
Public Enum ENUM_TIPO_ID
    ''' <summary>
    ''' Indica que el tipo de dato del ID de la tabla es numérico
    ''' </summary>
    ''' <remarks></remarks>
    NUMERO

    ''' <summary>
    ''' Indica que el tipo de dato del ID de la tabla es alfanumérico
    ''' </summary>
    ''' <remarks></remarks>
    CADENA
End Enum


''' <summary>
''' Enumerado que se utiliza para identificar el tipo de operación que se 
''' realiza en el catálogo.
''' </summary>
''' <remarks></remarks>
Public Enum ENUM_OPERACIONES As Byte
    ''' <summary>
    ''' La operación del catálogo consite en agregar un registro
    ''' </summary>
    ''' <remarks></remarks>
    AGREGAR

    ''' <summary>
    ''' La operación del catálogo consite en modificar la información un registro existente
    ''' </summary>
    ''' <remarks></remarks>
    MODIFICAR

    ''' <summary>
    ''' La operación del catálogo consite en eliminar un registro existente
    ''' </summary>
    ''' <remarks></remarks>
    ELIMINAR

    ''' <summary>
    ''' La operación del catálogo consite en mostrar la información de un registro existente
    ''' </summary>
    ''' <remarks></remarks>
    MOSTRAR

    ''' <summary>
    ''' La operación del catálogo consite en permitir la impresión de los registros del grid
    ''' </summary>
    ''' <remarks></remarks>
    IMPRIMIR

    ''' <summary>
    ''' La operación del catálogo consite en exportar los registros que contiene el grid
    ''' </summary>
    ''' <remarks></remarks>
    EXPORTAR

    ''' <summary>
    ''' La operación del catálogo consiste en poner a disposición de otro formulario 
    ''' la información de la fila seleccionada
    ''' </summary>
    ''' <remarks></remarks>
    ACEPTAR
End Enum

''' <summary>
''' Enumerado que se utiliza para identificar el tipo de validación que se 
''' realizará a través de la función ValidacionCajas.
''' </summary>
''' <remarks></remarks>
Public Enum ENUM_TIPO_VALIDACION
    ''' <summary>
    ''' La validación aplica sobre letras (minúsculas, mayúsculas y letras acentuadas)
    ''' </summary>
    ''' <remarks></remarks>
    LETRAS

    ''' <summary>
    ''' La validación aplica sobre números del 0 al 9
    ''' </summary>
    ''' <remarks></remarks>
    NUMEROS

    ''' <summary>
    ''' La validación incluye las validaciones de LETRAS y NUMEROS.
    ''' </summary>
    ''' <remarks></remarks>
    ALFANUMERICO

    ''' <summary>
    ''' Incluye la validación de ALFANUMERICO, además del símbolo @
    ''' </summary>
    ''' <remarks></remarks>
    EMAIL

    ''' <summary>
    ''' Incluye la validación de NUMEROS, además de los símbolos (, ) y -
    ''' </summary>
    ''' <remarks></remarks>
    TELEFONO

    ''' <summary>
    ''' Incluye la validación de NUMEROS, además de los símbolos / y -
    ''' </summary>
    ''' <remarks></remarks>
    SERIE           '/ - y alfanumerico

    ''' <summary>
    ''' Incluye la validación de NUMEROS, además de letras mayúsculas y minúsculas
    ''' </summary>
    ''' <remarks></remarks>
    SITIOWEB        '/ y alfanumerico

End Enum

''' <summary>
''' Enumerado para identificar al tipo de usuario que se esta logeando
''' </summary>
''' <remarks></remarks>
Public Enum ENUM_TIPO_USUARIOLOGIN
    ''' <summary>
    ''' Indica que el usuario es un alumno
    ''' </summary>
    ''' <remarks></remarks>
    ALUMNO

    ''' <summary>
    ''' Imdica que el usuario es un docente
    ''' </summary>
    ''' <remarks></remarks>
    DOCENTE


End Enum

''' <summary>
''' Clase que representa el tipo de datos de los atributos que contienen los POJOs.
''' </summary>
''' <remarks></remarks>
Public Class CampoValor
    ''' <summary>
    ''' Almacena el valor del atributo
    ''' </summary>
    ''' <remarks></remarks>
    Public Valor As System.Object

    ''' <summary>
    ''' Almacena el nombre del campo en la base de datos, para el atributo
    ''' </summary>
    ''' <remarks></remarks>
    Public Campo As System.String
End Class

''' <summary>
''' Clase que contiene los atributos para la conexión a la base de datos, 
''' estos parámetros están disponibles a nivel global.
''' </summary>
''' <remarks></remarks>
Public Class ConfiguracionServidor

    ''' <summary>
    ''' Almacena el nombre o la IP del servidor en el que se encuentra la base de datos
    ''' </summary>
    ''' <remarks></remarks>
    Public Shared g_strDatabaseServer As String = ".\SQLEXPRESS"

    ''' <summary>
    ''' Valor que representa el nombre de la BD que se utilizará en la aplicación
    ''' </summary>
    ''' <remarks></remarks>
    Public Shared g_strDataBaseName As String = "ITSUR-ADMISION"

    ''' <summary>
    ''' Almacena el id del usuario con el cual se accederá al a base de datos
    ''' </summary>
    ''' <remarks></remarks>
    Public Shared g_strDatabaseUserID As String = "sa"

    ''' <summary>
    ''' Almacena la contraseña del usuario para obtener el acceso a la base de datos
    ''' </summary>
    ''' <remarks></remarks>
    Public Shared g_strDatabasePassword As String = "12345"
End Class

''' <summary>
''' Clase base para todos los pojos
''' </summary>
''' <remarks></remarks>
Public MustInherit Class BaseObject
    'Variables para las propiedades
    Protected _Tabla As String
    Protected _LlaveTabla As New CampoValor
    Protected _TipoDatoLlave As ENUM_TIPO_ID

    ''' <summary>
    ''' Almacena el nombre de la tabla a la cual representa el pojo (tal cual está en la BD)
    ''' </summary>
    ''' <value></value>
    ''' <returns></returns>
    ''' <remarks></remarks>
    Public ReadOnly Property Tabla() As String
        Get
            Return _Tabla
        End Get
    End Property

    ''' <summary>
    ''' Almacena el valor y nombre (tal cual se incica en la BD) del campo llave de la tabla que representa el pojo
    ''' </summary>
    ''' <value></value>
    ''' <returns></returns>
    ''' <remarks></remarks>
    Public Property LlaveTabla() As CampoValor
        Get
            Return _LlaveTabla
        End Get
        Set(ByVal value As CampoValor)
            _LlaveTabla = value
        End Set
    End Property

    ''' <summary>
    ''' Almacena el tipo de dato (cadena o número) del campo llave de la tabla que representa el pojo
    ''' </summary>
    ''' <value></value>
    ''' <returns></returns>
    ''' <remarks></remarks>
    Public ReadOnly Property TipoDatoLlave() As ENUM_TIPO_ID
        Get
            Return _TipoDatoLlave
        End Get
    End Property

    Public Sub New()

    End Sub
End Class

''' <summary>
''' 
''' </summary>
''' <remarks></remarks>
Public Class ValidarDBNull
    Public Shared Function ValidaDBNull(ByVal oValor As Object) As Object
        Dim oResult As Object = Nothing

        If IsDBNull(oValor) Then
            Return oResult
        Else
            oResult = oValor
            Return oResult
        End If

    End Function

End Class

''' <summary>
''' Enumerado que se utiliza para identificar el mensaje de correo electronico que se debe
''' enviar.
''' </summary>
''' <remarks></remarks>
Public Enum ENUM_NOTIFICACIONES_EMAIL
    VALIDAR_SOLICITUD_CORRECTA = 1
    VALIDAR_SOLICITUD_INCORRECTA = 2
    VALIDAR_DEPOSITO_CORRECTA = 3
    VALIDAR_DEPOSITO_INCORRECTA = 4

End Enum

''' <summary>
''' Enumerado que se utiliza para identificar el mensaje de correo electronico que se debe
''' enviar.
''' </summary>
''' <remarks></remarks>
Public Enum ENUM_NOTIFICACIONES_EMAIL_TAGS
    ALUMNO
    FECHA_ACTUAL
    NOTAS
    PASSWORD_ALUMNO
End Enum

*/
