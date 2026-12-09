name: Build APK
on:
  workflow_dispatch:
  push:
    branches: [main, master]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-java@v4
        with:
          distribution: temurin
          java-version: 17
      - uses: gradle/actions/setup-gradle@v4
        with:
          gradle-version: 8.7
      - name: Arrange project
        run: |
          mkdir -p app/src/main/java/com/ump/game app/src/main/assets app/src/main/res/drawable
          [ -f AndroidManifest.xml ] && mv AndroidManifest.xml app/src/main/ || true
          [ -f MainActivity.java ] && mv MainActivity.java app/src/main/java/com/ump/game/ || true
          [ -f index.html ] && mv index.html app/src/main/assets/ || true
          [ -f ic_launcher.xml ] && mv ic_launcher.xml app/src/main/res/drawable/ || true
          cat > settings.gradle <<'EOF'
          pluginManagement { repositories { google(); mavenCentral(); gradlePluginPortal() } }
          dependencyResolutionManagement { repositories { google(); mavenCentral() } }
          rootProject.name = "UmpGame"
          include ':app'
          EOF
          cat > build.gradle <<'EOF'
          plugins { id 'com.android.application' version '8.5.2' apply false }
          EOF
          cat > app/build.gradle <<'EOF'
          plugins { id 'com.android.application' }
          android {
              namespace 'com.ump.game'
              compileSdk 34
              defaultConfig { applicationId 'com.ump.game'; minSdk 21; targetSdk 34; versionCode 1; versionName '1.0' }
              compileOptions { sourceCompatibility JavaVersion.VERSION_17; targetCompatibility JavaVersion.VERSION_17 }
          }
          EOF
      - run: gradle assembleDebug --no-daemon
      - uses: actions/upload-artifact@v4
        with:
          name: ump-game-apk
          path: app/build/outputs/apk/debug/app-debug.apk
