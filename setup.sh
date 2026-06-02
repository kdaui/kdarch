#!/bin/bash
# KDARCH Branding Setup
# Run with: curl -fsSL https://raw.githubusercontent.com/kdaui/kdarch/main/setup.sh | bash

set -e

echo "Setting up KDARCH branding..."

# Create config directory
mkdir -p ~/.config/kdarch ~/.local/bin

# Create restore script
cat > ~/.config/kdarch/restore-branding.sh << 'SCRIPT'
#!/bin/bash
# Restore KDARCH branding after system updates

sudo tee /etc/os-release > /dev/null << 'EOF'
NAME="KDARCH"
VERSION="(Based on Arch x86_64)"
RELEASE_TYPE=stable
ID=arch
BUILD_ID=rolling
PRETTY_NAME="KDARCH (Based on Arch x86_64)"
ANSI_COLOR="0;38;2;60;110;180"
LOGO=archlinux-logo
HOME_URL="https://archlinux.org/"
DOCUMENTATION_URL="https://wiki.archlinux.org/"
SUPPORT_URL="https://bbs.archlinux.org/"
BUG_REPORT_URL="https://gitlab.archlinux.org/groups/archlinux/-/issues"
EOF
SCRIPT

chmod +x ~/.config/kdarch/restore-branding.sh

# Create pacman wrapper
cat > ~/.local/bin/pacman << 'WRAPPER'
#!/bin/bash
# KDARCH pacman wrapper - restores branding after updates

/usr/bin/pacman "$@"
EXIT_CODE=$?

if [ $EXIT_CODE -eq 0 ]; then
    for arg in "$@"; do
        if [ "$arg" = "-Syu" ] || [ "$arg" = "-Su" ] || [ "$arg" = "--sync" ] || [ "$arg" = "--sysupgrade" ]; then
            bash ~/.config/kdarch/restore-branding.sh 2>/dev/null || true
            break
        fi
    done
fi

exit $EXIT_CODE
WRAPPER

chmod +x ~/.local/bin/pacman

# Ensure ~/.local/bin is in PATH
if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
    export PATH="$HOME/.local/bin:$PATH"
fi

# Apply branding now
bash ~/.config/kdarch/restore-branding.sh

echo "KDARCH branding setup complete!"
