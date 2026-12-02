import java.util.Properties

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// The upload key stays outside git: android/key.properties (see
// key.properties.example) points at the .jks file kept off the repository.
val keystorePropertiesFile = rootProject.file("key.properties")
val keystoreProperties = Properties().apply {
    if (keystorePropertiesFile.exists()) {
        keystorePropertiesFile.inputStream().use { load(it) }
    }
}

android {
    namespace = "nvt.xaypos.app"
    // Google Play requires API 36 for new apps and updates from 31/8/2026.
    compileSdk = 36
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "nvt.xaypos.app"
        // Android 7.0+ (API 24): avoids legacy extractNativeLibs="true" packaging
        // and aligns cleanly with Android 15+ 16 KB page size requirements.
        minSdk = maxOf(flutter.minSdkVersion, 24)
        targetSdk = 36
        // Both come from `version:` in pubspec.yaml; never set them here.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (keystorePropertiesFile.exists()) {
            create("release") {
                storeFile = file(keystoreProperties.getProperty("storeFile"))
                storePassword = keystoreProperties.getProperty("storePassword")
                keyAlias = keystoreProperties.getProperty("keyAlias")
                keyPassword = keystoreProperties.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            // Never the debug key: Google Play rejects it, and a debug-signed
            // install can never be updated by the real build.
            signingConfig = signingConfigs.findByName("release")
            ndk {
                // Bundled into the AAB so Google Play can symbolicate native crashes/ANRs.
                debugSymbolLevel = "SYMBOL_TABLE"
            }
        }
    }
}

// Fails at packaging (after R8 has run) instead of shipping an unsigned build.
tasks.matching { it.name == "packageRelease" || it.name == "signReleaseBundle" }
    .configureEach {
        doFirst {
            check(keystorePropertiesFile.exists()) {
                "android/key.properties is missing: release builds must be " +
                    "signed with the upload key (see android/key.properties.example)."
            }
        }
    }

flutter {
    source = "../.."
}
