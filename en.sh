
#!/usr/bin/bash
# ============================================================
#   CYBERTERM — Enhancement Patch Script v4
#   - Full green hacker terminal colors
#   - Neofetch-style startup MOTD
#   - About panel in drawer with your details
#   - Enhanced drawer UI
#   - Terminal color scheme patch
#   Run: /usr/bin/bash enhance.sh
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
echo -e "${GREEN}  ⬡  CYBERTERM ENHANCEMENT PATCH v4${RESET}"
echo -e "${CYAN}  ──────────────────────────────────────${RESET}"
echo ""

[ ! -f "gradlew" ] && err "Run from cyberterm folder!" && exit 1
ok "Directory: $(pwd)"

# ── JAVA + SDK ───────────────────────────────────────────────
for jvm in /usr/lib/jvm/java-17-openjdk /usr/lib/jvm/java-21-openjdk /usr/lib/jvm/default; do
    [ -d "$jvm" ] && export JAVA_HOME=$jvm && break
done
export PATH=$PATH:$JAVA_HOME/bin:/opt/android-sdk/tools/bin:/opt/android-sdk/platform-tools
echo "sdk.dir=/opt/android-sdk" > local.properties
ok "JAVA_HOME + SDK set"

# ══════════════════════════════════════════════════════════════
# 1. TERMINAL COLOR SCHEME — Full green hacker palette
# ══════════════════════════════════════════════════════════════
info "Patching terminal color scheme..."
mkdir -p app/src/main/assets

cat > app/src/main/assets/colors.properties << 'EOF'
# CYBERTERM — Full Hacker Green Terminal Color Scheme
# Arunachalam (gojosaturo) — Vellore, Tamil Nadu

# Background / Foreground
background=#000D0A
foreground=#00FF88

# Cursor
cursor=#00FF88
cursorStyle=block

# Selection
color_selection=#003322

# ── 16 ANSI Colors ──────────────────────────────────────────
# Black
color0=#001A0F
color8=#004422

# Red
color1=#FF2020
color9=#FF5555

# Green (primary)
color2=#00CC66
color10=#00FF88

# Yellow
color3=#CCAA00
color11=#FFD700

# Blue
color4=#0088FF
color12=#00CCFF

# Magenta
color5=#9933FF
color13=#BB66FF

# Cyan
color6=#00BBCC
color14=#00EEFF

# White
color7=#88BBAA
color15=#CCFFE8
EOF
ok "Terminal color scheme → full green"

# ══════════════════════════════════════════════════════════════
# 2. NEOFETCH-STYLE MOTD — Shown on every session start
# ══════════════════════════════════════════════════════════════
info "Writing neofetch MOTD..."
mkdir -p app/src/main/assets

cat > app/src/main/assets/motd.sh << 'MOTD'
#!/data/data/com.termux/files/usr/bin/bash
# CYBERTERM — Neofetch-style startup
# Arunachalam (gojosaturo)

G='\033[0;32m'
C='\033[0;36m'
Y='\033[1;33m'
W='\033[1;37m'
D='\033[2m'
R='\033[0m'

USER=$(whoami 2>/dev/null || echo "root")
HOSTNAME=$(hostname 2>/dev/null || echo "android")
KERNEL=$(uname -r 2>/dev/null || echo "linux")
ARCH=$(uname -m 2>/dev/null || echo "arm64")
SHELL_NAME=$(basename $SHELL 2>/dev/null || echo "bash")
DATE=$(date "+%Y-%m-%d %H:%M")
UPTIME=$(uptime -p 2>/dev/null | sed 's/up //' || echo "always on")
MEM_TOTAL=$(free -m 2>/dev/null | awk '/Mem:/{print $2}' || echo "?")
MEM_USED=$(free -m 2>/dev/null | awk '/Mem:/{print $3}' || echo "?")
STORAGE=$(df -h /data 2>/dev/null | awk 'NR==2{print $3"/"$2}' || echo "?")
PACKAGES=$(dpkg -l 2>/dev/null | wc -l || echo "?")

