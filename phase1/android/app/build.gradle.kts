plugins {
    id("com.android.application")
}

android {
    namespace = "com.gozer.phase1"
    compileSdk = 34

    defaultConfig {
        applicationId = "com.gozer.phase1"
        minSdk = 24
        targetSdk = 34
        versionCode = 1
        versionName = "0.1"
    }

    buildTypes {
        release {
            isMinifyEnabled = false
        }
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
}

dependencies {
    // Intentionally empty: plain Activity APK avoids kotlin-stdlib duplicate clash.
}
