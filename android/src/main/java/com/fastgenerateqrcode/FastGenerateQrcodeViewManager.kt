package com.fastgenerateqrcode

import android.graphics.Color
import com.facebook.react.module.annotations.ReactModule
import com.facebook.react.uimanager.SimpleViewManager
import com.facebook.react.uimanager.ThemedReactContext
import com.facebook.react.uimanager.ViewManagerDelegate
import com.facebook.react.uimanager.annotations.ReactProp
import com.facebook.react.viewmanagers.FastGenerateQrcodeViewManagerInterface
import com.facebook.react.viewmanagers.FastGenerateQrcodeViewManagerDelegate

@ReactModule(name = FastGenerateQrcodeViewManager.NAME)
class FastGenerateQrcodeViewManager : SimpleViewManager<FastGenerateQrcodeView>(),
  FastGenerateQrcodeViewManagerInterface<FastGenerateQrcodeView> {
  private val mDelegate: ViewManagerDelegate<FastGenerateQrcodeView>

  init {
    mDelegate = FastGenerateQrcodeViewManagerDelegate(this)
  }

  override fun getDelegate(): ViewManagerDelegate<FastGenerateQrcodeView>? {
    return mDelegate
  }

  override fun getName(): String {
    return NAME
  }

  public override fun createViewInstance(context: ThemedReactContext): FastGenerateQrcodeView {
    return FastGenerateQrcodeView(context)
  }

  @ReactProp(name = "value")
  override fun setValue(view: FastGenerateQrcodeView?, value: String?) {
    view?.setValue(value)
  }

  @ReactProp(name = "color")
  override fun setCorrectionLevel(view: FastGenerateQrcodeView?, value: String?) {
    view?.setCorrectionLevel(value)
  }

  companion object {
    const val NAME = "FastGenerateQrcodeView"
  }
}
