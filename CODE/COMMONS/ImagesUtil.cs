using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace COMMONS
{
    class ImagesUtil
    {
    }
}

/*
Imports System.IO
Imports System.Drawing.Imaging
Imports System.Drawing

Public NotInheritable Class ImagesUtil
    'Convert a byte array to an Image imgNewImage Image to be returned,
    'ByteArr: Contains bytes to be converted
    Public Shared Sub Byte2Image(ByRef imgNewImage As Image, ByVal ByteArr() As Byte)
        Dim ImageStream As MemoryStream

        Try
            If ByteArr.GetUpperBound(0) > 0 Then
                ImageStream = New MemoryStream(ByteArr)
                imgNewImage = Image.FromStream(ImageStream)
            Else
                imgNewImage = Nothing
            End If
        Catch ex As Exception
            imgNewImage = Nothing
            'Throw New Excepciones.Byte2ImageExcepcion
        End Try
    End Sub

    'Convert an image to array of bytes, imgNewImage: Image to be converted
    'ByteArr:Returns bytes
    Public Shared Sub Image2Byte(ByRef imgNewImage As Image, ByRef ByteArr() As Byte)
        Dim ImageStream As MemoryStream

        Try
            ReDim ByteArr(0)
            If imgNewImage IsNot Nothing Then
                ImageStream = New MemoryStream
                imgNewImage.Save(ImageStream, ImageFormat.Jpeg)
                ReDim ByteArr(CInt(ImageStream.Length - 1))
                ImageStream.Position = 0
                ImageStream.Read(ByteArr, 0, CInt(ImageStream.Length))
            End If
        Catch ex As Exception

        End Try
    End Sub
End Class

*/
