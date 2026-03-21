#!/usr/bin/bash
# ============================================================
#   CYBERTERM — Complete Fix & Build Script v3
#   Fixes ALL known errors including ic_foreground.xml
#   Run: /usr/bin/bash fix-and-build.sh
# ============================================================

GREEN='\033[0;32m'
CYAN='\033[0;36m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
RESET='\033[0m'

ok()   { echo -e "${GREEN}[✓]${RESET} $1"; }
info() { echo -e "${CYAN}[*]${RESET} $1"; }
err()  { echo -e "${RED}[✗]${RESET} $1"; }

echo ""
echo -e "${GREEN}  ⬡  CYBERTERM BUILD FIX SCRIPT v3${RESET}"
echo -e "${CYAN}  ─────────────────────────────────────${RESET}"
echo ""

# ── STEP 1: Verify location ──────────────────────────────────
if [ ! -f "gradlew" ]; then
    err "Run from cyberterm folder!"
    exit 1
fi
ok "Directory: $(pwd)"

# ── STEP 2: JAVA_HOME ───────────────────────────────────────
info "Setting JAVA_HOME..."
for jvm in /usr/lib/jvm/java-17-openjdk /usr/lib/jvm/java-21-openjdk /usr/lib/jvm/default; do
    [ -d "$jvm" ] && export JAVA_HOME=$jvm && break
done
export PATH=$PATH:$JAVA_HOME/bin:/opt/android-sdk/tools/bin:/opt/android-sdk/platform-tools
ok "JAVA_HOME = $JAVA_HOME"

# ── STEP 3: local.properties ────────────────────────────────
echo "sdk.dir=/opt/android-sdk" > local.properties
ok "local.properties set"

# ── STEP 4: Remove duplicate strings file ───────────────────
rm -f app/src/main/res/values/strings_cyber.xml
ok "Removed strings_cyber.xml"

# ── STEP 5: Fix ic_foreground.xml (no rect tags) ────────────
info "Fixing ic_foreground.xml..."
cat > app/src/main/res/drawable/ic_foreground.xml << 'XML'
<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp"
    android:viewportWidth="108"
    android:viewportHeight="108">

    <path
        android:fillColor="#00FF88"
        android:fillAlpha="0.15"
        android:strokeWidth="2"
        android:strokeColor="#00FF88"
        android:pathData="M54,14 L88,33 L88,71 L54,90 L20,71 L20,33 Z"/>

    <path
        android:fillColor="#00FF88"
        android:fillAlpha="0.08"
        android:strokeWidth="1.5"
        android:strokeColor="#00FF88"
        android:pathData="M54,26 L78,40 L78,68 L54,82 L30,68 L30,40 Z"/>

    <path
        android:fillColor="#00000000"
        android:strokeWidth="4"
        android:strokeColor="#00FF88"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:pathData="M36,46 L44,54 L36,62"/>

    <path
        android:fillColor="#00FF88"
        android:pathData="M48,58 L72,58 L72,64 L48,64 Z"/>

</vector>
XML
ok "ic_foreground.xml fixed"

# ── STEP 6: Clean styles.xml ────────────────────────────────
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

# ── STEP 7: Clean themes.xml ────────────────────────────────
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

# ── STEP 8: Night theme ─────────────────────────────────────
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

# ── STEP 9: Comment ndkVersion ──────────────────────────────
info "Disabling ndkVersion..."
sed -i 's|^\([[:space:]]*\)ndkVersion|\1//ndkVersion|g' app/build.gradle
ok "ndkVersion commented out"

# ── STEP 10: SDK licenses ───────────────────────────────────
info "Accepting SDK licenses..."
mkdir -p /opt/android-sdk/licenses
printf "\n24333f8a63b6825ea9c5514f83c2829b004d1fee\nd56f5187479451eabf01fb78af6dfcb131a6481e" > /opt/android-sdk/licenses/android-sdk-license
printf "\n84831b9409646a918e30573bab4c9c91346d8abd" > /opt/android-sdk/licenses/android-sdk-preview-license
printf "\n504667f4c0de7af1a06de9f4b1727b84351f2910" > /opt/android-sdk/licenses/android-googletv-license
printf "\nd975f751698a77b662f1254ddbeed3901e976f5a" > /opt/android-sdk/licenses/intel-android-extra-license
ok "Licenses accepted"

# ── STEP 11: Stop daemons ───────────────────────────────────
info "Stopping Gradle daemons..."
./gradlew --stop > /dev/null 2>&1 || true
ok "Daemons stopped"

# ── STEP 12: Clean build cache ──────────────────────────────
info "Cleaning build cache..."
./gradlew clean > /dev/null 2>&1 || true
ok "Build cache cleaned"

# ── STEP 13: BUILD ──────────────────────────────────────────
echo ""
echo -e "${CYAN}  ─────────────────────────────────────${RESET}"
info "Building APK... (~3-5 mins)"
echo -e "${CYAN}  ─────────────────────────────────────${RESET}"
echo ""

./gradlew assembleDebug

# ── STEP 14: Result ─────────────────────────────────────────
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
