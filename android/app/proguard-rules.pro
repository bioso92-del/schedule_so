# flutter_local_notifications & Gson 보호
-keep class com.dexterous.** { *; }
-keepclassmembers class * {
    @androidx.annotation.Keep <methods>;
}

# WorkManager 및 백그라운드 작업 보호 (확장 대비)
-keep class androidx.work.** { *; }
-keep class * extends androidx.work.Worker
-keep class * extends androidx.work.InputMerger
-keep class * extends androidx.work.ListenableWorker
-keepclassmembers class * extends androidx.work.ListenableWorker {
    public <init>(android.content.Context, androidx.work.WorkerParameters);
}

# Kotlin Coroutines / Dart FFI 안전 보호
-dontwarn kotlin.**
-dontwarn kotlinx.coroutines.**
