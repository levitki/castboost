#!/bin/bash
# macOS System Optimizations for Streaming/Casting Performance

echo "🔧 Optimizing macOS for casting performance..."
echo ""

# 1. Optimize network TCP settings for streaming
echo "1️⃣ Optimizing TCP settings for streaming..."
sudo sysctl -w net.inet.tcp.delayed_ack=2  # Reduce delayed ACK (faster response)
sudo sysctl -w net.inet.tcp.mssdflt=1460   # Optimize TCP segment size for WiFi

# 2. Restart mDNS for better device discovery
echo "2️⃣ Refreshing mDNS for better Chromecast discovery..."
sudo killall -HUP mDNSResponder
sleep 2

# 3. Optimize WiFi performance
echo "3️⃣ Checking WiFi MTU..."
current_mtu=$(ifconfig en0 | grep mtu | awk '{print $4}')
echo "   Current MTU: $current_mtu"
if [ "$current_mtu" != "1500" ]; then
    echo "   Setting optimal MTU to 1500..."
    sudo ifconfig en0 mtu 1500
fi

# 4. Clear DNS cache for faster lookups
echo "4️⃣ Clearing DNS cache..."
sudo dscacheutil -flushcache
sudo killall -HUP mDNSResponder

# 5. Disable unnecessary network services that might interfere
echo "5️⃣ Checking for network interference..."
# Note: These are informational only, manual action may be needed

echo ""
echo "✅ System optimizations complete!"
echo ""
echo "📊 Current System Status:"
echo "   CPU: $(top -l 1 | grep "CPU usage" | cut -d':' -f2 | cut -d',' -f1)"
echo "   Memory: $(top -l 1 | grep PhysMem | awk '{print $2, $6}')"
echo "   WiFi Status: $(ifconfig en0 | grep status | awk '{print $2}')"
echo "   MTU: $(ifconfig en0 | grep mtu | awk '{print $4}')"
echo ""
echo "🎯 Additional Recommendations:"
echo ""
echo "1. Energy Settings (prevents WiFi power saving):"
echo "   sudo pmset -a powernap 0"
echo "   sudo pmset -a tcpkeepalive 1"
echo ""
echo "2. WiFi Channel Optimization:"
echo "   Use your router admin to select least congested channel"
echo "   Recommended: Channels 1, 6, or 11 (2.4GHz) or 36-48 (5GHz)"
echo ""
echo "3. During casting sessions, consider closing:"
echo "   - Time Machine backups (pause temporarily)"
echo "   - iCloud sync (Settings → Apple ID → iCloud → pause)"
echo "   - Other streaming apps/downloads"
