# LiteRT-LM's native library looks up its Java classes, fields and methods by
# name over JNI (e.g. InputData$Text, EmbeddingResponse). R8 must not rename
# or strip them, or the app aborts on the first inference call.
-keep class com.google.ai.edge.litertlm.** { *; }
-keep class com.google.ai.edge.litert.** { *; }
-keepclasseswithmembernames,includedescriptorclasses class * {
    native <methods>;
}
# Classes referenced only by the excluded Play model-delivery chain
# (see build.gradle.kts); never used by the app.
-dontwarn com.google.android.play.**
-dontwarn com.google.android.gms.**
-dontwarn androidx.work.**
