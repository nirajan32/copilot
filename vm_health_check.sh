#!/bin/bash

# Function to check CPU utilization
check_cpu() {
    cpu_usage=$(top -bn1 | grep 'Cpu(s)' | sed "s/.*, \([0-9.]*\)%* id.*/\1/" | awk '{print 100 - $1}')
    echo "CPU Utilization: \\$cpu_usage%"
    if (( \\$cpu_usage < 60 )); then
        echo "Status: Not Healthy"
    else
        echo "Status: Healthy"
    fi
}

# Function to check memory utilization
check_memory() {
    mem_usage=$(free | grep Mem | awk '{print $3/$2 * 100.0}')
    echo "Memory Utilization: \\$mem_usage%"
    if (( \\$mem_usage > 60 )); then
        echo "Status: Not Healthy"
    else
        echo "Status: Healthy"
    fi
}

# Function to check disk space utilization
check_disk() {
    disk_usage=$(df / | grep / | awk '{ print $5 }' | sed 's/%//g')
    echo "Disk Space Utilization: \\$disk_usage%"
    if (( \\$disk_usage > 60 )); then
        echo "Status: Not Healthy"
    else
        echo "Status: Healthy"
    fi
}

# Function to explain health status
explain_status() {
    echo "Detailed Health Status Explanation:"
    echo "- CPU utilization: Should be below 60% for healthy.
    - Memory utilization: Should be below 60% for healthy.
    - Disk space utilization: Should be below 60% for healthy."
}

# Main script execution
if [[ "\$1" == "explain" ]]; then
    explain_status
else
    check_cpu
    check_memory
    check_disk
fi
