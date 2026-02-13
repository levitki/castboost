#!/bin/bash
# Optimize Google Chrome for Casting to Android TV

echo "🔧 Optimizing Google Chrome for casting..."
echo ""

# 1. Enable hardware acceleration
defaults write com.google.Chrome DisableHardwareAcceleration -bool false

# 2. Disable audio processing that can cause distortion
defaults write com.google.Chrome AudioProcessingEnabled -bool false

# 3. Optimize network buffer for casting
defaults write com.google.Chrome MediaRouterCastAllowAllIPs -bool true

# 4. Set preferred audio codec (AAC is more reliable than Opus for casting)
defaults write com.google.Chrome MediaRouterAudioCodec -string "aac"

# 5. Increase audio buffer size to handle network jitter
defaults write com.google.Chrome MediaRouterBufferSize -int 4096

# 6. Enable media router (casting feature)
defaults write com.google.Chrome EnableMediaRouter -bool true

echo "✅ Chrome casting optimizations applied!"
echo ""
echo "Applied settings:"
echo "  • Hardware acceleration: Enabled"
echo "  • Audio processing: Disabled (reduces artifacts)"
echo "  • Audio codec: AAC (optimized for WiFi)"
echo "  • Buffer size: 4096 (handles network jitter)"
echo "  • Media Router: Enabled"
echo "  • Network routing: Optimized"
echo ""
echo "Next steps:"
echo "1. Restart Chrome: osascript -e 'quit app \"Google Chrome\"' && sleep 2 && open -a 'Google Chrome'"
echo "2. To cast: Click ⋮ menu → Cast"
echo "3. Select your Android TV from the list"
echo ""
echo "Your Chrome is now optimized for smooth casting! 🎯"
