#Flutter Wrapper
#-keep class io.flutter.app** { *; }
#-keep class io.flutter.plugin**  { *; }
#-keep class io.flutter.util**  { *; }
#-keep class io.flutter.view**  { *; }
#-keep class io.flutter**  { *; }
#-keep class io.flutter.plugins**  { *; }
## Keep Fluttertoast native classes
#-keep class com.github.ponnamkarthik.toast.** { *; }
#-keep interface com.github.ponnamkarthik.toast.** { *; }
#
## Keep main activity
#-keep class com.sritindiapvtltd.ysr_mithra.MainActivity { *; }
#
## Aggressive obfuscation for your app's code
#-dontpreverify
#-optimizations !code/simplification/arithmetic,!field/*,!class/merging/*
#
## Remove logs
#-assumenosideeffects class android.util.Log {
#    public static *** d(...);
#    public static *** v(...);
#    public static *** i(...);
#}

#-keep class io.flutter.app** { *; }
#-keep class io.flutter.plugin**  { *; }
#-keep class io.flutter.util**  { *; }
#-keep class io.flutter.view**  { *; }
#-keep class io.flutter**  { *; }
#-keep class io.flutter.plugins**  { *; }

############
# FLUTTER
############
-keep class io.flutter.** { *; }
-dontwarn io.flutter.**

############
# ANDROIDX
############
#-keep class androidx.** { *; }
#-dontwarn androidx.**

############
# GOOGLE PLAY CORE / IN-APP REVIEW / APP UPDATE
############
-keep class com.google.android.play.** { *; }
-dontwarn com.google.android.play.**

############
# GOOGLE MAPS (if you use it)
############
-keep class com.google.android.gms.maps.** { *; }
-dontwarn com.google.android.gms.maps.**

############
# FIREBASE (if used)
############
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

############
# GSON / JSON REFLECTION (common in plugins)
############
-keep class com.google.gson.** { *; }
-keep class com.google.gson.stream.** { *; }
-dontwarn com.google.gson.**

############
# KOTLIN REFLECTION (safe guard)
############
-keep class kotlin.** { *; }
-dontwarn kotlin.**

# Keep Fluttertoast native classes
-keep class com.github.ponnamkarthik.toast.** { *; }
-keep interface com.github.ponnamkarthik.toast.** { *; }

-keep class io.github.ponnamkarthik.toast.** { *; }
-keep interface io.github.ponnamkarthik.toast.** { *; }