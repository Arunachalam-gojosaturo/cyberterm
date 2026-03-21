#!/usr/bin/bash
# ============================================================
#   CYBERTERM — Complete Fix & Build Script v2
#   Fixes ALL known duplicate resource errors
#   Run: /usr/bin/bash fix-and-build.sh
# ============================================================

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
echo -e "${GREEN}  ⬡  CYBERTERM BUILD FIX SCRIPT v2${RESET}"
echo -e "${CYAN}  ─────────────────────────────────────${RESET}"
echo ""

# ── STEP 1: Verify location ──────────────────────────────────
if [ ! -f "gradlew" ]; then
    err "Run from cyberterm folder!"
    err "cd ~/Downloads/cyberterm && /usr/bin/bash fix-and-build.sh"
    exit 1
fi
ok "Directory: $(pwd)"

# ── STEP 2: Set JAVA_HOME ────────────────────────────────────
info "Setting JAVA_HOME..."
for jvm in /usr/lib/jvm/java-17-openjdk /usr/lib/jvm/java-21-openjdk /usr/lib/jvm/default; do
    if [ -d "$jvm" ]; then
        export JAVA_HOME=$jvm
        break
    fi
done
export PATH=$PATH:$JAVA_HOME/bin:/opt/android-sdk/tools/bin:/opt/android-sdk/platform-tools
ok "JAVA_HOME = $JAVA_HOME"

# ── STEP 3: Fix local.properties ────────────────────────────
echo "sdk.dir=/opt/android-sdk" > local.properties
ok "local.properties set"

# ── STEP 4: Remove duplicate strings file ───────────────────
rm -f app/src/main/res/values/strings_cyber.xml
ok "Removed strings_cyber.xml"

# ── STEP 5: Write clean styles.xml ──────────────────────────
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
    </style>

    <style name="TermuxActivity.Drawer.ButtonBarStyle.Light" parent="Widget.MaterialComponents.Button.TextButton">
        <item name="android:textColor">@color/cyber_green</item>
        <item name="android:fontFamily">monospace</item>
        <item name="rippleColor">@color/cyber_green_dark</item>
    </style>

</resources>
XML
ok "styles.xml written"

# ── STEP 6: Write clean themes.xml ──────────────────────────
info "Writing clean themes.xml..."
cat > app/src/main/res/values/themes.xml << 'XML'
<?xml version="1.0" encoding="utf-8"?>
<resources>

    <style name="Theme.CyberTerm.Splash" parent="Theme.MaterialComponents.NoActionBar">
        <item name="android:windowBackground">@color/cyber_bg</item>
        <item name="android:windowFullscreen">true</item>
        <item name="android:statusBarColor">@color/cyber_bg</item>
        <item name="android:navigationBarColor">@color/cyber_bg</item>
    </style>

    <style name="Theme.TermuxApp.Light.DarkActionBar"    parent="Theme.BaseActivity.Light.DarkActionBar"/>
    <style name="Theme.TermuxApp.Light.NoActionBar"      parent="Theme.BaseActivity.Light.NoActionBar"/>
    <style name="Theme.TermuxApp.DayNight.DarkActionBar" parent="Theme.BaseActivity.DayNight.DarkActionBar"/>
    <style name="Theme.TermuxApp.DayNight.NoActionBar"   parent="Theme.BaseActivity.DayNight.NoActionBar"/>

    <style name="Theme.TermuxActivity.DayNight.NoActionBar" parent="Theme.TermuxApp.DayNight.NoActionBar">
        <item name="colorPrimary">@color/cyber_green</item>
        <item name="colorPrimaryVariant">@color/cyber_green_dark</item>
        <item name="android:windowBackground">@color/cyber_bg</item>
        <item name="android:statusBarColor">@color/cyber_bg</item>
        <item name="android:navigationBarColor">@color/cyber_bg</item>
        <item name="android:windowActionModeOverlay">true</item>
        <item name="android:windowTranslucentStatus">true</item>
        <item name="android:windowTranslucentNavigation">true</item>
        <item name="android:windowAllowReturnTransitionOverlap">true</item>
        <item name="android:windowAllowEnterTransitionOverlap">true</item>
        <item name="buttonBarButtonStyle">@style/TermuxActivity.Drawer.ButtonBarStyle.Light</item>
        <item name="termuxActivityDrawerBackground">@color/cyber_drawer_bg</item>
        <item name="termuxActivityDrawerImageTint">@color/cyber_green</item>
        <item name="extraKeysButtonTextColor">@color/cyber_keys_text</item>
        <item name="extraKeysButtonActiveTextColor">@color/cyber_cyan</item>
        <item name="extraKeysButtonBackgroundColor">@color/cyber_keys_bg</item>
        <item name="extraKeysButtonActiveBackgroundColor">@color/cyber_keys_active_bg</item>
    </style>

    <style name="CyberTerm.Drawer.ButtonStyle" parent="Widget.MaterialComponents.Button.TextButton">
        <item name="android:textColor">@color/cyber_green</item>
        <item name="android:textAllCaps">true</item>
        <item name="android:letterSpacing">0.08</item>
        <item name="rippleColor">@color/cyber_green_dark</item>
    </style>

