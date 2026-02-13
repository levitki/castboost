#!/bin/bash
# Script to fix audio distortion when casting from Brave to Android TV

echo "🔧 Applying audio casting optimizations..."

# 1. Disable audio processing that can cause distortion
defaults write com.brave.Browser AudioProcessingEnabled -bool false

# 2. Optimize network buffer for casting
defaults write com.brave.Browser MediaRouterCastAllowAllIPs -bool true

# 3. Set preferred audio codec (AAC is more reliable than Opus for casting)
defaults write com.brave.Browser MediaRouterAudioCodec -string "aac"

# 4. Increase audio buffer size to handle network jitter
defaults write com.brave.Browser MediaRouterBufferSize -int 4096

echo "✅ Audio optimizations applied!"
echo ""
echo "Next steps:"
echo "1. Restart Brave browser: osascript -e 'quit app \"Brave Browser\"' && sleep 2 && open -a 'Brave Browser'"
echo "2. When casting, try lowering the video quality if audio still distorts"
echo "3. Consider these additional fixes:"
echo "   - Move closer to WiFi router"
echo "   - Switch to 5GHz WiFi if available"
echo "   - Close other bandwidth-heavy applications"
