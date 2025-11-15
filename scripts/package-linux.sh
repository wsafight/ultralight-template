#!/bin/bash
# Linux packaging script

set -e

APP_NAME="UltralightApp"
BUILD_DIR="build"
PACKAGE_DIR="package"
VERSION=${1:-"1.0.0"}

echo "Packaging ${APP_NAME} for Linux..."

# Create package directory
mkdir -p ${PACKAGE_DIR}/${APP_NAME}-linux-x64

# Copy executable
cp ${BUILD_DIR}/${APP_NAME} ${PACKAGE_DIR}/${APP_NAME}-linux-x64/

# Copy assets
cp -r assets ${PACKAGE_DIR}/${APP_NAME}-linux-x64/

# Copy Ultralight libraries
if [ -d "SDK/bin" ]; then
    cp -r SDK/bin/* ${PACKAGE_DIR}/${APP_NAME}-linux-x64/
fi

# Create run script
cat > ${PACKAGE_DIR}/${APP_NAME}-linux-x64/run.sh << 'EOF'
#!/bin/bash
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cd "$DIR"
export LD_LIBRARY_PATH="$DIR:$LD_LIBRARY_PATH"
./UltralightApp
EOF

chmod +x ${PACKAGE_DIR}/${APP_NAME}-linux-x64/run.sh

# Create tarball
cd ${PACKAGE_DIR}
tar -czf ${APP_NAME}-linux-x64-${VERSION}.tar.gz ${APP_NAME}-linux-x64

echo "Package created: ${PACKAGE_DIR}/${APP_NAME}-linux-x64-${VERSION}.tar.gz"
