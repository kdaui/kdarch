# KDARCH

Custom branding for Arch Linux. Replaces the OS name with "KDARCH".

```bash
curl -fsSL https://raw.githubusercontent.com/kdaui/kdarch/main/setup.sh | bash
```

## What it does

- Overwrites `/etc/os-release` with KDARCH branding
- Creates a `pacman` wrapper at `~/.local/bin/pacman` that restores branding after system upgrades
- Restores branding immediately on first run
