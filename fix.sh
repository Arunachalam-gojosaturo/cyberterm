#!/usr/bin/bash
# ============================================================
#   CYBERTERM — Build Fix Script
#   Fixes all known build errors and compiles the APK
#   Run: /usr/bin/bash fix-and-build.sh
# ============================================================

set -e

GREEN='\033[0;32m'
CYAN='\033[0;36m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
RESET='\033[0m'

ok()   { echo -e "${GREEN}[✓]${RESET} $1"; }
info() { echo -e "${CYAN}[*]${RESET} $1"; }
warn() { echo -e "${YELLOW}[!]${RESET} $1"; }
err()  { echo -e "${RED}[✗]${RESET} $1"; }

echo ""
echo -e "${GREEN}  ⬡  CYBERTERM BUILD FIX SCRIPT${RESET}"
echo -e "${CYAN}  ─────────────────────────────────${RESET}"
echo ""

# ── STEP 1: Verify location ──────────────────────────────────
if [ ! -f "gradlew" ]; then
    err "Run this script from inside the cyberterm folder!"
    err "cd ~/Downloads/cyberterm && /usr/bin/bash fix-and-build.sh"
    exit 1
fi
ok "In correct directory: $(pwd)"

# ── STEP 2: Set JAVA_HOME ────────────────────────────────────
info "Setting JAVA_HOME..."
if [ -d "/usr/lib/jvm/java-17-openjdk" ]; then
    export JAVA_HOME=/usr/lib/jvm/java-17-openjdk
elif [ -d "/usr/lib/jvm/java-21-openjdk" ]; then
    export JAVA_HOME=/usr/lib/jvm/java-21-openjdk
elif [ -d "/usr/lib/jvm/default" ]; then
    export JAVA_HOME=/usr/lib/jvm/default
else
    export JAVA_HOME=$(dirname $(dirname $(readlink -f $(which java) 2>/dev/null || echo "/usr/bin/java")))
fi
export PATH=$PATH:$JAVA_HOME/bin:/opt/android-sdk/tools/bin:/opt/android-sdk/platform-tools
ok "JAVA_HOME = $JAVA_HOME"

# ── STEP 3: Fix local.properties ────────────────────────────
info "Setting SDK path in local.properties..."
echo "sdk.dir=/opt/android-sdk" > local.properties
ok "local.properties → sdk.dir=/opt/android-sdk"

# ── STEP 4: Remove duplicate strings_cyber.xml ───────────────
if [ -f "app/src/main/res/values/strings_cyber.xml" ]; then
    rm -f app/src/main/res/values/strings_cyber.xml
    ok "Removed duplicate strings_cyber.xml"
else
    ok "strings_cyber.xml already removed"
fi

# ── STEP 5: Fix duplicate CyberTerm style ───────────────────
info "Writing clean styles.xml..."
cat > app/src/main/res/values/styles.xml << 'XML'
<?xml version="1.0" encoding="utf-8"?>
<resources>

    <style name="CyberTerm" parent="Theme.MaterialComponents.NoActionBar">
        <item name="colorPrimary">@color/cyber_green</item>
        <item name="colorPrimaryVariant">@color/cyber_green_dark</item>
        <item name="android:windowBackground">@color/cyber_bg</item>
        <item name="android:statusBarColor">@color/cyber_bg</item>
        <item name="android:navigationBarColor">@color/cyber_bg</item>
    </style>

    <style name="CyberTerm.ExtraKeys" parent="Widget.MaterialComponents.Button.TextButton">
        <item name="android:textColor">@color/cyber_green</item>
        <item name="android:background">@color/cyber_keys_bg</item>
        <item name="android:textSize">12sp</item>
        <item name="android:fontFamily">monospace</item>
        <item name="android:minHeight">40dp</item>
        <item name="rippleColor">@color/cyber_green_dark</item>
    </style>

    <style name="CyberTerm.Settings" parent="Theme.MaterialComponents.DayNight.DarkActionBar">
        <item name="colorPrimary">@color/cyber_green</item>
        <item name="android:windowBackground">@color/cyber_bg</item>
        <item name="android:textColorPrimary">@color/cyber_text_white</item>
        <item name="android:textColorSecondary">@color/cyber_text_secondary</item>
    </style>

    <style name="CyberTerm.Drawer.ButtonStyle" parent="Widget.MaterialComponents.Button.TextButton">
        <item name="android:textColor">@color/cyber_green</item>
        <item name="android:fontFamily">monospace</item>
        <item name="rippleColor">@color/cyber_green_dark</item>
    </style>

    <style name="TermuxActivity.Drawer.ButtonBarStyle.Light" parent="Widget.MaterialComponents.Button.TextButton">
        <item name="android:textColor">@color/cyber_green</item>
        <item name="android:fontFamily">monospace</item>
        <item name="rippleColor">@color/cyber_green_dark</item>
    </style>

