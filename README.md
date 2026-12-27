# PiKVM overrides

Makes a PiKVM V4 Mini look like ordinary hardware to the connected computer, and adds a few keybinds to the web UI.

| Part | What it changes |
|---|---|
| Settings | IOGEAR KVM switch USB identity, relative mouse, unused features off |
| Monitor | BenQ GW2480, 1080p 60 Hz |
| Hardware | 5 mouse buttons, 3 keyboard LEDs, mono mic |
| Keybinds | Caps Lock → Escape, Right Ctrl → Cmd |

Each PiKVM gets its own USB and monitor serial numbers, which stay the same when you run this again.

Run all commands on the PiKVM as root.

## Apply everything

Run again after every PiKVM update. Your old `override.yaml` is backed up.

```bash
curl -fsSL https://github.com/KaySum/pikvm/archive/main.tar.gz | tar xz -C /tmp && bash /tmp/pikvm-main/set-all.sh && reboot
```

## Undo everything

Goes back to stock. Your old `override.yaml` is backed up.

```bash
rw && pacman -S kvmd && cp --backup=numbered /usr/share/kvmd/configs.default/kvmd/override.yaml /etc/kvmd/ && kvmd-edidconf --import-preset=v4mini --apply && reboot || ro
```

## Apply one part

### Settings

Your old `override.yaml` is backed up. Reboot to apply.

```bash
curl -fsSL https://github.com/KaySum/pikvm/archive/main.tar.gz | tar xz -C /tmp && bash /tmp/pikvm-main/set-settings.sh
```

### Monitor

```bash
curl -fsSL https://github.com/KaySum/pikvm/archive/main.tar.gz | tar xz -C /tmp && bash /tmp/pikvm-main/identity/set-monitor.sh
```

### Hardware

Run again after every update.

```bash
curl -fsSL https://github.com/KaySum/pikvm/archive/main.tar.gz | tar xz -C /tmp && bash /tmp/pikvm-main/identity/set-all.sh && reboot
```

After the reboot, check that it worked:

```bash
curl -fsSL https://raw.githubusercontent.com/KaySum/pikvm/main/identity/check-hid-descriptors.sh | bash
```

### Keybinds

Run again after every update. Reload the web UI to apply.

```bash
curl -fsSL https://github.com/KaySum/pikvm/archive/main.tar.gz | tar xz -C /tmp && bash /tmp/pikvm-main/keybinds/set-all.sh
```

## Undo one part

### Settings

Reboot to apply.

```bash
rw && cp --backup=numbered /usr/share/kvmd/configs.default/kvmd/override.yaml /etc/kvmd/; ro
```

### Monitor

```bash
rw && kvmd-edidconf --import-preset=v4mini --apply; ro
```

### Hardware and keybinds

```bash
rw && pacman -S kvmd && reboot
```