echo ""
echo -e "${G}  ⬡  ██████╗ ██╗   ██╗██████╗ ███████╗██████╗${R}"
echo -e "${G}     ██╔════╝╚██╗ ██╔╝██╔══██╗██╔════╝██╔══██╗${R}"
echo -e "${G}     ██║      ╚████╔╝ ██████╔╝█████╗  ██████╔╝${R}"
echo -e "${G}     ██║       ╚██╔╝  ██╔══██╗██╔══╝  ██╔══██╗${R}"
echo -e "${G}     ╚██████╗   ██║   ██████╔╝███████╗██║  ██║${R}"
echo -e "${G}      ╚═════╝   ╚═╝   ╚═════╝ ╚══════╝╚═╝  ╚═╝${R}"
echo ""
echo -e "${D}  ─────────────────────────────────────────────${R}"
echo -e "${G}  user     ${R}${W}$USER${R}${D}@${R}${W}$HOSTNAME${R}"
echo -e "${G}  os       ${R}Android + CyberTerm"
echo -e "${G}  kernel   ${R}$KERNEL"
echo -e "${G}  arch     ${R}$ARCH"
echo -e "${G}  shell    ${R}$SHELL_NAME"
echo -e "${G}  memory   ${R}${MEM_USED}MB / ${MEM_TOTAL}MB"
echo -e "${G}  storage  ${R}$STORAGE"
echo -e "${G}  packages ${R}$PACKAGES"
echo -e "${G}  uptime   ${R}$UPTIME"
echo -e "${G}  time     ${R}$DATE"
echo -e "${D}  ─────────────────────────────────────────────${R}"
echo -e "${Y}  built by ${R}Arunachalam ${D}(gojosaturo)${R}"
echo -e "${D}  \"root access to every problem. no sudo needed.\"${R}"
echo ""
MOTD
ok "Neofetch MOTD written"

# ══════════════════════════════════════════════════════════════
# 3. DRAWER LAYOUT — Add About button + enhanced UI
# ══════════════════════════════════════════════════════════════
info "Enhancing drawer with About button..."

