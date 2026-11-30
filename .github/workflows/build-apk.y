name: Crear APK MultiSudoku

on:
  workflow_dispatch:
  push:
    branches:
      - main

jobs:
  build:
    runs-on: ubuntu-latest

    steps:
      - name: Descargar proyecto
        uses: actions/checkout@v4

      - name: Preparar Java
        uses: actions/setup-java@v4
        with:
          distribution: temurin
          java-version: '17'

      - name: Descomprimir proyecto
        run: |
          mkdir -p /tmp/multisudoku
          ZIP=$(find . -maxdepth 1 -name '*.zip' | head -n 1)
          unzip -q "$ZIP" -d /tmp/multisudoku
          PROJECT=$(find /tmp/multisudoku -name settings.gradle -printf '%h\n' | head -n 1)
          echo "PROJECT=$PROJECT" >> $GITHUB_ENV

      - name: Compilar APK
        run: gradle -p "$PROJECT" assembleDebug

      - name: Guardar APK
        uses: actions/upload-artifact@v4
        with:
          name: MultiSudoku-APK
          path: /tmp/multisudoku/**/app/build/outputs/apk/debug/app-debug.apk