</resources>
XML
ok "themes.xml written"

# ── STEP 7: Write clean values-night/themes.xml ─────────────
info "Writing night theme..."
mkdir -p app/src/main/res/values-night
cat > app/src/main/res/values-night/themes.xml << 'XML'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <style name="Theme.TermuxActivity.DayNight.NoActionBar"
        parent="Theme.TermuxApp.DayNight.NoActionBar">
        <item name="colorPrimary">@color/cyber_green</item>
        <item name="colorPrimaryVariant">@color/cyber_green_dark</item>
        <item name="android:windowBackground">@color/cyber_bg</item>
        <item name="android:statusBarColor">@color/cyber_bg</item>
        <item name="android:navigationBarColor">@color/cyber_bg</item>
        <item name="android:windowTranslucentStatus">true</item>
        <item name="android:windowTranslucentNavigation">true</item>
        <item name="buttonBarButtonStyle">@style/TermuxActivity.Drawer.ButtonBarStyle.Light</item>
        <item name="termuxActivityDrawerBackground">@color/cyber_drawer_bg</item>
        <item name="termuxActivityDrawerImageTint">@color/cyber_green</item>
        <item name="extraKeysButtonTextColor">@color/cyber_keys_text</item>
        <item name="extraKeysButtonActiveTextColor">@color/cyber_cyan</item>
        <item name="extraKeysButtonBackgroundColor">@color/cyber_keys_bg</item>
        <item name="extraKeysButtonActiveBackgroundColor">@color/cyber_keys_active_bg</item>
    </style>
</resources>
XML
ok "values-night/themes.xml written"

# ── STEP 8: Comment out ndkVersion ──────────────────────────
info "Disabling ndkVersion..."
sed -i 's|^\([[:space:]]*\)ndkVersion|\1//ndkVersion|g' app/build.gradle
ok "ndkVersion commented out"

# ── STEP 9: Accept SDK licenses ─────────────────────────────
info "Accepting SDK licenses..."
mkdir -p /opt/android-sdk/licenses
echo -e "\n24333f8a63b6825ea9c5514f83c2829b004d1fee" >  /opt/android-sdk/licenses/android-sdk-license
echo -e "\nd56f5187479451eabf01fb78af6dfcb131a6481e" >> /opt/android-sdk/licenses/android-sdk-license
echo -e "\n84831b9409646a918e30573bab4c9c91346d8abd" >  /opt/android-sdk/licenses/android-sdk-preview-license
echo -e "\n504667f4c0de7af1a06de9f4b1727b84351f2910" >  /opt/android-sdk/licenses/android-googletv-license
echo -e "\nd975f751698a77b662f1254ddbeed3901e976f5a" >  /opt/android-sdk/licenses/intel-android-extra-license
ok "Licenses accepted"

# ── STEP 10: Stop Gradle daemons ────────────────────────────
info "Stopping Gradle daemons..."
./gradlew --stop > /dev/null 2>&1 || true
ok "Daemons stopped"

# ── STEP 11: BUILD ───────────────────────────────────────────
echo ""
echo -e "${CYAN}  ─────────────────────────────────────${RESET}"
info "Building APK... (~3-5 mins)"
echo -e "${CYAN}  ─────────────────────────────────────${RESET}"
echo ""

./gradlew assembleDebug

# ── STEP 12: Result ──────────────────────────────────────────
echo ""
APK="app/build/outputs/apk/debug/app-debug.apk"
if [ -f "$APK" ]; then
    SIZE=$(du -sh "$APK" | cut -f1)
    echo -e "${GREEN}  ╔══════════════════════════════════════════╗${RESET}"
    echo -e "${GREEN}  ║   ✓  BUILD SUCCESSFUL                    ║${RESET}"
    echo -e "${GREEN}  ╚══════════════════════════════════════════╝${RESET}"
    echo ""
    ok "APK  → $APK"
    ok "Size → $SIZE"
    echo ""
    echo -e "${CYAN}  Install on phone:${RESET}"
    echo -e "  adb install $APK"
    echo ""
else
    err "Build failed — check errors above"
    exit 1
fi
