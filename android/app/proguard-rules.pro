# Reglas de R8 para el build de release.
#
# Flutter y sus plugins traen las suyas propias; aquí solo van las que R8 no
# puede deducir por su cuenta, que son las de código llamado por reflexión o
# desde el lado nativo.

# flutter_gemma / MediaPipe: el motor de inferencia se llama por JNI desde C++,
# así que R8 no ve ninguna referencia en Java y lo borraría entero.
-keep class com.google.mediapipe.** { *; }
-keep class com.google.protobuf.** { *; }
-dontwarn com.google.mediapipe.**

# background_downloader: WorkManager instancia sus workers por nombre de clase.
-keep class com.bbflight.background_downloader.** { *; }

# sqlite3 / drift con sqlite3mc: la librería nativa se resuelve por nombre.
-keep class com.tekartik.sqflite.** { *; }
-dontwarn org.sqlite.**
