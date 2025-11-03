package test.swiftui_interop

import androidx.compose.ui.window.ComposeUIViewController

fun MainViewController(
    nativeViewFactory: NativeViewFactory,
) = ComposeUIViewController { App(nativeViewFactory) }