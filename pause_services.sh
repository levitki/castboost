#!/bin/bash
# Pause Time Machine and iCloud to Free Up Bandwidth for Casting

echo "⏸️  Pausing bandwidth-intensive services..."
echo ""

# ===================================
# 1. PAUSE TIME MACHINE
# ===================================
echo "1️⃣ Pausing Time Machine..."

# Check if Time Machine is currently running
if tmutil status | grep -q "Running = 1"; then
    echo "   Time Machine is running, stopping current backup..."
    sudo tmutil stopbackup
fi

# Disable automatic Time Machine backups
sudo tmutil disable

echo "   ✅ Time Machine paused"
echo ""

# ===================================
# 2. PAUSE ICLOUD SERVICES
# ===================================
echo "2️⃣ Pausing iCloud services..."

# Pause iCloud Drive sync
killall bird 2>/dev/null && echo "   ✅ iCloud Drive sync paused" || echo "   ℹ️  iCloud Drive not running"

# Note: Other iCloud services (Photos, etc.) need to be paused via System Settings
echo ""

# ===================================
# STATUS CHECK
# ===================================
echo "📊 Current Status:"
echo "   Time Machine: $(tmutil currentphase)"
echo "   Time Machine Auto-Backup: Disabled"
echo ""

# ===================================
# RESUME INSTRUCTIONS
# ===================================
echo "🔄 To resume after casting:"
echo ""
echo "Time Machine:"
echo "   sudo tmutil enable"
echo "   sudo tmutil startbackup"
echo ""
echo "iCloud Drive:"
echo "   killall bird && sleep 2 && open -a Finder"
echo "   (This will restart iCloud Drive sync)"
echo ""

echo "✅ Services paused! Your network bandwidth is now optimized for casting."
