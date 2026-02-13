# Complete macOS Casting Optimization Protocol

**Purpose:** Optimize macOS for smooth casting from Brave/Chrome to Android TV

**Time Required:** ~10 minutes  
**Skill Level:** Basic command line knowledge required

---

## 📋 Table of Contents

1. [Prerequisites Check](#prerequisites-check)
2. [Browser Optimizations](#browser-optimizations)
3. [macOS System Optimizations](#macos-system-optimizations)
4. [Network Discovery Test](#network-discovery-test)
5. [Optional Performance Tuning](#optional-performance-tuning)
6. [Verification](#verification)
7. [Troubleshooting](#troubleshooting)

---

## Prerequisites Check

### 1. Check WiFi Connection
```bash
networksetup -getairportnetwork en0
ifconfig en0 | grep "status: active"
```
✅ **Expected:** WiFi should be active

### 2. Check DNS Settings
```bash
scutil --dns | grep nameserver | head -3
```
✅ **Expected:** Should show DNS servers

### 3. Verify Browsers Installed
```bash
ls -la /Applications/ | grep -E "Brave|Chrome"
```
✅ **Expected:** At least one browser installed

---

## Browser Optimizations

### Option A: Optimize Brave Browser

```bash
# Enable hardware acceleration
defaults write com.brave.Browser DisableHardwareAcceleration -bool false

# Disable audio processing (reduces artifacts)
defaults write com.brave.Browser AudioProcessingEnabled -bool false

# Optimize network routing for casting
defaults write com.brave.Browser MediaRouterCastAllowAllIPs -bool true

# Set audio codec to AAC (WiFi-optimized)
defaults write com.brave.Browser MediaRouterAudioCodec -string "aac"

# Increase buffer size for network jitter
defaults write com.brave.Browser MediaRouterBufferSize -int 4096
```

**Verify settings:**
```bash
defaults read com.brave.Browser | grep -E "Audio|MediaRouter|Buffer|Hardware"
```

**Restart Brave:**
```bash
osascript -e 'quit app "Brave Browser"' && sleep 2 && open -a "Brave Browser"
```

---

### Option B: Optimize Chrome Browser

```bash
# Enable hardware acceleration
defaults write com.google.Chrome DisableHardwareAcceleration -bool false

# Disable audio processing
defaults write com.google.Chrome AudioProcessingEnabled -bool false

# Optimize network routing
defaults write com.google.Chrome MediaRouterCastAllowAllIPs -bool true

# Set audio codec to AAC
defaults write com.google.Chrome MediaRouterAudioCodec -string "aac"

# Increase buffer size
defaults write com.google.Chrome MediaRouterBufferSize -int 4096

# Enable Media Router
defaults write com.google.Chrome EnableMediaRouter -bool true
```

**Verify settings:**
```bash
defaults read com.google.Chrome | grep -E "Audio|MediaRouter|Buffer|Hardware"
```

**Restart Chrome:**
```bash
osascript -e 'quit app "Google Chrome"' && sleep 2 && open -a "Google Chrome"
```

---

## macOS System Optimizations

### 1. Optimize TCP Settings (requires sudo)

```bash
# Reduce delayed ACK for faster response
sudo sysctl -w net.inet.tcp.delayed_ack=2

# Optimize TCP segment size for WiFi
sudo sysctl -w net.inet.tcp.mssdflt=1460
```

### 2. Refresh Network Discovery

```bash
# Restart mDNS for better device discovery
sudo killall -HUP mDNSResponder
sleep 2

# Clear DNS cache
sudo dscacheutil -flushcache
sudo killall -HUP mDNSResponder
```

### 3. Verify WiFi MTU

```bash
# Check current MTU
ifconfig en0 | grep mtu

# Set to 1500 if different (optimal for WiFi)
sudo ifconfig en0 mtu 1500
```

---

## Network Discovery Test

### Find Your Android TV

```bash
# Scan for Chromecast devices (press Ctrl+C after 5 seconds)
dns-sd -B _googlecast._tcp .
```

✅ **Expected:** Should show "Android-TV-..." device

**Example output:**
```
Android-TV-6d3945913aaf2290aeb9fbb1bcca0b46
```

---

## Optional Performance Tuning

### 1. Prevent WiFi Power Saving

```bash
sudo pmset -a powernap 0          # Disable PowerNap
sudo pmset -a tcpkeepalive 1      # Keep TCP alive
```

### 2. Pause Bandwidth-Heavy Services (during casting)

**Pause Time Machine:**
```bash
sudo tmutil stopbackup            # Stop current backup
sudo tmutil disable               # Disable auto-backups
```

**Pause iCloud Drive:**
```bash
killall bird                      # Stop iCloud sync
```

**Resume later:**
```bash
# Resume Time Machine
sudo tmutil enable

# Resume iCloud Drive
killall bird && sleep 2 && open -a Finder
```

---

## Verification

### 1. Check Browser Settings

**For Brave:**
```bash
defaults read com.brave.Browser | grep -E "MediaRouter|Audio|Buffer"
```

**For Chrome:**
```bash
defaults read com.google.Chrome | grep -E "MediaRouter|Audio|Buffer"
```

✅ **Expected output:**
```
AudioProcessingEnabled = 0
DisableHardwareAcceleration = 0
MediaRouterAudioCodec = aac
MediaRouterBufferSize = 4096
MediaRouterCastAllowAllIPs = 1
```

### 2. Check Network Settings

```bash
sysctl net.inet.tcp.delayed_ack
sysctl net.inet.tcp.mssdflt
```

✅ **Expected:**
```
net.inet.tcp.delayed_ack: 2
net.inet.tcp.mssdflt: 1460
```

### 3. Test Casting

1. Open browser (Brave or Chrome)
2. Navigate to YouTube or any video
3. Click **⋮** menu → **Cast**
4. Select your Android TV
5. Start playback

---

## Troubleshooting

### Android TV Not Appearing

**Check same network:**
```bash
networksetup -getairportnetwork en0
```
Ensure MacBook and TV are on the same WiFi network.

**Refresh mDNS:**
```bash
sudo killall -HUP mDNSResponder
```

**Check firewall:**
```bash
sudo /usr/libexec/ApplicationFirewall/socketfilterfw --getglobalstate
```
If enabled, allow browser through firewall.

### Audio Distortion

**Check network latency:**
```bash
ping -c 10 192.168.1.1  # Replace with your router IP
```

If latency spikes above 50ms:
- Move closer to WiFi router
- Switch to 5GHz WiFi if available
- Close bandwidth-heavy apps

**Increase buffer size further:**
```bash
defaults write com.brave.Browser MediaRouterBufferSize -int 8192
# or
defaults write com.google.Chrome MediaRouterBufferSize -int 8192
```

### Video Stuttering

**Enable hardware video decoding:**
1. Open browser
2. Go to `brave://flags` or `chrome://flags`
3. Search for `hardware-video-decoding`
4. Set to **Enabled**
5. Restart browser

**Lower video quality:**
- Right-click video → Settings
- Select 720p or 480p

---

## Summary of Applied Optimizations

| Component | Setting | Value | Impact |
|-----------|---------|-------|--------|
| **Browser** | Hardware Acceleration | Enabled | High |
| **Browser** | Audio Codec | AAC | High |
| **Browser** | Buffer Size | 4096 | Medium |
| **Browser** | Audio Processing | Disabled | Medium |
| **macOS** | TCP Delayed ACK | 2 | Medium |
| **macOS** | TCP MSS | 1460 | Low |
| **macOS** | mDNS | Refreshed | Low |
| **macOS** | WiFi MTU | 1500 | Low |

---

## Quick Setup Script

For automated setup, run all commands in sequence:

```bash
# Browser optimizations (choose one)
# For Brave:
defaults write com.brave.Browser DisableHardwareAcceleration -bool false && \
defaults write com.brave.Browser AudioProcessingEnabled -bool false && \
defaults write com.brave.Browser MediaRouterCastAllowAllIPs -bool true && \
defaults write com.brave.Browser MediaRouterAudioCodec -string "aac" && \
defaults write com.brave.Browser MediaRouterBufferSize -int 4096

# System optimizations (requires sudo password)
sudo sysctl -w net.inet.tcp.delayed_ack=2 && \
sudo sysctl -w net.inet.tcp.mssdflt=1460 && \
sudo killall -HUP mDNSResponder && \
sudo dscacheutil -flushcache

echo "✅ Setup complete! Restart your browser to apply changes."
```

---

**Last Updated:** February 2026  
**Tested on:** macOS Sonoma  
**Compatible with:** Brave 144+, Chrome 145+
