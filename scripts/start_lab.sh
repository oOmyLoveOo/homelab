#!/bin/bash
# ----------------------------------------------------
# Script to initialize the Hybrid Offensive Lab
# Environment: Arch Linux + KVM/QEMU
# ----------------------------------------------------

echo "[+] Starting Cybersecurity Lab Infrastructure..."

# 1. Start Virtual Networks
echo "[*] Activating networks (NAT & Isolated)..."
sudo virsh net-start default 2>/dev/null
sudo virsh net-start Isolated-LAN 2>/dev/null

# 2. Start Virtual Machines
# Array of VMs (Victims first, Attacker last)
VMS=("debian13" "win2k25" "kali")

for vm in "${VMS[@]}"; do
    echo "[*] Booting VM: $vm"
    sudo virsh start $vm
done

echo "[+] Lab is fully operational!"
echo "    -> Access Kali via Virt-Manager"
echo "    -> C2 Redirector active on Raspberry Pi"