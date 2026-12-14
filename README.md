# Anime Bunny Girl for Omarchy

A dark Omarchy desktop theme with a black background and blue accents.

## Screenshots

![Alacritty showing the terminal palette beside Neovim editing colors.toml](gallery-submission/anime-bunny-girl.webp)

![Omarchy desktop with the Anime Bunny Girl wallpaper, status bar, and dock](preview-desktop.webp)

## Install the desktop theme

```bash
omarchy theme install https://github.com/yourksatra/anime-bunny-girl-theme.git
```

## Optional Plymouth boot icon

On Omarchy with Plymouth, mkinitcpio, and Limine, the add-on uses the current shutdown icon during boot, including at the LUKS prompt. It builds a local Plymouth theme from the files on your machine. It was checked against the Plymouth files from `omarchy-settings 4.6.1-1`.

Apply the desktop theme first so Omarchy generates the shutdown icon with its accent. From the repository checkout, run the preparation step as your regular user.

```bash
build_dir=$(bash plymouth/prepare.sh)
```

If preparation succeeds, install the generated theme and rebuild the Limine boot images.

```bash
test -n "$build_dir" &&
sudo install -d -m 0755 /usr/share/plymouth/themes/omarchy-boot-icon &&
sudo install -m 0644 -- "$build_dir"/* /usr/share/plymouth/themes/omarchy-boot-icon/ &&
sudo plymouth-set-default-theme omarchy-boot-icon &&
sudo limine-mkinitcpio
```

Check that the rebuild succeeds and that `plymouth-set-default-theme` prints `omarchy-boot-icon` before rebooting. At the next boot, check that the icon appears and that the LUKS passphrase still unlocks the disk.

To check the files inside the rebuilt boot image, set `uki` to the EFI image listed in your active Limine entry.

```bash
uki=/boot/EFI/Linux/omarchy_linux-omarchy.efi
initrd_check=$(mktemp)
objcopy -O binary --only-section=.initrd "$uki" "$initrd_check" &&
  lsinitcpio "$initrd_check" | grep -E 'plymouth/themes/omarchy-boot-icon/(omarchy-boot-icon\.plymouth|omarchy-boot-icon\.script|boot-icon\.png)$'
unlink "$initrd_check"
```

The listing should show all three files.

The boot icon keeps the accent it had when the add-on was prepared. To refresh it after switching desktop themes, repeat the preparation, installation, and rebuild.

To restore the stock splash, run these commands and reboot after the rebuild succeeds.

```bash
sudo plymouth-set-default-theme omarchy
sudo limine-mkinitcpio
```
# anime-bunny-girl-theme