</resources>
XML
ok "styles.xml fixed"

# ── STEP 6: Fix ndkVersion in app/build.gradle ───────────────
info "Checking ndkVersion in app/build.gradle..."
if grep -q "^[[:space:]]*ndkVersion" app/build.gradle 2>/dev/null; then
    sed -i 's|^\([[:space:]]*\)ndkVersion|\1//ndkVersion|g' app/build.gradle
    ok "Commented out ndkVersion in app/build.gradle"
else
    ok "ndkVersion already commented or not present"
fi

# ── STEP 7: Remove broken NDK download if exists ─────────────
info "Checking for broken NDK folder..."
if [ -d "/opt/android-sdk/ndk" ]; then
    NDK_COUNT=$(ls /opt/android-sdk/ndk/ 2>/dev/null | wc -l)
    if [ "$NDK_COUNT" -gt 0 ]; then
        # Check if source.properties exists
        NDK_VERSION=$(ls /opt/android-sdk/ndk/ | head -1)
        if [ ! -f "/opt/android-sdk/ndk/$NDK_VERSION/source.properties" ]; then
            warn "Broken NDK found at /opt/android-sdk/ndk/$NDK_VERSION"
            rm -rf "/opt/android-sdk/ndk/$NDK_VERSION"
            ok "Removed broken NDK folder"
        else
            ok "NDK looks healthy"
        fi
    fi
else
    ok "No NDK folder — will download if needed"
fi

# ── STEP 8: Accept SDK licenses manually ─────────────────────
info "Accepting SDK licenses..."
mkdir -p /opt/android-sdk/licenses
echo -e "\n24333f8a63b6825ea9c5514f83c2829b004d1fee" > /opt/android-sdk/licenses/android-sdk-license
echo -e "\nd56f5187479451eabf01fb78af6dfcb131a6481e" >> /opt/android-sdk/licenses/android-sdk-license
echo -e "\n84831b9409646a918e30573bab4c9c91346d8abd" > /opt/android-sdk/licenses/android-sdk-preview-license
echo -e "\n504667f4c0de7af1a06de9f4b1727b84351f2910" > /opt/android-sdk/licenses/android-googletv-license
echo -e "\n33b6a2b64607f11b759f320ef9dff4ae5c47d97a" > /opt/android-sdk/licenses/android-sdk-arm-dbtool-license
echo -e "\nd975f751698a77b662f1254ddbeed3901e976f5a" > /opt/android-sdk/licenses/intel-android-extra-license
echo -e "\n6985b4f541773181b0d35ef911955e3b4b9cf8e8" > /opt/android-sdk/licenses/mips-android-sysimage-license
ok "SDK licenses accepted"

# ── STEP 9: Stop old Gradle daemons ──────────────────────────
info "Stopping old Gradle daemons..."
./gradlew --stop > /dev/null 2>&1 || true
ok "Gradle daemons stopped"

# ── STEP 10: Build ───────────────────────────────────────────
echo ""
echo -e "${CYAN}  ─────────────────────────────────${RESET}"
info "Starting build... (this may take 3-5 mins)"
echo -e "${CYAN}  ─────────────────────────────────${RESET}"
echo ""

./gradlew assembleDebug

# ── STEP 11: Show APK location ───────────────────────────────
echo ""
if [ -f "app/build/outputs/apk/debug/app-debug.apk" ]; then
    APK_SIZE=$(du -sh app/build/outputs/apk/debug/app-debug.apk | cut -f1)
    echo -e "${GREEN}  ╔════════════════════════════════════════╗${RESET}"
    echo -e "${GREEN}  ║   BUILD SUCCESSFUL ✓                   ║${RESET}"
    echo -e "${GREEN}  ╚════════════════════════════════════════╝${RESET}"
    echo ""
    ok "APK: app/build/outputs/apk/debug/app-debug.apk"
    ok "Size: $APK_SIZE"
    echo ""
    echo -e "${CYAN}  Install on phone:${RESET}"
    echo -e "  adb install app/build/outputs/apk/debug/app-debug.apk"
    echo ""
else
    err "Build failed — check errors above"
    exit 1
fi
