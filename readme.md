# Required Build and Host-Side Verification Commands
# (If cross-compiling from x86_64, export CROSS_COMPILE=aarch64-linux-gnu- first)

1. make clean
2. make
3. file hello libmessage.so
4. ${CROSS_COMPILE}readelf -d hello
5. ${CROSS_COMPILE}readelf -sW hello
6. ${CROSS_COMPILE}readelf -sW libmessage.so

# Optional ARM64 Target Execution Command (do not run on an x86_64 host)
1. ./hello