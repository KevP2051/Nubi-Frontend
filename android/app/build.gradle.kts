import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Release signing credentials, kept OUT of the repo.
//
// `android/key.properties` holds the keystore path and its passwords. It is
// gitignored: committing it would put the signing key — the thing that proves an
// update really comes from us — in every clone of the project.
//
// When the file is absent (any dev machine, CI without secrets) `release` simply
// has no signing config, and Gradle fails loudly on an actual release build
// instead of quietly producing a debug-signed APK that Play will reject and that
// can never be updated.
val keystoreProperties = Properties().apply {
    val file = rootProject.file("key.properties")
    if (file.exists()) file.inputStream().use { load(it) }
}
val hasReleaseKeystore = keystoreProperties.getProperty("storeFile") != null

// Sin llave, un build de release NO falla por su cuenta: Gradle produce
// simplemente un APK sin firmar. Eso es peor que un error — parece que salió
// bien, y el problema no aparece hasta que alguien intenta instalarlo o subirlo.
// Así que se corta aquí, y solo cuando de verdad se pidió un release.
gradle.taskGraph.whenReady {
    val buildingRelease = allTasks.any { task ->
        task.name.contains("Release") &&
            (task.name.startsWith("assemble") || task.name.startsWith("bundle"))
    }
    if (buildingRelease && !hasReleaseKeystore) {
        throw GradleException(
            "Falta android/key.properties, así que este release saldría sin firmar.\n" +
                "Copia android/key.properties.example, genera tu llave y rellénalo.\n" +
                "Un APK sin firmar no se instala y Play lo rechaza.",
        )
    }
}

android {
    namespace = "app.nubi.nubi"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "app.nubi.nubi"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (hasReleaseKeystore) {
            create("release") {
                storeFile = rootProject.file(keystoreProperties.getProperty("storeFile"))
                storePassword = keystoreProperties.getProperty("storePassword")
                keyAlias = keystoreProperties.getProperty("keyAlias")
                keyPassword = keystoreProperties.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            // Sin `key.properties` no se firma. Antes caía en la llave de debug,
            // que viene con Flutter y por tanto es pública: un APK firmado así lo
            // puede sustituir cualquiera, y Play lo rechaza. Fallar es mejor que
            // publicar algo que no se puede actualizar nunca.
            signingConfig = if (hasReleaseKeystore) {
                signingConfigs.getByName("release")
            } else {
                null
            }

            // R8: quita el código no usado y renombra lo demás. Reduce el APK y
            // deja los nombres de clases y métodos ilegibles para quien lo abra.
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro",
            )
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
