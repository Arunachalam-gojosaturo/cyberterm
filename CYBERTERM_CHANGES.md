# CYBERTERM — UI Rebuild Changelog
## Modified Files

### 🎨 Colors & Theme
- `app/src/main/res/values/colors.xml` — Full hacker green palette
- `app/src/main/res/values/themes.xml` — CyberTerm dark theme
- `app/src/main/res/values-night/themes.xml` — Night mode override
- `app/src/main/res/values/styles.xml` — Button/drawer styles
- `app/src/main/res/values/strings_cyber.xml` — Hacker-style UI strings

### 📐 Layouts
- `app/src/main/res/layout/activity_termux.xml` — Main terminal + hacker drawer
- `app/src/main/res/layout/item_terminal_sessions_list.xml` — Session list item
- `app/src/main/res/layout/activity_splash.xml` — Boot animation screen
- `app/src/main/res/layout/activity_settings.xml` — Settings screen
- `app/src/main/res/layout/view_terminal_toolbar_extra_keys.xml` — Extra keys bar
- `app/src/main/res/layout/view_terminal_toolbar_text_input.xml` — Text input toolbar

### 🖼️ Drawables
- `app/src/main/res/drawable/ic_foreground.xml` — Hex terminal app icon
- `app/src/main/res/drawable/ic_settings.xml` — Settings icon (green tint)
- `app/src/main/res/drawable/ic_new_session.xml` — New session icon
- `app/src/main/res/drawable/ic_service_notification.xml` — Notification icon
- `app/src/main/res/drawable/terminal_scroll_shape.xml` — Green scrollbar
- `app/src/main/res/drawable/session_background_selected.xml` — Active session highlight
- `app/src/main/res/drawable/session_ripple.xml` — Green ripple effect
- `app/src/main/res/drawable/current_session.xml` — Current session border

### 🚀 Boot Animation (New Files)
- `app/src/main/java/com/termux/app/activities/SplashActivity.java`
  → Boot sequence with 10 fake kernel messages + animated progress bar
- `app/src/main/java/com/termux/app/activities/MatrixRainView.java`
  → Live matrix rain canvas (English + Katakana + symbols, multi-speed columns)

### 📄 Manifest
- `app/src/main/AndroidManifest.xml`
  → SplashActivity registered as LAUNCHER
  → TermuxActivity stays as singleTask target

### 🎨 Assets
- `app/src/main/assets/cyberterm.properties` — Terminal color scheme (16 ANSI colors)
- `app/src/main/assets/motd.sh` — Message of the day shown on session start

## Color Palette
| Name | Hex | Use |
|---|---|---|
| cyber_green | #00FF88 | Primary text, accents |
| cyber_cyan | #00D4FF | Active elements |
| cyber_red | #FF2020 | Alerts, errors |
| cyber_amber | #F59E0B | Warnings |
| cyber_bg | #000D0A | Main background |
| cyber_drawer_bg | #050F08 | Drawer background |

## How to Build
```bash
cd cyberterm-app-master
./gradlew assembleDebug
# APK: app/build/outputs/apk/debug/app-debug.apk
```

## Apply MOTD on Session Start
Add to ~/.bashrc or ~/.zshrc inside Termux:
```bash
bash $PREFIX/etc/motd.sh
```

Built by Arunachalam (gojosaturo) — Vellore, Tamil Nadu
