# macOS Casting Optimization Package

## 📦 What's Included

This package contains everything you need to optimize any MacBook for smooth casting to Android TV:

### Files:
- **`master_setup.sh`** - Automated setup script (run this first!)
- **`COMPLETE_CASTING_SETUP.md`** - Complete step-by-step manual protocol
- **`optimize_chrome.sh`** - Chrome-specific optimizations
- **`fix_casting_audio.sh`** - Brave-specific optimizations
- **`macos_system_optimizations.sh`** - System-level optimizations
- **`pause_services.sh`** - Pause bandwidth-heavy services
- **`audio_distortion_fix.md`** - Audio troubleshooting guide
- **`chrome_optimization_results.md`** - Chrome setup verification
- **`macos_analysis.md`** - System analysis reference

---

## 🚀 Quick Start (For Another MacBook)

### Method 1: Automated Setup (Recommended)

**Step 1:** Copy this entire folder to the new MacBook

**Step 2:** Open Terminal and run:
```bash
cd /path/to/this/folder
chmod +x master_setup.sh
sudo ./master_setup.sh
```

**Step 3:** Follow the prompts and restart your browser when done.

✅ **Done!** Your MacBook is now optimized for casting.

---

### Method 2: Manual Setup

Follow the instructions in **`COMPLETE_CASTING_SETUP.md`** for step-by-step manual setup.

---

## 📋 What Gets Optimized

### Browser Settings:
- ✅ Hardware acceleration enabled
- ✅ Audio codec: AAC (WiFi-optimized)
- ✅ Buffer size: 4096 (handles network jitter)
- ✅ Audio processing disabled
- ✅ Network routing optimized

### macOS System:
- ✅ TCP settings optimized for streaming
- ✅ mDNS refreshed for device discovery
- ✅ DNS cache cleared
- ✅ WiFi MTU verified (1500)

---

## 🔧 System Requirements

- **macOS:** Sonoma or later
- **Browsers:** Brave 144+ or Chrome 145+
- **Network:** Same WiFi as Android TV
- **Permissions:** sudo access required

---

## 📝 Usage After Setup

### To Cast:
1. Open Brave or Chrome
2. Click **⋮** menu → **Cast**
3. Select your Android TV
4. Choose Tab/Desktop/File
5. Start casting!

### Optional: Pause Services During Casting
```bash
sudo ./pause_services.sh
```
This pauses Time Machine and iCloud to free bandwidth.

---

## ⚠️ Troubleshooting

If you experience issues:
1. Check `audio_distortion_fix.md` for audio problems
2. Check `COMPLETE_CASTING_SETUP.md` for full troubleshooting
3. Verify both devices are on same WiFi network
4. Restart your browser after applying settings

---

## 📊 Expected Results

- ✅ Clear, artifact-free audio
- ✅ Smooth video playback
- ✅ Better buffering (handles network jitter)
- ✅ Fast device discovery
- ✅ Consistent performance

---

## 🔄 To Transfer to Another MacBook

**Option 1: Copy entire folder**
```bash
# On current Mac
cd ~/.gemini/antigravity/brain/72825cbd-c7aa-455b-a3ca-60b91aa5a453/
zip -r casting_optimization.zip *.sh *.md

# Transfer zip file to new Mac, then unzip and run master_setup.sh
```

**Option 2: GitHub/Cloud**
Upload this folder to GitHub or cloud storage, download on new MacBook.

---

**Created:** February 2026  
**Tested on:** macOS Sonoma  
**Author:** Casting Optimization Protocol v1.0
