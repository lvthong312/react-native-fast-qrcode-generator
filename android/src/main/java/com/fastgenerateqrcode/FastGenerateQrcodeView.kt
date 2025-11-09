package com.fastgenerateqrcode

import android.content.Context
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.util.AttributeSet
import android.view.View
import android.widget.FrameLayout
import android.widget.ImageView
import android.widget.LinearLayout
import com.facebook.imagepipeline.nativecode.Bitmaps
import com.google.zxing.BarcodeFormat
import com.google.zxing.EncodeHintType
import com.google.zxing.qrcode.QRCodeWriter
import com.google.zxing.qrcode.decoder.ErrorCorrectionLevel

class FastGenerateQrcodeView : FrameLayout {
  constructor(context: Context) : super(context)
  constructor(context: Context, attrs: AttributeSet?) : super(context, attrs)
  constructor(context: Context, attrs: AttributeSet?, defStyleAttr: Int) : super(
    context,
    attrs,
    defStyleAttr
  )
  var qrCode: String? = ""
  var currentCorrectionLevel: String? = "M"
  var qrBitmap: Bitmaps? = null
  private var imageView: ImageView? = null
  init {
    imageView = ImageView(context).apply {
      layoutParams = LayoutParams(
        LayoutParams.MATCH_PARENT,
        LayoutParams.MATCH_PARENT
      )
      scaleType = ImageView.ScaleType.FIT_CENTER
    }
    addView(imageView)
  }

  fun setValue(value: String?) {
      qrCode = value
      generateQrCode()
  }

   fun setCorrectionLevel(value:String?) {
      currentCorrectionLevel = value
      generateQrCode()
  }
  fun generateQrCode(){
      if(qrCode?.isEmpty() == true) {
        qrBitmap = null
      }

      post {
        try {
          val size = width.coerceAtMost(height).takeIf { it > 0 } ?: 400
          val hints = hashMapOf<EncodeHintType, Any>(
            EncodeHintType.CHARACTER_SET to "UTF-8",
            EncodeHintType.MARGIN to 1,
            EncodeHintType.ERROR_CORRECTION to when (currentCorrectionLevel) {
              "L" -> ErrorCorrectionLevel.L
              "Q" -> ErrorCorrectionLevel.Q
              "H" -> ErrorCorrectionLevel.H
              else -> ErrorCorrectionLevel.M
            }
          )
          val bitMatrix = QRCodeWriter().encode(qrCode, BarcodeFormat.QR_CODE, size, size, hints)

          val bmp = Bitmap.createBitmap(size, size, Bitmap.Config.RGB_565)
          for (x in 0 until size) {
            for (y in 0 until size) {
              bmp.setPixel(x, y, if (bitMatrix[x, y]) Color.BLACK else Color.WHITE)
            }
          }

          imageView?.setImageBitmap(bmp)
        } catch (e: Exception) {
          e.printStackTrace()
        }
      }
  }
}
