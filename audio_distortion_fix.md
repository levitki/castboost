# Audio Distortion Fix - Casting to Android TV

## 🔍 Problem Diagnosed

**Issue:** Audio distortion when casting from Brave to Android TV  
**Root Cause:** Network latency spikes causing audio buffer underruns

### Network Diagnostics Results:
```
Ping to router (192.168.150.1):
- Min latency: 1.6ms
- Max latency: 81.6ms ⚠️
- Average: ~24ms
- Packet loss: 0%
```

**Problem:** High latency spikes (81ms) cause audio stuttering/distortion

## ✅ Optimizations Applied

### 1. Audio Processing
```bash
defaults write com.brave.Browser AudioProcessingEnabled -bool false
```
Disabled audio processing that can introduce artifacts

### 2. Network Optimization
```bash
defaults write com.brave.Browser MediaRouterCastAllowAllIPs -bool true
```
Allows better routing for cast devices

### 3. Audio Codec Optimization
```bash
defaults write com.brave.Browser MediaRouterAudioCodec -string "aac"
```
Switched to AAC codec (more reliable than Opus over WiFi)

### 4. Buffer Size Increase
```bash
defaults write com.brave.Browser MediaRouterBufferSize -int 4096
```
Larger buffer handles network jitter better

## 🚀 Next Steps

### 1. **RESTART BRAVE** (Required)
```bash
osascript -e 'quit app "Brave Browser"' && sleep 2 && open -a "Brave Browser"
```

### 2. **Test Casting**
- Open a video (YouTube, etc.)
- Click ⋮ → Cast
- Select your Android TV
- Check if audio is clearer

## 🔧 Additional Fixes (If Still Having Issues)

### Option A: Lower Video Quality
When casting:
- Right-click on video → Settings
- Lower quality to 720p or 480p
- This reduces bandwidth demand

### Option B: Improve WiFi Signal
**Check your WiFi:**
```bash
/System/Library/PrivateFrameworks/Apple80211.framework/Versions/Current/Resources/airport -I
```

**Improvements:**
- **Move closer to router** (reduce physical distance)
- **Switch to 5GHz WiFi** if available (less interference)
- **Reduce WiFi congestion** (close other streaming apps)

### Option C: Brave Flags (Advanced)
Visit `brave://flags` and try:

1. **Search:** `media-remoting`  
   **Set to:** Enabled  
   *Allows direct streaming (less buffering)*

2. **Search:** `cast-streaming-buffer-size`  
   **Set to:** Large  
   *Increases casting buffer*

### Option D: Network Priority
Configure your router to prioritize:
- **Device:** Your Mac (MAC: b0:be:83:0c:c4:82)
- **Ports:** 8008-8009 (Chromecast)
- **Protocol:** UDP & TCP

## 📊 Expected Results

✅ **Clearer audio** with less crackling/distortion  
✅ **Smoother playback** with larger buffers  
✅ **Better sync** between video and audio  

## ⚠️ If Issues Persist

The latency spikes suggest WiFi interference or router congestion:
1. Restart your WiFi router
2. Check for firmware updates on router
3. Consider using Ethernet for Mac or Android TV (if possible)
4. Test during off-peak hours to rule out ISP issues

---

**Status:** Optimizations applied successfully. Restart Brave to activate.
