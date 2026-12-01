# 📱 Phone Control

**Control your Android phone from your Windows PC: over USB or Wi-Fi, with your mouse and keyboard.**

One double-click opens a window that shows your phone's screen live. You can tap, swipe, type, copy files, install apps and record the screen. Nothing needs to be installed on the phone.

Phone Control is a simple menu-driven launcher for [scrcpy](https://github.com/Genymobile/scrcpy), a free and open-source screen-mirroring tool by Genymobile. The script installs scrcpy for you, finds your phone, sets up the Wi-Fi connection, and opens scrcpy with sensible settings.

---

## ✨ Features

- 🖱️ **Full control**: your mouse and keyboard work as touch and typing on the phone
- 🔌 **USB mode**: plug in and go
- 📶 **Wi-Fi mode**: plug in once, then go cable-free
- 🔐 **No-cable pairing**: uses Android 11+ *Wireless debugging* with a pairing code
- 🎥 **Screen recording**: saves an `.mp4` straight to your `Videos` folder
- 📂 **Drag & drop**: drop files onto the window to copy them to the phone, or drop an `.apk` to install it
- 📋 **Shared clipboard**: `Ctrl+V` pastes text from your PC into the phone
- 🌙 **Screen-off mode**: the phone's own screen stays dark while you control it, which saves battery
- ⚙️ **Auto-install**: installs scrcpy via `winget`, or downloads it directly from GitHub if that fails
- 💾 **Remembers your phone**: saves the last Wi-Fi address so reconnecting is quick

---

## 📋 Requirements

| | |
|---|---|
| **PC** | Windows 10 or 11 (64-bit) |
| **Phone** | Android 5.0 or newer (Android 11+ for no-cable pairing) |
| **Cable** | A USB cable that carries **data**, not just charging (only needed for USB mode and the first Wi-Fi setup) |
| **Network** | For Wi-Fi mode, the phone and PC must be on the **same Wi-Fi network** |

> ⚠️ **iPhone is not supported.** Apple doesn't allow an iPhone to be controlled from a PC. On iPhone, Windows' built-in **Phone Link** app handles calls, texts and notifications.

---

## 🚀 Quick Start

### 1. Turn on Developer options on your phone (one-time)

1. Open **Settings → About phone**
2. Tap **Build number** 7 times until you see *"You are now a developer!"*
   - Samsung: **Settings → About phone → Software information → Build number**
   - Xiaomi: **Settings → About phone → MIUI/HyperOS version**
3. Go back to **Settings → Developer options** (on some phones it's under **System**)
4. Turn on **USB debugging**
5. *(Optional, Android 11+)* Turn on **Wireless debugging** to connect with no cable

> On Xiaomi / Redmi / POCO phones, also turn on **USB debugging (Security settings)**, or the mouse and keyboard won't work.

### 2. Download and run

1. Download [`phone-control.bat`](phone-control.bat): click it, then use the **Download raw file** button
2. Double-click `phone-control.bat`
3. The first run installs scrcpy automatically (about 30 seconds)
4. Pick an option from the menu

> If Windows SmartScreen says *"Windows protected your PC"*, click **More info → Run anyway**. It's a plain text batch file, so you can open it in Notepad and read every line first.

---

## 🧭 Menu Options

```
==========  PHONE CONTROL  ==========

 1. Connect with USB cable
 2. Switch to Wi-Fi  (plug in by USB first, then unplug)
 3. Reconnect over Wi-Fi  (already set up before)
 4. Control + record screen to a video
 5. Wi-Fi with NO cable  (Android 11+ "Wireless debugging")
 6. Quit
```

### 1 · Connect with USB
Plug the phone in and pick **1**. The first time, your phone asks **"Allow USB debugging?"**. Tick **Always allow from this computer** and tap **Allow**.

### 2 · Switch to Wi-Fi (with cable first)
1. Plug the phone in by USB and pick **2**
2. The script finds the phone's Wi-Fi address and switches it to wireless mode
3. When it says *"Connected over Wi-Fi"*, unplug the cable

⚠️ This wireless mode **resets when the phone restarts**. After a restart, plug in and pick **2** again, or use option **5**.

### 3 · Reconnect over Wi-Fi
Reconnects to the last phone address you used. Press **Enter** to use the saved address, or type a new one (for example `192.168.1.20:5555`).

### 4 · Record the screen
Opens the control window and records everything to:
```
C:\Users\<you>\Videos\phone-YYYYMMDD-HHMMSS.mp4
```
Close the phone window to stop recording.

### 5 · Wi-Fi with no cable (Android 11+)
1. Make sure the phone and PC are on the **same Wi-Fi**
2. On the phone: **Developer options → Wireless debugging → ON**
3. Tap **Pair device with pairing code**
4. In the script, pick **5**
5. Type the **IP address & port** shown in the pairing popup (for example `192.168.1.20:37155`)
6. Type the **6-digit code**
7. Now type the **IP address & port** shown on the **main Wireless debugging screen**. ⚠️ This port is different from the one in the pairing popup.

You only need to pair once per PC. After that, use option **3** with the address from the main Wireless debugging screen. Its port changes each time Wireless debugging is turned on.

---

## ⌨️ Shortcuts in the Phone Window

| Action | How |
|---|---|
| Tap | Left-click |
| Swipe / scroll | Click and drag, or mouse wheel |
| **Back** | Right-click |
| **Home** | `Alt` + `H` |
| **Recent apps** | `Alt` + `S` |
| **Power / lock** | `Alt` + `P` |
| Open notifications | `Alt` + `N` |
| Close notifications | `Alt` + `Shift` + `N` |
| Volume up / down | `Alt` + `↑` / `Alt` + `↓` |
| Rotate screen | `Alt` + `←` / `Alt` + `→` |
| Fullscreen | `Alt` + `F` |
| Turn phone screen off (keep controlling) | `Alt` + `O` |
| Turn phone screen back on | `Alt` + `Shift` + `O` |
| Paste PC clipboard to phone | `Ctrl` + `V` |
| Copy phone clipboard to PC | `Alt` + `C` |
| Screenshot | Use the phone's own shortcut, or record with option 4 |
| **Copy a file to the phone** | Drag it onto the window (saved to `/sdcard/Download/`) |
| **Install an app** | Drag an `.apk` onto the window |

---

## 🛠️ Troubleshooting

### "No phone found"
- Is **USB debugging** turned on?
- Try a different cable. Many cheap cables only charge and don't carry data.
- Unlock the phone and look for the **Allow USB debugging?** popup
- Change the phone's USB mode to **File transfer** (pull down the notification shade and tap the USB notification)
- Some phones need a USB driver. Samsung users can install [Samsung USB Driver](https://developer.samsung.com/android-usb-driver)

### "Couldn't connect over Wi-Fi"
- The phone and PC must be on the **same Wi-Fi**. Guest networks, mobile data and VPNs all block it.
- Some routers block devices from talking to each other (called *AP / client isolation*). Try a phone hotspot or your home network.
- If the phone restarted, redo option **2** with the cable, or use option **5**
- For option **5**, the port changes every time Wireless debugging is switched on. Use the new one shown on the phone.
- If Windows Firewall asks about **adb**, click **Allow access**

### "Install finished but scrcpy isn't found"
Close the window and run `phone-control.bat` again. The script also checks the winget, Scoop and direct-download locations, so a second run usually fixes it.

### Mouse / keyboard does nothing (Xiaomi, Redmi, POCO)
Turn on **Developer options → USB debugging (Security settings)**, then reconnect.

### The window is laggy
- Use USB instead of Wi-Fi, or move closer to the router
- Use 5 GHz Wi-Fi rather than 2.4 GHz
- Open the script in Notepad and lower `--max-size 1600` to `1024`, or lower `--video-bit-rate 8M` to `4M`

### Audio
On Android 11+, the phone's audio plays through your PC automatically. On older versions there's no audio, but the video still works.

---

## ⚙️ Customising

Open `phone-control.bat` in Notepad and find the `:run` section near the bottom:

```bat
scrcpy --stay-awake --turn-screen-off --max-size 1600 --video-bit-rate 8M --window-title "My Phone" %*
```

Useful flags you can add or change:

| Flag | What it does |
|---|---|
| `--max-size 1024` | Lower resolution, which is smoother on slow Wi-Fi |
| `--video-bit-rate 4M` | Lower quality, less lag |
| `--max-fps 30` | Caps the frame rate |
| `--no-audio` | Turns off phone audio on the PC |
| `--always-on-top` | Keeps the phone window above other windows |
| `--fullscreen` | Starts in fullscreen |
| `--show-touches` | Shows taps on screen (great for tutorial videos) |
| `--no-control` | View only: mirrors the phone without controlling it |
| `--keyboard=uhid` | Makes your PC keyboard act like a real hardware keyboard |

Remove `--turn-screen-off` if you want the phone's own screen to stay on too.

Full list: [scrcpy documentation](https://github.com/Genymobile/scrcpy/blob/master/README.md)

---

## 🔍 How It Works

1. **Finds scrcpy**: checks your `PATH`, then the winget, Scoop and local install folders
2. **Installs it if missing**: tries `winget install Genymobile.scrcpy` first, then downloads the latest `win64` release zip from GitHub into `%LOCALAPPDATA%\scrcpy`
3. **Talks to the phone with `adb`** (Android Debug Bridge, which comes bundled with scrcpy):
   - `adb devices` waits for your phone to appear
   - `adb shell ip route` reads the phone's Wi-Fi IP address
   - `adb tcpip 5555` switches the phone into wireless mode
   - `adb pair` / `adb connect` handle the Wi-Fi connection
4. **Launches scrcpy**, which streams the screen as H.264 video and sends your mouse and keyboard back as touch and key events

Files it creates on your PC:

| File | Purpose |
|---|---|
| `%USERPROFILE%\.phone-control-addr` | Remembers your phone's last Wi-Fi address |
| `%USERPROFILE%\Videos\phone-*.mp4` | Screen recordings |
| `%LOCALAPPDATA%\scrcpy\` | scrcpy, only if it was downloaded directly |

---

## 🔒 Privacy & Security

- Everything runs **locally** between your PC and phone. Nothing is uploaded anywhere.
- **USB debugging gives a PC deep access to your phone.** Only tap *Allow* on computers you trust.
- Turn **Wireless debugging** off when you're done, especially on public Wi-Fi.
- To remove trust from all PCs: **Developer options → Revoke USB debugging authorisations**

---

## 🗑️ Uninstall

```bat
winget uninstall Genymobile.scrcpy
```
Then delete `phone-control.bat`, `%USERPROFILE%\.phone-control-addr` and `%LOCALAPPDATA%\scrcpy` (if it exists).

On the phone, turn off **USB debugging** and **Wireless debugging**.

---

## 🙏 Credits

- [**scrcpy**](https://github.com/Genymobile/scrcpy) by Genymobile (Apache License 2.0) does all the actual mirroring and control. This project is just a friendly launcher for it.
- [**Android Debug Bridge (adb)**](https://developer.android.com/tools/adb) by Google

## 📄 License

[MIT](LICENSE). Free to use, change and share.
