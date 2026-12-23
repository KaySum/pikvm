# PiKVM overrides

Run on the PiKVM as root.

Settings (replaces the existing `override.yaml`):

```bash
rw && curl -fsSL https://raw.githubusercontent.com/KaySum/pikvm/main/override.yaml -o /etc/kvmd/override.yaml; ro
```

Hardware overrides (again after every update):

```bash
curl -fsSL https://github.com/KaySum/pikvm/archive/main.tar.gz | tar xz -C /tmp && bash /tmp/pikvm-main/set-all.sh && reboot
```

Check the hardware overrides (after the reboot):

```bash
curl -fsSL https://raw.githubusercontent.com/KaySum/pikvm/main/check-hid-descriptors.sh | bash
```

Undo the settings (restores the stock `override.yaml`, keeping a backup):

```bash
rw && cp --backup=numbered /usr/share/kvmd/configs.default/kvmd/override.yaml /etc/kvmd/; ro
```

Undo the hardware overrides (reinstalls KVMD):

```bash
rw && pacman -S kvmd && reboot
```