cat > app/src/main/res/layout/activity_termux.xml << 'XML'
<?xml version="1.0" encoding="utf-8"?>
<com.termux.app.terminal.TermuxActivityRootView
    xmlns:android="http://schemas.android.com/apk/res/android"
    xmlns:app="http://schemas.android.com/apk/res-auto"
    xmlns:tools="http://schemas.android.com/tools"
    android:id="@+id/activity_termux_root_view"
    android:layout_width="match_parent"
    android:layout_height="match_parent"
    android:orientation="vertical"
    android:fitsSystemWindows="true"
    android:background="@color/cyber_bg">

    <RelativeLayout
        android:id="@+id/activity_termux_root_relative_layout"
        android:layout_width="match_parent"
        android:layout_height="0dp"
        android:layout_weight="1"
        android:layout_marginHorizontal="2dp"
        android:layout_marginVertical="0dp">

        <androidx.drawerlayout.widget.DrawerLayout
            android:id="@+id/drawer_layout"
            android:layout_width="match_parent"
            android:layout_alignParentTop="true"
            android:layout_above="@+id/terminal_toolbar_view_pager"
            android:layout_height="match_parent">

            <!-- ── TERMINAL VIEW ── -->
            <com.termux.view.TerminalView
                android:id="@+id/terminal_view"
                android:layout_width="match_parent"
                android:layout_height="match_parent"
                android:defaultFocusHighlightEnabled="false"
                android:focusableInTouchMode="true"
                android:scrollbarThumbVertical="@drawable/terminal_scroll_shape"
                android:scrollbars="vertical"
                android:background="@color/cyber_bg"
                tools:ignore="UnusedAttribute"/>

            <!-- ── HACKER SIDE DRAWER ── -->
            <LinearLayout
                android:id="@+id/left_drawer"
                android:layout_width="270dp"
                android:layout_height="match_parent"
                android:layout_gravity="start"
                android:orientation="vertical"
                android:background="@color/cyber_drawer_bg">

                <!-- ── HEADER ── -->
                <LinearLayout
                    android:layout_width="match_parent"
                    android:layout_height="wrap_content"
                    android:orientation="vertical"
                    android:paddingTop="36dp"
                    android:paddingBottom="10dp"
                    android:paddingHorizontal="14dp"
                    android:background="@color/cyber_drawer_bg">

                    <!-- Title row -->
                    <LinearLayout
                        android:layout_width="match_parent"
                        android:layout_height="wrap_content"
                        android:orientation="horizontal"
                        android:gravity="center_vertical">

                        <TextView
                            android:layout_width="0dp"
                            android:layout_height="wrap_content"
                            android:layout_weight="1"
                            android:text="⬡ CYBERTERM"
                            android:textColor="@color/cyber_green"
                            android:textSize="16sp"
                            android:textStyle="bold"
                            android:fontFamily="monospace"
                            android:letterSpacing="0.15"/>

                        <ImageButton
                            android:id="@+id/settings_button"
                            android:layout_width="36dp"
                            android:layout_height="36dp"
                            android:src="@drawable/ic_settings"
                            android:background="@null"
                            android:contentDescription="@string/action_open_settings"
                            android:padding="4dp"
                            app:tint="@color/cyber_green"/>
                    </LinearLayout>

                    <!-- User info line -->
                    <TextView
                        android:layout_width="match_parent"
                        android:layout_height="wrap_content"
                        android:text="root@android · arch linux"
                        android:textColor="@color/cyber_text_secondary"
                        android:textSize="10sp"
                        android:fontFamily="monospace"
                        android:paddingTop="3dp"/>

                    <!-- Status line -->
                    <TextView
                        android:layout_width="match_parent"
                        android:layout_height="wrap_content"
                        android:text="uid=0(root) | gojosaturo"
                        android:textColor="@color/cyber_text_dim"
                        android:textSize="9sp"
                        android:fontFamily="monospace"
                        android:paddingTop="2dp"/>

                    <!-- Divider -->
                    <View
                        android:layout_width="match_parent"
                        android:layout_height="1dp"
                        android:background="@color/cyber_border"
                        android:layout_marginTop="10dp"/>

                    <!-- Sessions label -->
                    <TextView
                        android:layout_width="match_parent"
                        android:layout_height="wrap_content"
                        android:text="▸ ACTIVE SESSIONS"
                        android:textColor="@color/cyber_text_secondary"
                        android:textSize="9sp"
                        android:fontFamily="monospace"
                        android:letterSpacing="0.12"
                        android:paddingTop="10dp"
                        android:paddingBottom="4dp"/>
                </LinearLayout>

                <!-- Session list -->
                <ListView
                    android:id="@+id/terminal_sessions_list"
                    android:layout_width="match_parent"
                    android:layout_height="0dp"
                    android:layout_weight="1"
                    android:choiceMode="singleChoice"
                    android:longClickable="true"
                    android:divider="@color/cyber_border"
                    android:dividerHeight="1dp"
                    android:background="@color/cyber_drawer_bg"/>

                <!-- Divider -->
                <View
                    android:layout_width="match_parent"
                    android:layout_height="1dp"
                    android:background="@color/cyber_border"/>

                <!-- About section -->
                <LinearLayout
                    android:layout_width="match_parent"
                    android:layout_height="wrap_content"
                    android:orientation="vertical"
                    android:background="@color/cyber_bg_surface"
                    android:paddingHorizontal="14dp"
                    android:paddingVertical="10dp">

                    <TextView
                        android:layout_width="match_parent"
                        android:layout_height="wrap_content"
                        android:text="▸ ABOUT"
                        android:textColor="@color/cyber_text_secondary"
                        android:textSize="9sp"
                        android:fontFamily="monospace"
                        android:letterSpacing="0.12"
                        android:paddingBottom="6dp"/>

                    <TextView
                        android:layout_width="match_parent"
                        android:layout_height="wrap_content"
                        android:text="Arunachalam"
                        android:textColor="@color/cyber_green"
                        android:textSize="13sp"
                        android:fontFamily="monospace"
                        android:textStyle="bold"/>

                    <TextView
                        android:layout_width="match_parent"
                        android:layout_height="wrap_content"
                        android:text="alias: gojosaturo"
                        android:textColor="@color/cyber_text_secondary"
                        android:textSize="10sp"
                        android:fontFamily="monospace"/>

                    <TextView
                        android:layout_width="match_parent"
                        android:layout_height="wrap_content"
                        android:text="Vellore, Tamil Nadu 🇮🇳"
                        android:textColor="@color/cyber_text_secondary"
                        android:textSize="10sp"
                        android:fontFamily="monospace"
                        android:paddingTop="2dp"/>

                    <TextView
                        android:layout_width="match_parent"
                        android:layout_height="wrap_content"
                        android:text="Linux · AI · Android · Cyber"
                        android:textColor="@color/cyber_cyan"
                        android:textSize="10sp"
                        android:fontFamily="monospace"
                        android:paddingTop="2dp"/>

                    <TextView
                        android:layout_width="match_parent"
                        android:layout_height="wrap_content"
                        android:text="github.com/Arunachalam-gojosaturo"
                        android:textColor="@color/cyber_text_dim"
                        android:textSize="9sp"
                        android:fontFamily="monospace"
                        android:paddingTop="2dp"/>
                </LinearLayout>

                <!-- Divider -->
                <View
                    android:layout_width="match_parent"
                    android:layout_height="1dp"
                    android:background="@color/cyber_border"/>

                <!-- Action buttons -->
                <LinearLayout
                    style="?android:attr/buttonBarStyle"
                    android:layout_width="match_parent"
                    android:layout_height="wrap_content"
                    android:orientation="horizontal"
                    android:background="@color/cyber_drawer_bg"
                    android:paddingVertical="4dp">

                    <com.google.android.material.button.MaterialButton
                        android:id="@+id/toggle_keyboard_button"
                        style="?android:attr/buttonBarButtonStyle"
                        android:layout_width="match_parent"
                        android:layout_height="42dp"
                        android:layout_weight="1"
                        android:text="⌨ KBD"
                        android:textColor="@color/cyber_green"
                        android:textSize="11sp"
                        android:fontFamily="monospace"
                        android:letterSpacing="0.06"/>

                    <com.google.android.material.button.MaterialButton
                        android:id="@+id/new_session_button"
                        style="?android:attr/buttonBarButtonStyle"
                        android:layout_width="match_parent"
                        android:layout_height="42dp"
                        android:layout_weight="1"
                        android:text="[ + ] NEW"
                        android:textColor="@color/cyber_cyan"
                        android:textSize="11sp"
                        android:fontFamily="monospace"
                        android:letterSpacing="0.06"/>

                </LinearLayout>

            </LinearLayout>
        </androidx.drawerlayout.widget.DrawerLayout>

        <!-- Extra keys toolbar -->
        <androidx.viewpager.widget.ViewPager
            android:id="@+id/terminal_toolbar_view_pager"
            android:visibility="gone"
            android:layout_width="match_parent"
            android:layout_height="40dp"
            android:background="@color/cyber_keys_bg"
            android:layout_alignParentBottom="true"/>

    </RelativeLayout>

    <View
        android:id="@+id/activity_termux_bottom_space_view"
        android:layout_width="match_parent"
        android:layout_height="1dp"
        android:background="@color/cyber_border"/>

