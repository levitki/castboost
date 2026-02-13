#!/bin/bash
# Master Setup Script - Complete macOS Casting Optimization
# Run this script on a fresh MacBook to apply all optimizations

set -e  # Exit on error

echo "╔══════════════════════════════════════════════════════════╗"
echo "║   macOS Casting Optimization - Master Setup Script      ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

# Color codes for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Function to print success
success() {
    echo -e "${GREEN}✅ $1${NC}"
}

# Function to print warning
warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

# Function to print error
error() {
    echo -e "${RED}❌ $1${NC}"
}

# Function to print step
step() {
    echo ""
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "$1"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
}

# ============================================================
# STEP 1: Prerequisites Check
# ============================================================
step "STEP 1: Checking Prerequisites"

# Check WiFi
if ifconfig en0 | grep -q "status: active"; then
    success "WiFi is active"
else
    error "WiFi is not active. Please connect to WiFi first."
    exit 1
fi

# Check for browsers
BRAVE_INSTALLED=false
CHROME_INSTALLED=false

if [ -d "/Applications/Brave Browser.app" ]; then
    BRAVE_INSTALLED=true
    success "Brave Browser found"
fi

if [ -d "/Applications/Google Chrome.app" ]; then
    CHROME_INSTALLED=true
    success "Chrome Browser found"
fi

if [ "$BRAVE_INSTALLED" = false ] && [ "$CHROME_INSTALLED" = false ]; then
    error "No supported browsers found. Install Brave or Chrome first."
    exit 1
fi

# ============================================================
# STEP 2: Browser Optimization
# ============================================================
step "STEP 2: Optimizing Browsers"

# Optimize Brave
if [ "$BRAVE_INSTALLED" = true ]; then
    echo "Optimizing Brave Browser..."
    defaults write com.brave.Browser DisableHardwareAcceleration -bool false
    defaults write com.brave.Browser AudioProcessingEnabled -bool false
    defaults write com.brave.Browser MediaRouterCastAllowAllIPs -bool true
    defaults write com.brave.Browser MediaRouterAudioCodec -string "aac"
    defaults write com.brave.Browser MediaRouterBufferSize -int 4096
    success "Brave Browser optimized"
fi

# Optimize Chrome
if [ "$CHROME_INSTALLED" = true ]; then
    echo "Optimizing Google Chrome..."
    defaults write com.google.Chrome DisableHardwareAcceleration -bool false
    defaults write com.google.Chrome AudioProcessingEnabled -bool false
    defaults write com.google.Chrome MediaRouterCastAllowAllIPs -bool true
    defaults write com.google.Chrome MediaRouterAudioCodec -string "aac"
    defaults write com.google.Chrome MediaRouterBufferSize -int 4096
    defaults write com.google.Chrome EnableMediaRouter -bool true
    success "Chrome Browser optimized"
fi

# ============================================================
# STEP 3: macOS System Optimization (requires sudo)
# ============================================================
step "STEP 3: Optimizing macOS System (requires password)"

echo "Optimizing TCP settings..."
sudo sysctl -w net.inet.tcp.delayed_ack=2 > /dev/null 2>&1
sudo sysctl -w net.inet.tcp.mssdflt=1460 > /dev/null 2>&1
success "TCP settings optimized"

echo "Refreshing mDNS for device discovery..."
sudo killall -HUP mDNSResponder
sleep 2
success "mDNS refreshed"

echo "Clearing DNS cache..."
sudo dscacheutil -flushcache
sudo killall -HUP mDNSResponder
success "DNS cache cleared"

echo "Checking WiFi MTU..."
current_mtu=$(ifconfig en0 | grep mtu | awk '{print $4}')
if [ "$current_mtu" != "1500" ]; then
    sudo ifconfig en0 mtu 1500
    success "MTU set to 1500"
else
    success "MTU already optimal (1500)"
fi

# ============================================================
# STEP 4: Device Discovery Test
# ============================================================
step "STEP 4: Testing Android TV Discovery"

echo "Scanning for Chromecast devices (5 seconds)..."
timeout 5 dns-sd -B _googlecast._tcp . 2>/dev/null | grep "Android-TV" && success "Android TV found!" || warning "No Android TV found (make sure TV is on same WiFi)"

# ============================================================
# STEP 5: Verification
# ============================================================
step "STEP 5: Verifying Settings"

echo ""
echo "Browser Settings:"
if [ "$BRAVE_INSTALLED" = true ]; then
    echo "Brave:"
    defaults read com.brave.Browser 2>/dev/null | grep -E "AudioProcessingEnabled|MediaRouterAudioCodec|MediaRouterBufferSize" | sed 's/^/  /'
fi

if [ "$CHROME_INSTALLED" = true ]; then
    echo "Chrome:"
    defaults read com.google.Chrome 2>/dev/null | grep -E "AudioProcessingEnabled|MediaRouterAudioCodec|MediaRouterBufferSize" | sed 's/^/  /'
fi

echo ""
echo "System Settings:"
echo "  TCP Delayed ACK: $(sysctl -n net.inet.tcp.delayed_ack)"
echo "  TCP MSS: $(sysctl -n net.inet.tcp.mssdflt)"
echo "  WiFi MTU: $(ifconfig en0 | grep mtu | awk '{print $4}')"

# ============================================================
# STEP 6: Optional Power Management
# ============================================================
step "STEP 6: Optional Power Management Optimization"

echo "Would you like to disable WiFi power saving? (prevents throttling during casting)"
echo "This will disable PowerNap and enable TCP keepalive."
read -p "Apply power management settings? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    sudo pmset -a powernap 0
    sudo pmset -a tcpkeepalive 1
    success "Power management optimized"
else
    warning "Skipped power management optimization"
fi

# ============================================================
# COMPLETION
# ============================================================
echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║                  ✅ SETUP COMPLETE!                      ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""
echo "Next Steps:"
echo "1. Restart your browser(s):"
if [ "$BRAVE_INSTALLED" = true ]; then
    echo "   • Brave: Press ⌘+Q and reopen"
fi
if [ "$CHROME_INSTALLED" = true ]; then
    echo "   • Chrome: Press ⌘+Q and reopen"
fi
echo ""
echo "2. To cast from browser:"
echo "   • Click ⋮ menu → Cast"
echo "   • Select your Android TV"
echo "   • Enjoy smooth casting! 🎉"
echo ""
echo "For troubleshooting, see: COMPLETE_CASTING_SETUP.md"
echo ""
