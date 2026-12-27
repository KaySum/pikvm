# PiKVM overrides

Run on the PiKVM as root.

Apply everything at once (again after every update; the old `override.yaml` is backed up):

```bash
curl -fsSL https://github.com/KaySum/pikvm/archive/main.tar.gz | tar xz -C /tmp && bash /tmp/pikvm-main/set-all.sh && reboot
```

Settings (replaces the existing `override.yaml`):

```bash
rw && curl -fsSL https://raw.githubusercontent.com/KaySum/pikvm/main/override.yaml -o /etc/kvmd/override.yaml; ro
```

HDMI monitor identity (BenQ GW2480, 1080p 60 Hz):

```bash
rw && curl -fsSL https://raw.githubusercontent.com/KaySum/pikvm/main/identity/benq-gw2480.hex -o /tmp/edid.hex && kvmd-edidconf --import=/tmp/edid.hex --apply; ro
```

Hardware overrides (again after every update):

```bash
curl -fsSL https://github.com/KaySum/pikvm/archive/main.tar.gz | tar xz -C /tmp && bash /tmp/pikvm-main/identity/set-all.sh && reboot
```

Check the hardware overrides (after the reboot):

```bash
curl -fsSL https://raw.githubusercontent.com/KaySum/pikvm/main/identity/check-hid-descriptors.sh | bash
```

Keybinds: Caps Lock sends Escape, Left Alt sends Cmd (reload the web UI after; again after every update):

```bash
curl -fsSL https://github.com/KaySum/pikvm/archive/main.tar.gz | tar xz -C /tmp && bash /tmp/pikvm-main/keybinds/set-all.sh
```

Undo everything at once (V4 Mini; back to stock, with the old `override.yaml` backed up):

```bash
rw && pacman -S kvmd && cp --backup=numbered /usr/share/kvmd/configs.default/kvmd/override.yaml /etc/kvmd/ && kvmd-edidconf --import-preset=v4mini --apply && reboot || ro
```

Undo the settings (restores the stock `override.yaml`, keeping a backup):

```bash
rw && cp --backup=numbered /usr/share/kvmd/configs.default/kvmd/override.yaml /etc/kvmd/; ro
```

Undo the hardware overrides and keybinds (reinstalls KVMD):

```bash
rw && pacman -S kvmd && reboot
```

Undo the HDMI monitor identity (V4 Mini):

```bash
rw && kvmd-edidconf --import-preset=v4mini --apply; ro
```
