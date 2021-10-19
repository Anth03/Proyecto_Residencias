using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace COMMONS
{
    class CryptTo
    {
    }
}

/*
Imports System.IO
Imports System.Text
Imports System.Security.Cryptography

'*********************************************************************************
'Proyecto:                  ITSUR-ADMISION 
'Documento de diseño:       
'Casos de uso:              Global
'Requerimiento:             Global
'Descripción:               N/A
'*********************************************************************************

''' <summary>
''' Esta clase contiene los métodos requeridos para 
''' encriptar y desencriptar una cadena con base en 
''' una clave secreta y un vector de inicialización.
''' </summary>
''' <remarks></remarks>
Public Class Crypto
    Implements IDisposable
    
    Private objTripleDES As TripleDESCryptoServiceProvider 'Proveedor de los servicios de encriptación.
    Private objOutputStream As MemoryStream
    Private disposed As Boolean = False

    Private bytKey() As Byte = System.Text.Encoding.UTF8.GetBytes( _
                "G~v!x@Z#c$a%C^b&h*K(e)K_") 'Clave secreta del algoritmo de encriptación.
       
    Private bytIV() As Byte = System.Text.Encoding.UTF8.GetBytes( _
        "rgY^p$b%") 'Vector de inicialización para el algoritmo de encriptación.

    ''' <summary>
    ''' Constructor de la clase el cual inicializa el 
    ''' proveedor de servicios de criptología
    ''' </summary>
    ''' <remarks></remarks>
    Public Sub New()
        objTripleDES = New TripleDESCryptoServiceProvider
    End Sub

    ''' <summary>
    ''' Libera la instancia
    ''' </summary>
    ''' <param name="disposing"></param>
    ''' <remarks></remarks>
    Private Overloads Sub Dispose(ByVal disposing As Boolean)
        If Not Me.disposed Then
            If disposing Then
                ' TODO: put code to dispose managed resources
            End If

            'Clean up
            objTripleDES = Nothing
        End If
        Me.disposed = True
    End Sub

#Region " IDisposable Support "
    ' Visual Basic agregó este código para implementar correctamente el modelo descartable.
    Public Overloads Sub Dispose() Implements IDisposable.Dispose
        ' No cambie este código. Coloque el código de limpieza en Dispose (ByVal que se dispone como Boolean).
        Dispose(True)
        GC.SuppressFinalize(Me)
    End Sub

    Protected Overrides Sub Finalize()
        ' Do not change this code.  Put cleanup code in Dispose(ByVal disposing As Boolean) above.
        Dispose(False)
        MyBase.Finalize()
    End Sub
#End Region

    ''' <summary>
    ''' Método que encripta la cadena recibida como parámetro, utilizando
    ''' el algoritmo TripleDES
    ''' </summary>
    ''' <param name="strToEncrypt">Cadena a encriptar</param>
    ''' <returns>Cadena encriptada</returns>
    ''' <remarks></remarks>
    Public Function Encrypt(ByVal strToEncrypt As String) As String
        Try
            'Convierte la cadena de entrada a un arreglo de bytes
            Dim bytInput() As Byte = Encoding.UTF8.GetBytes(strToEncrypt)

            Using objOutputStream As New MemoryStream
                'Encripta el arreglo de bytes
                Dim objCryptoStream As New CryptoStream(objOutputStream, _
                    objTripleDES.CreateEncryptor(bytKey, bytIV), _
                    CryptoStreamMode.Write)
                objCryptoStream.Write(bytInput, 0, bytInput.Length)
                objCryptoStream.FlushFinalBlock()

                'Devuelve el arreglo de bytes como una cadena de Base64
                Encrypt = Convert.ToBase64String(objOutputStream.ToArray())
            End Using

        Catch ExceptionErr As Exception
            Throw New System.Exception(ExceptionErr.Message, _
                ExceptionErr.InnerException)
        End Try
    End Function

    ''' <summary>
    ''' Método que desencripta la cadena recibida como parámetro, utilizando
    ''' el algoritmo TripleDES
    ''' </summary>
    ''' <param name="strToDecrypt">Cadena a desencriptar</param>
    ''' <returns>Cadena desencriptada</returns>
    ''' <remarks></remarks>
    Public Function Decrypt(ByVal strToDecrypt As String) As String
        Try
            'Convierte la cadena de entrada a un arreglo de bytes
            Dim inputByteArray() As Byte = Convert.FromBase64String(strToDecrypt)

            Using objOutputStream As New MemoryStream
                'Desencripta el arreglo de bytes
                Dim objCryptoStream As New CryptoStream(objOutputStream, _
                    objTripleDES.CreateDecryptor(bytKey, bytIV), _
                    CryptoStreamMode.Write)
                objCryptoStream.Write(inputByteArray, 0, inputByteArray.Length)
                objCryptoStream.FlushFinalBlock()

                'Devuelve el arreglo de bytes como una cadena de caracteres
                Decrypt = Encoding.UTF8.GetString(objOutputStream.ToArray())
            End Using

        Catch ExceptionErr As Exception
            Throw New System.Exception(ExceptionErr.Message, _
                ExceptionErr.InnerException)
        End Try
    End Function
End Class


*/
