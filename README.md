<div align="center">
    
<img src="https://capsule-render.vercel.app/api?type=rect&color=0:0a0800,50:2a1f00,100:0a0800&height=160&section=header&text=⬡%20CYBERTERM&fontSize=64&fontColor=f59e0b&fontAlignY=55&animation=fadeIn&desc=Android%20Terminal%20UI%20Rebuild%20%7C%20v1.0&descSize=15&descAlignY=78&descColor=666666"/>

</div>

<div align="center">

<img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=600&size=14&pause=800&color=F59E0B&center=true&vCenter=true&width=750&lines=Rebuilding+Termux+UI+from+scratch...;Matrix+rain+%E2%9C%93+%7C+Green+terminal+%E2%9C%93+%7C+Custom+drawer+%E2%9C%93;Neofetch+startup+%E2%9C%93+%7C+About+panel+%E2%9C%93;Built+on+Arch+Linux+%7C+No+sudo+%7C+No+shortcuts.;CyberTerm+v1.0+%E2%80%94+shipping+%F0%9F%9F%A0" alt="Typing SVG"/>

</div>

<br/>

<div align="center">

![](https://img.shields.io/badge/Android-Terminal_App-f59e0b?style=for-the-badge&logo=android&logoColor=black&labelColor=0a0800)
![](https://img.shields.io/badge/Built_With-Java_%2B_XML-f59e0b?style=for-the-badge&labelColor=0a0800)
![](https://img.shields.io/badge/Base-Termux_App-f59e0b?style=for-the-badge&labelColor=0a0800)
![](https://img.shields.io/badge/License-MIT_2026-f59e0b?style=for-the-badge&labelColor=0a0800)

</div>

---

<div align="center">

### Why?
**Stock Termux UI is white, plain, and boring.**
**CyberTerm makes it look like you actually know what you're doing.**

</div>

---

## 📸 What Changed

<div align="center">

| Before | After |
|:---:|:---:|
| White background | `#000D0A` deep black |
| White text | `#00FF88` hacker green |
| No boot screen | Matrix rain animation |
| No startup info | Neofetch-style MOTD |
| Plain drawer | Custom operator panel |
| Default icon | Hex terminal icon |

</div>

---

## 🚀 Features

**1. Matrix Rain Boot Animation**

Every time you open the app, a full-screen matrix rain animation plays with falling English and Katakana characters, followed by a 10-step simulated kernel boot sequence with an ASCII progress bar before launching the terminal.

**2. Full Green Terminal Color Scheme**

The entire terminal palette has been replaced — background `#000D0A`, foreground `#00FF88`, cursor green, all 16 ANSI colors remapped to green and cyan tones. No more white text.

**3. Neofetch-Style Startup MOTD**

Every new session shows a neofetch-inspired info panel with an ASCII CYBERTERM logo, system info (user, kernel, arch, shell, memory, uptime), and a signature line.

**4. Custom Operator Drawer**

The left drawer now shows `⬡ CYBERTERM` as the header, `uid=0(root) | gojosaturo` as a status line, session list with `▸` indicators, an **About panel** with creator details, and styled keyboard/new session buttons.

**5. About Panel**

Built into the drawer — shows name, alias, location, skill tags, and GitHub handle. Always visible, no extra taps needed.

---

## ⚡ Quick Install

```bash
# Download from Releases tab above
# Enable: Settings → Security → Unknown Sources → ON

# Via ADB:
adb install cyberterm-arm64-v8a.apk

# Verify install:
adb shell pm list packages | grep termux
```

---

## 🔨 Build from Source

**Requirements**
- Arch Linux / Ubuntu / Debian
- JDK 17
- Android SDK

```bash
# 1. Clone
git clone https://github.com/Arunachalam-gojosaturo/cyberterm.git
cd cyberterm

# 2. Set SDK path
echo "sdk.dir=/opt/android-sdk" > local.properties

# 3. Run the all-in-one fix + build script
/usr/bin/bash fix-and-build.sh

# 4. Your APK
ls app/build/outputs/apk/debug/
# termux-app_apt-android-7-debug_arm64-v8a.apk   ← for most phones
# termux-app_apt-android-7-debug_universal.apk    ← works on all
```

**Install on phone after build**
```bash
adb install app/build/outputs/apk/debug/termux-app_apt-android-7-debug_arm64-v8a.apk
```

---

## 🎨 Color Palette

<div align="center">

| Name | Hex | Used For |
|---|---|---|
| `cyber_green` | `#00FF88` | Primary text, accents, cursor |
| `cyber_cyan` | `#00D4FF` | Active elements, buttons |
| `cyber_bg` | `#000D0A` | Terminal background |
| `cyber_drawer_bg` | `#050F08` | Drawer background |
| `cyber_text_secondary` | `#00AA55` | Dim labels, status text |
| `cyber_border` | `#00FF8833` | Dividers, separators |

</div>

---

## 📁 Modified Files

```
app/src/main/
├── java/com/termux/app/activities/
│   ├── SplashActivity.java        ← Boot sequence logic
│   └── MatrixRainView.java        ← Matrix rain canvas
├── res/
│   ├── layout/
│   │   ├── activity_termux.xml    ← Main UI + drawer
│   │   ├── activity_splash.xml    ← Boot screen layout
│   │   └── item_terminal_sessions_list.xml
│   ├── values/
│   │   ├── colors.xml             ← Full hacker palette
│   │   ├── themes.xml             ← CyberTerm dark theme
│   │   └── styles.xml             ← Button + drawer styles
│   └── drawable/
│       ├── ic_foreground.xml      ← Hex terminal icon
│       └── terminal_scroll_shape.xml
└── assets/
    ├── colors.properties          ← Terminal color scheme
    └── motd.sh                    ← Neofetch MOTD script
```

---

## 🖥️ Enable MOTD After Install

After installing, run this inside the terminal to show neofetch on every session:

```bash
echo 'bash $PREFIX/etc/motd.sh' >> ~/.bashrc
source ~/.bashrc
```

---

## 📊 Stats

<div align="center">

<img src="https://streak-stats.demolab.com?user=Arunachalam-gojosaturo&theme=tokyonight&hide_border=true&border_radius=8&background=0A0800&ring=f59e0b&fire=f59e0b&currStreakLabel=f59e0b" height="155"/>
<img src="https://github-readme-stats.vercel.app/api?username=Arunachalam-gojosaturo&show_icons=true&theme=tokyonight&hide_border=true&border_radius=8&bg_color=0A0800&title_color=f59e0b&icon_color=f59e0b&text_color=cccccc" height="155"/>

</div>

---

## 🔗 More Projects

<div align="center">

[![Luna AI](https://img.shields.io/badge/🌙_Luna_AI-WhatsApp_AI_Agent-f59e0b?style=flat-square&labelColor=0a0800)](https://github.com/Arunachalam-gojosaturo/luna-ai)
[![ARC-Network](https://img.shields.io/badge/🔴_ARC--Network-Cybersecurity_Web_Hub-f59e0b?style=flat-square&labelColor=0a0800)](https://github.com/Arunachalam-gojosaturo/arc-network)
[![CyberKit](https://img.shields.io/badge/🛡️_CyberKit-22_Tool_Bash_Toolkit-f59e0b?style=flat-square&labelColor=0a0800)](https://github.com/Arunachalam-gojosaturo/cyberkit)
[![Job Hunter](https://img.shields.io/badge/🟡_Job_Hunter-Autonomous_Job_Scanner-f59e0b?style=flat-square&labelColor=0a0800)](https://github.com/Arunachalam-gojosaturo/job-hunter)

</div>

---

## 👤 Creator

<div align="center">

**Arunachalam** · `gojosaturo` · Vellore, Tamil Nadu 🇮🇳

Arch Linux · Hyprland · Java · Android · Bash · Python · AI

[![GitHub](https://img.shields.io/badge/GitHub-Arunachalam--gojosaturo-f59e0b?style=for-the-badge&logo=github&logoColor=black&labelColor=0a0800)](https://github.com/Arunachalam-gojosaturo)
[![Instagram](https://img.shields.io/badge/Instagram-@saturogojo__ac-f59e0b?style=for-the-badge&logo=instagram&logoColor=black&labelColor=0a0800)](https://instagram.com/saturogojo_ac)

*Built entirely on Arch Linux — no sudo, no bash, no coreutils. Finished anyway.*

</div>

---

<div align="center">
<img src="https://capsule-render.vercel.app/api?type=rect&color=0:0a0800,50:2a1f00,100:0a0800&height=60&section=footer&text=MIT+License+2026+%7C+Arunachalam+(gojosaturo)&fontSize=13&fontColor=f59e0b&animation=fadeIn"/>
</div>
