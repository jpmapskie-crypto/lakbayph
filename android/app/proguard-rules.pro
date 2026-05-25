# Flutter
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }

# Kotlin
-keep class kotlin.** { *; }
-keepclassmembers class ** {
    @kotlin.Metadata *;
}

# Play Core (optional, for deferred components)
-dontwarn com.google.android.play.core.**

# Keep R8 from stripping AndroidX annotations
-keepattributes *Annotation*, Signature, Exception
