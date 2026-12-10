name: Build APK

on:
  workflow_dispatch:
  push:
    branches: [ "main" ]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout code
        uses: actions/checkout@v4

      - name: Run build script
        run: |
          chmod +x android/build.sh
          ./android/build.sh

      - name: Upload APK artifact
        uses: actions/upload-artifact@v4
        with:
          name: voryax-apk
          path: "**/*.apk"
