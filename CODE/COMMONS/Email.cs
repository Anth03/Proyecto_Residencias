using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace COMMONS
{
    class Email
    {
    }
}

/*
'*********************************************************
'Proyecto:                  ITSUR-ADMISION 
'Documento de diseño:       PR-2010-02_Documento de Arquitectura del Software.doc
'Requerimiento Funcional:   RF_007
'Casos de uso:              CU_011 Enviar Correos Electronicos Informativos
'Nombre del modulo:         clsRespaldoYRestauracionBD.vb
'Fecha última modificación: 22/07/2010 -- Asignar el requerimiento funcional al que pertenece
'Descripción:  Clase para enviar correos electronicos.
'**********************************************************
Imports System.Net.Mail
Imports System.Net

Public Class Email
    Private Origen As String
    Private _strAsunto As String = ""                              'Mantiene el asunto del mail.
    Private _strMensaje As String = ""                             'Mantiene el mensaje del mail.
    Private _strArchivosAdjuntos As New List(Of String)            'Mantiene la lista de rutas de los archivos adjuntos.
    Private _strEmailsDestinatarios As New List(Of String)         'Mantiene la lista de direcciones de email de los destinatarios.
    Private _strSmtpHost As String = "smtp.gmail.com"              'Mantiene cual es el Host smtp
    Private _intSmtpPort As Integer = 587                          'Mantiene el puerto del host.
    Private _blnSmtpEnableSsl As Boolean = True                    'Mantiene si el envio utilizara SSL
    Private _strEmailOrigen As String = "racsyrapstest@gmail.com"     'Mantiene la direccion de email de la cuenta de envio.
    Private _strPass As String = "racs&raps"                      'Mantiene la contraseña de la cuenta de email de envio.
    Private _strMensajesInformacion As String = ""                 'Mantiene mensajes informativos producto del envio del email.
    Private _blnEmailEnviado As Boolean = False                    'Mantien falso hasta que el email ha sido enviado con exito.

    Public Property asunto() As String
        Get
            Return _strAsunto
        End Get
        Set(ByVal value As String)
            _strAsunto = value
        End Set
    End Property
    Public Property mensaje() As String
        Get
            Return _strMensaje

        End Get
        Set(ByVal value As String)
            _strMensaje = value
        End Set
    End Property
    Public Property archivosAdjuntos() As List(Of String)
        Get
            Return _strArchivosAdjuntos
        End Get
        Set(ByVal value As List(Of String))
            _strArchivosAdjuntos = value
        End Set
    End Property

    Public Property EmailsDestinatarios() As List(Of String)
        Get
            Return _strEmailsDestinatarios
        End Get
        Set(ByVal value As List(Of String))
            _strEmailsDestinatarios = value
        End Set
    End Property

    Public Property smtpHost() As String
        Get
            Return _strSmtpHost
        End Get
        Set(ByVal value As String)
            _strSmtpHost = value
        End Set
    End Property
    Public Property smtpPort() As Integer
        Get
            Return _intSmtpPort
        End Get
        Set(ByVal value As Integer)
            _intSmtpPort = value
        End Set
    End Property

    Public Property smtpEnableSsl() As Boolean
        Get
            Return _blnSmtpEnableSsl
        End Get
        Set(ByVal value As Boolean)
            _blnSmtpEnableSsl = value
        End Set
    End Property

    Public WriteOnly Property emailOrigen() As String
        Set(ByVal value As String)
            _strEmailOrigen = value
        End Set
    End Property

    Public WriteOnly Property Pass() As String
        Set(ByVal value As String)
            _strPass = value
        End Set
    End Property

    Public ReadOnly Property MensajeInformacion() As String
        Get
            Return _strMensajesInformacion
        End Get
    End Property

    Public ReadOnly Property EmailEnviado() As Boolean
        Get
            Return _blnEmailEnviado
        End Get
    End Property

    'Metodo que sirve para enviar el email
    Public Function enviarEmail() As Boolean
        Try
            'Declaro la variable para armar el email
            Dim objEmail As New System.Net.Mail.MailMessage()
            objEmail.From = New System.Net.Mail.MailAddress(_strEmailOrigen)
            objEmail.Subject = _strAsunto
            objEmail.Body = _strMensaje
            For i As Integer = 0 To _strEmailsDestinatarios.Count - 1
                objEmail.To.Add(_strEmailsDestinatarios.Item(i).ToString)
            Next i
            For i As Integer = 0 To _strArchivosAdjuntos.Count - 1
                objEmail.Attachments.Add(New Attachment(_strArchivosAdjuntos.Item(i).ToString))
            Next i

            'Declaro la variable para el servidor que enviara el email.
            Dim objServidor As New System.Net.Mail.SmtpClient
            objServidor.Host = _strSmtpHost
            objServidor.Port = _intSmtpPort
            objServidor.EnableSsl = _blnSmtpEnableSsl
            objServidor.Credentials = New System.Net.NetworkCredential(_strEmailOrigen, _strPass)
            objServidor.Send(objEmail)

            'Armar el mensaje de informacion
            If (_strEmailsDestinatarios.Count > 1) Then
                _strMensajesInformacion = "Los Correos se han enviado!"
            Else
                _strMensajesInformacion = "El Correo se ha enviado!"
            End If

            _blnEmailEnviado = True

            Return _blnEmailEnviado
        Catch ex As Exception
            _strMensajesInformacion = "Se produjo un error al enviar el correo!"
            Return False
        End Try
    End Function
End Class




*/
