# Force FSG Nav Bar

KernelSU/Magisk-style module for MIUI/HyperOS devices where this command works
manually but gets reset after reboot:

```sh
settings put global force_fsg_nav_bar 1
```

The module does not mount or replace system files and does not kill SystemUI.
It runs from `service.sh` after boot completes, then repeats the setting for
about three minutes because MIUI/HyperOS can rewrite it during startup.

## Build

```sh
./build.sh
```

The ZIP is written to `dist/`.

## Install

Install the generated ZIP from KernelSU/KernelSU Next or Magisk.

The module action button applies the setting immediately after install.

## Remove

Removing the module runs `uninstall.sh`, which sets `force_fsg_nav_bar` back to
`0`. Disabling the module only stops future boot persistence.
