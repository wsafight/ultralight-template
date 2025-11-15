#!/bin/bash
# macOS packaging script

set -e

APP_NAME="UltralightApp"
BUILD_DIR="build"
PACKAGE_DIR="package"
VERSION=${1:-"1.0.0"}

echo "Packaging ${APP_NAME} for macOS..."

# Create .app bundle
BUNDLE_DIR="${PACKAGE_DIR}/${APP_NAME}.app"
mkdir -p ${BUNDLE_DIR}/Contents/MacOS
mkdir -p ${BUNDLE_DIR}/Contents/Resources

# Copy executable
cp ${BUILD_DIR}/${APP_NAME} ${BUNDLE_DIR}/Contents/MacOS/

# Copy assets
cp -r assets ${BUNDLE_DIR}/Contents/Resources/

# Copy Ultralight frameworks
if [ -d "SDK/bin" ]; then
    mkdir -p ${BUNDLE_DIR}/Contents/Frameworks
    cp -r SDK/bin/* ${BUNDLE_DIR}/Contents/Frameworks/
fi

# Create Info.plist
cat > ${BUNDLE_DIR}/Contents/Info.plist << EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleDevelopmentRegion</key>
    <string>en</string>
    <key>CFBundleExecutable</key>
    <string>${APP_NAME}</string>
    <key>CFBundleIdentifier</key>
    <string>com.example.${APP_NAME}</string>
    <key>CFBundleInfoDictionaryVersion</key>
    <string>6.0</string>
    <key>CFBundleName</key>
    <string>${APP_NAME}</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>CFBundleShortVersionString</key>
    <string>${VERSION}</string>
    <key>CFBundleVersion</key>
    <string>${VERSION}</string>
    <key>LSMinimumSystemVersion</key>
    <string>10.13</string>
    <key>NSHighResolutionCapable</key>
    <true/>
</dict>
</plist>
EOF

# Make executable
chmod +x ${BUNDLE_DIR}/Contents/MacOS/${APP_NAME}

# Create DMG (optional, requires create-dmg or hdiutil)
# For now, just create a tarball
cd ${PACKAGE_DIR}
tar -czf ${APP_NAME}-macos-x64-${VERSION}.tar.gz ${APP_NAME}.app

echo "Package created: ${PACKAGE_DIR}/${APP_NAME}-macos-x64-${VERSION}.tar.gz"