</com.termux.app.terminal.TermuxActivityRootView>
XML
ok "Drawer layout enhanced with About section"

# ══════════════════════════════════════════════════════════════
# 4. SESSION LIST ITEM — Green hacker style
# ══════════════════════════════════════════════════════════════
info "Updating session list item..."
cat > app/src/main/res/layout/item_terminal_sessions_list.xml << 'XML'
<?xml version="1.0" encoding="utf-8"?>
<LinearLayout xmlns:android="http://schemas.android.com/apk/res/android"
    android:layout_width="match_parent"
    android:layout_height="wrap_content"
    android:orientation="horizontal"
    android:gravity="center_vertical"
    android:background="@color/cyber_session_inactive"
    android:paddingStart="14dp"
    android:paddingEnd="10dp"
    android:paddingVertical="11dp">

    <TextView
        android:id="@+id/session_indicator"
        android:layout_width="wrap_content"
        android:layout_height="wrap_content"
        android:text="▸ "
        android:textColor="@color/cyber_green"
        android:textSize="11sp"
        android:fontFamily="monospace"/>

    <com.google.android.material.textview.MaterialTextView
        android:id="@+id/session_title"
        android:layout_width="0dp"
        android:layout_height="wrap_content"
        android:layout_weight="1"
        android:ellipsize="marquee"
        android:singleLine="true"
        android:textColor="@color/cyber_text_white"
        android:textSize="13sp"
        android:fontFamily="monospace"
        android:letterSpacing="0.03"/>

