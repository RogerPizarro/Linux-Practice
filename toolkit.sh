#!/bin/bash
# =======================================
# SCRIPT: toolkit.sh
# AUTOR: Jeikell Pizarro
# DESCRIPCIÓN: Menú para ejecutar scripts de administración.
# =======================================

while true; do
    clear
    echo "======================================="
    echo "   🛠️  Jeikell Linux Admin Toolkit"
    echo "======================================="
    echo "1) System maintenance (update & clean)"
    echo "2) Backup home directory"
    echo "3) User audit (list system users)"
    echo "4) System monitor (CPU, RAM, disk)"
    echo "5) Cleanup old logs"
    echo "0) Exit"
    echo "---------------------------------------"
    read -p "Choose an option: " opt

    case "$opt" in
        1)
            echo "Running maintenance..."
            sleep 1
            ./maintenance.sh
            read -p "Press Enter to continue..." dummy
            ;;
        2)
            echo "Running home backup..."
            sleep 1
            ./backup_home.sh
            read -p "Press Enter to continue..." dummy
            ;;
        3)
            echo "Running user audit..."
            sleep 1
            ./user_audit.sh
            read -p "Press Enter to continue..." dummy
            ;;
        4)
            echo "Running system monitor..."
            sleep 1
            ./system_monitor.sh
            read -p "Press Enter to continue..." dummy
            ;;
        5)
            echo "Running logs cleanup..."
            sleep 1
            ./cleanup_logs.sh
            read -p "Press Enter to continue..." dummy
            ;;
        0)
            echo "Exiting toolkit. Bye!"
            exit 0
            ;;
        *)
            echo "Invalid option. Try again."
            sleep 1
            ;;
    esac
done
