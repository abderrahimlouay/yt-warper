plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "io.github.abderrahimlouay.yt_warper"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "io.github.abderrahimlouay.yt_warper"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // Release APKs (GitHub Releases) are signed with the developer
            // machine's debug keystore so existing installs keep updating
            // (ADR-019, docs/DEVELOPMENT_SETUP.md §4).
            signingConfig = signingConfigs.getByName("debug")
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

dependencies {
    // FileProvider for sharing a Wrapped card image (user-initiated). Already
    // on the classpath through the Flutter embedding; declared to compile
    // against it. Same version as resolved transitively.
    implementation("androidx.core:core:1.13.1")
    // On-device embeddings (Phase 3, ADR-009). Apache-2.0; no permissions;
    // ships arm64-v8a and x86_64 native code only. Models are user-imported.
    // litert-api pulls in Google Play's ai-delivery (Play-hosted model
    // download, with Play Services and WorkManager). The app never downloads
    // models (ADR-002), and WorkManager's stripped database crashed release
    // builds at startup, so that whole chain is excluded.
    implementation("com.google.ai.edge.litertlm:litertlm-android:0.20.1") {
        exclude(group = "com.google.android.play")
        exclude(group = "com.google.android.gms")
        exclude(group = "androidx.work")
    }
}

// ---------------------------------------------------------------------------
// ADR-002: release builds must not declare any network permission.
// Runs after the release manifest is merged (app + all library manifests) and
// fails the build if a forbidden permission survived the tools:node="remove"
// markers in src/release/AndroidManifest.xml.
// ---------------------------------------------------------------------------
val forbiddenReleasePermissions = listOf(
    "android.permission.INTERNET",
    "android.permission.ACCESS_NETWORK_STATE",
    "android.permission.ACCESS_WIFI_STATE",
    "android.permission.CHANGE_NETWORK_STATE",
)

tasks.configureEach {
    if (name == "processReleaseMainManifest" || name == "processReleaseManifest") {
        doLast {
            val manifests = outputs.files.asFileTree.matching { include("**/AndroidManifest.xml") }.files
            if (manifests.isEmpty()) {
                throw GradleException("ADR-002 check: no merged release manifest found in outputs of $name")
            }
            for (manifest in manifests) {
                val text = manifest.readText()
                val found = forbiddenReleasePermissions.filter { text.contains("\"$it\"") }
                if (found.isNotEmpty()) {
                    throw GradleException(
                        "ADR-002 violated: merged release manifest $manifest declares $found. " +
                            "Find the dependency that adds it and remove it (docs/PRIVACY_AND_SECURITY.md §6).",
                    )
                }
            }
            logger.lifecycle("ADR-002 check passed: no network permissions in ${manifests.size} merged release manifest(s).")
        }
    }
}