</LinearLayout>
XML
ok "Session list item updated"

# ══════════════════════════════════════════════════════════════
# 5. COLORS — Add missing cyber_session_inactive
# ══════════════════════════════════════════════════════════════
info "Patching colors.xml..."
cat > app/src/main/res/values/colors.xml << 'XML'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <color name="cyber_green">#00FF88</color>
    <color name="cyber_green_dim">#00CC66</color>
    <color name="cyber_green_dark">#003d1f</color>
    <color name="cyber_cyan">#00D4FF</color>
    <color name="cyber_cyan_dim">#0099BB</color>
    <color name="cyber_red">#FF2020</color>
    <color name="cyber_amber">#F59E0B</color>
    <color name="cyber_bg">#000D0A</color>
    <color name="cyber_bg_mid">#001A10</color>
    <color name="cyber_bg_surface">#0A1A12</color>
    <color name="cyber_bg_elevated">#0D2018</color>
    <color name="cyber_drawer_bg">#050F08</color>
    <color name="cyber_text_primary">#00FF88</color>
    <color name="cyber_text_secondary">#00AA55</color>
    <color name="cyber_text_dim">#006633</color>
    <color name="cyber_text_white">#CCFFE8</color>
    <color name="cyber_border">#00FF8833</color>
    <color name="cyber_border_bright">#00FF88AA</color>
    <color name="cyber_session_active">#1A00FF88</color>
    <color name="cyber_session_inactive">#00000000</color>
    <color name="cyber_keys_bg">#020E08</color>
    <color name="cyber_keys_text">#00FF88</color>
    <color name="cyber_keys_active_text">#00D4FF</color>
    <color name="cyber_keys_active_bg">#003322</color>
    <color name="black">#FF000000</color>
    <color name="white">#FFFFFFFF</color>
    <color name="red_400">#FFEF5350</color>
    <color name="grey_500">#FF9E9E9E</color>
</resources>
XML
ok "colors.xml patched"

# ══════════════════════════════════════════════════════════════
# 6. FIX ALL PREVIOUS ISSUES (from v3)
# ══════════════════════════════════════════════════════════════
info "Applying all previous fixes..."

# Fix settings layout ID
sed -i 's/settings_activity_fragment_container/settings/g' \
    app/src/main/res/layout/activity_settings.xml 2>/dev/null || true

# Comment ndkVersion
sed -i 's|^\([[:space:]]*\)ndkVersion|\1//ndkVersion|g' app/build.gradle

# SDK licenses
mkdir -p /opt/android-sdk/licenses
printf "\n24333f8a63b6825ea9c5514f83c2829b004d1fee\nd56f5187479451eabf01fb78af6dfcb131a6481e" \
    > /opt/android-sdk/licenses/android-sdk-license
printf "\n84831b9409646a918e30573bab4c9c91346d8abd" \
    > /opt/android-sdk/licenses/android-sdk-preview-license

# Fix ic_foreground.xml
cat > app/src/main/res/drawable/ic_foreground.xml << 'XML'
<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="108dp"
    android:height="108dp"
    android:viewportWidth="108"
    android:viewportHeight="108">
    <path android:fillColor="#00FF88" android:fillAlpha="0.15"
        android:strokeWidth="2" android:strokeColor="#00FF88"
        android:pathData="M54,14 L88,33 L88,71 L54,90 L20,71 L20,33 Z"/>
    <path android:fillColor="#00FF88" android:fillAlpha="0.08"
        android:strokeWidth="1.5" android:strokeColor="#00FF88"
        android:pathData="M54,26 L78,40 L78,68 L54,82 L30,68 L30,40 Z"/>
    <path android:fillColor="#00000000"
        android:strokeWidth="4" android:strokeColor="#00FF88"
        android:strokeLineCap="round" android:strokeLineJoin="round"
        android:pathData="M36,46 L44,54 L36,62"/>
    <path android:fillColor="#00FF88"
        android:pathData="M48,58 L72,58 L72,64 L48,64 Z"/>
