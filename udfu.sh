#!/usr/bin/env bash
echo "Welcome to Unsafe Disk Flashing Utility v1.0.0"
if ! command -v "dd" >/dev/null 2>&1; then 
  echo "How do you have a system so archaic that it doesn't have the Disk Destroyer? Exiting!"
  exit 1
fi
read -ep "What file do you want me to copy FROM? (ABSOLUTE PATHS ONLY!!!) " input
if [[ "$input" != /* ]]; then
  echo "Warning: Not absolute path! Exiting..."
  exit 1
fi
read -ep "What file/drive do you want me to copy TO? (ABSOLUTE PATHS ONLY!!!) " input2
if [[ "$input2" != /* ]]; then
  echo "Warning: Not absolute path! Exiting..."
  exit 1;
fi
echo "Brace up, you might need your password for this one!"
sudo dd if="$input" of="$input2" bs=4M status=progress conv=fsync
echo "Done!"
exit 0
