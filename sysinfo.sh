#!/bin/bash

echo "====================================="
echo "      SYSTEM INFORMATION TOOL"
echo "====================================="
echo


while true; do
    echo "Welcome, select one of the following options using the number keys:"
    echo "1: Show System Info"
    echo "2: Show Disk Usage"
    echo "3: Show Current Users"
    echo "4: Show Top Processes"
    echo "5: Exit"

    read -p "Enter your choice [1-4]: " choice
    echo


    if [ "$choice" == "1" ]; then
        echo "You selected Option 1: Show System Info"
        echo "-------------------------------------"
        
        if [ -f /etc/os-release ]; then
            os_name=$(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')
        else
            os_name=$(uname -o)
        fi
        echo "Operating System: $os_name"

    
        hostname_val=$(hostname)
        echo "Hostname: $hostname_val"

        kernel_version=$(uname -r)
        echo "Kernel Version: $kernel_version"

        
        uptime_pretty=$(uptime)
        echo "System Uptime: $uptime_pretty"

        echo "-------------------------------------"
        echo

    elif [ "$choice" == "2" ]; then
        echo "You selected Option 2: Show Disk Usage"
        echo "-------------------------------------"
        df -h
        echo "-------------------------------------"
        echo

    elif [ "$choice" == "3" ]; then
        echo "You selected Option 3: Show Current Users"
        echo "-------------------------------------"
        who
        echo "-------------------------------------"
        echo

     elif [ "$choice" == "4" ]; then
      echo "You selected Option 4: Show Top Processes"
      echo "-------------------------------------"
      printf "+------+-------+--------+-------------+\n"
      printf "| %-4s | %-5s | %-6s | %-11s |\n" "PID" "User" "CPU%" "Command"
      printf "+------+-------+--------+-------------+\n"
      ps -axo pid,user,pcpu,comm -r | head -n 6 | tail -n 5 | \
      awk '{printf "| %-4s | %-5s | %5s%% | %-11s |\n", $1, $2, $3, $4}'
      printf "+------+-------+--------+-------------+\n"

     elif [ "$choice" == "5" ]; then
        echo "Exiting the program. Goodbye!"
        echo
        exit 0
   

    else
        echo "Invalid option! Please enter a number between 1 and 4."
        echo
    fi

    read -p "Press Enter to return to the main menu..."
    clear
done



