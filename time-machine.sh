#!/bin/bash
# ========================================
# Time Machine Terminal 
# Author: Rupali Sharma
# ========================================
# Features:
# - Past Mode: Shows system snapshot from logs
# - Future Mode: Predicts CPU, Memory, Disk usage
# - Cinematic + Fun with emojis & warnings
# ========================================

animate() {
    for i in {1..3}; do
        echo -n "Traveling through time"
        for j in {1..3}; do
            echo -n "."
            sleep 0.3
        done
        echo
    done
    echo
}

show_past() {
    animate
    echo "Rewinding system state to $1 ago..."
    echo "--------------------------------------"
    echo "Last 10 log entries:"
    journalctl --since="$1 ago" --until="now" | tail -n 10
    echo
    echo "Top Processes Back Then (approx):"
    sar -u 1 3 2>/dev/null | tail -n 5
    echo "--------------------------------------"
}

show_future() {
    animate
    echo "Fast-forwarding system state $1 ahead..."
    echo "--------------------------------------"

    # CPU Prediction (average trend from last 5 samples)
    cpu_avg=$(sar -u 1 5 | awk '/Average/ {print 100 - $8}') # CPU busy avg
    cpu_future=$(echo "$cpu_avg + ($cpu_avg * 0.2)" | bc)   # assume 20% growth
    echo "CPU Prediction: $cpu_future % (avg now $cpu_avg %)"

    # Memory Prediction (using free)
    mem_now=$(free | awk '/Mem/ {print $3/$2 * 100.0}')
    mem_future=$(echo "$mem_now + ($mem_now * 0.15)" | bc) # assume 15% growth
    echo "Memory Prediction: $mem_future % (current $mem_now %)"

    # Disk Prediction (using df)
    disk_now=$(df / | tail -1 | awk '{print $5}' | sed 's/%//')
    disk_future=$(echo "$disk_now + ($disk_now * 0.1)" | bc) # assume 10% growth
    echo "Disk Prediction: $disk_future % (current $disk_now %)"

     echo "--------------------------------------"
    # Mood based warnings
    if (( $(echo "$cpu_future > 90" | bc -l) )); then
        echo "System will be ANGRY! (High CPU)"
    fi
    if (( $(echo "$mem_future > 85" | bc -l) )); then
        echo "System may get ANXIOUS! (Low Memory)"
    fi
    if (( $(echo "$disk_future > 90" | bc -l) )); then
        echo "System might CRY! (Disk Almost Full)"
    fi
    if (( $(echo "$cpu_future < 70" | bc -l) )) && \
       (( $(echo "$mem_future < 70" | bc -l) )) && \
       (( $(echo "$disk_future < 80" | bc -l) )); then
        echo "System will be HAPPY & RELAXED!"
    fi
}

case $1 in
    --past) show_past $2 ;;
    --future) show_future $2 ;;
    *)
        echo "Usage: $0 --past <time> | --future <time>"
        echo "Example: $0 --past 1d  OR  $0 --future 2h"
        ;;
esac