</vector>
XML

# Clean styles
cat > app/src/main/res/values/styles.xml << 'XML'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <style name="CyberTerm" parent="Theme.MaterialComponents.NoActionBar">
        <item name="colorPrimary">@color/cyber_green</item>
        <item name="colorPrimaryVariant">@color/cyber_green_dark</item>
        <item name="android:windowBackground">@color/cyber_bg</item>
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

# Clean themes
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
        <item name="rippleColor">@color/cyber_green_dark</item>
    </style>
</resources>
XML

# Night theme
mkdir -p app/src/main/res/values-night
cat > app/src/main/res/values-night/themes.xml << 'XML'
<?xml version="1.0" encoding="utf-8"?>
<resources>
    <style name="Theme.TermuxActivity.DayNight.NoActionBar" parent="Theme.TermuxApp.DayNight.NoActionBar">
        <item name="colorPrimary">@color/cyber_green</item>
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

ok "All previous fixes applied"

# ══════════════════════════════════════════════════════════════
# 7. STOP DAEMONS + CLEAN + BUILD
# ══════════════════════════════════════════════════════════════
info "Stopping Gradle daemons..."
./gradlew --stop > /dev/null 2>&1 || true
ok "Daemons stopped"

info "Cleaning build cache..."
./gradlew clean > /dev/null 2>&1 || true
ok "Cache cleaned"

echo ""
echo -e "${CYAN}  ──────────────────────────────────────${RESET}"
info "Building APK... (~3-5 mins)"
echo -e "${CYAN}  ──────────────────────────────────────${RESET}"
echo ""

./gradlew assembleDebug

# ══════════════════════════════════════════════════════════════
# 8. RESULT
# ══════════════════════════════════════════════════════════════
echo ""
APK=$(find app/build/outputs/apk/debug/ -name "*arm64*.apk" | head -1)
UNIV=$(find app/build/outputs/apk/debug/ -name "*universal*.apk" | head -1)

if [ -n "$APK" ] || [ -n "$UNIV" ]; then
    FINAL=${APK:-$UNIV}
    SIZE=$(du -sh "$FINAL" | cut -f1)
    echo -e "${GREEN}  ╔══════════════════════════════════════════════╗${RESET}"
    echo -e "${GREEN}  ║   ✓  BUILD SUCCESSFUL                        ║${RESET}"
    echo -e "${GREEN}  ╚══════════════════════════════════════════════╝${RESET}"
    echo ""
    ok "APK  → $FINAL"
    ok "Size → $SIZE"
    echo ""
    echo -e "${CYAN}  ── NEW FEATURES ─────────────────────────────${RESET}"
    echo -e "  ${GREEN}✓${RESET}  Full green terminal color scheme"
    echo -e "  ${GREEN}✓${RESET}  Neofetch-style startup MOTD"
    echo -e "  ${GREEN}✓${RESET}  About panel with your details in drawer"
    echo -e "  ${GREEN}✓${RESET}  Enhanced session list with ▸ indicators"
    echo -e "  ${GREEN}✓${RESET}  root@android · gojosaturo status line"
    echo ""
    echo -e "${CYAN}  ── INSTALL ───────────────────────────────────${RESET}"
    echo -e "  adb install $FINAL"
    echo ""
    echo -e "${CYAN}  ── ENABLE MOTD AFTER INSTALL ────────────────${RESET}"
    echo -e "  Add to ~/.bashrc inside Termux:"
    echo -e "  ${YELLOW}bash \$PREFIX/etc/motd.sh${RESET}"
    echo ""
else
    err "Build failed — check errors above"
    exit 1
fi
