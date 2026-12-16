# Retro Xfce rice (Linux Mint 22.3 Xfce)

Purple and cream Win3.x-style desktop. These install steps are untested on a fresh system.

## Install
Back up your `~/.config` first, as these files replace your panel and settings.

    sudo apt install git conky-all cmus cava playerctl neofetch
    # run these inside the downloaded folder
    xfce4-panel --quit
    cp -r .config/. ~/.config/
    cp -r .local/. ~/.local/
    sed -i "s|__HOME__|$HOME|g" ~/.local/share/applications/music-widget.desktop ~/.config/xfce4/panel/launcher-*/*.desktop
    pkill xfconfd

Log out and back in.

## Extras
- Theme: get Win3xE from xfce-look.org/p/1309837, copy "ThreeZero Gray" and replace #507eaf with #8a5cd0
- Icons: github.com/tsora1603/pixora-icons
- Fonts: GohuFont and BigBlueTerm437 Nerd Fonts
- Terminal colours: cream-ink (Catppuccin presets from catppuccin/xfce4-terminal)
- Neofetch at startup: add to ~/.bashrc
  `neofetch --ascii ~/.config/neofetch/girl-block.txt --ascii_colors 0`
- Lock screen shuffle: see crontab.txt and lock-shuffle.sh (needs extra setup)

## Credits
Theme, icons, fonts and artwork belong to their creators. Layout inspired by a post on r/unixporn.
