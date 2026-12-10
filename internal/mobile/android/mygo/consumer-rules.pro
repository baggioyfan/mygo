# JNI reaches these by name.
-keep class dev.mygo.Host { *; }
-keep class dev.mygo.MyGoNative { *; }
-keep class dev.mygo.Native { *; }
# Go loads a native module's Kotlin by its generated object's class, and
# reaches its members from Go: keep the whole class, not just INSTANCE.
# Keeping the object alone let R8 shrink away the methods it dispatches to
# and the classes behind them (a module's own implementation, such as
# speech's TextToSpeech bridge), so Go found a class with nothing in it.
-keep class * extends dev.mygo.NativeModule { *; }
-keepclassmembers class * { @android.webkit.JavascriptInterface <methods>; }
