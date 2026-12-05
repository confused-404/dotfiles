# Dotfiles

This repository contains personal shell, editor, terminal multiplexer, Git, Codex, Ghostty, and WezTerm configuration.

## Installation

Run the installer from this checkout on Ubuntu or Kubuntu.
Kubuntu 24.04 uses the Ubuntu 24.04 package profile, which installs clipboard tools for Wayland and X11.
The installer backs up existing configurations beside their original paths before linking this checkout.
Run the default installation to link the standard configurations into your home directory:

```sh
./install.sh
```

The default installation links Bash, Starship, Fastfetch, Git, tmux, Neovim, Codex, Ghostty, and the shared `AGENTS.md` file.
Interactive Bash uses the Starship prompt from `starship/starship.toml`, linked at `~/.starship`.
The package step installs Starship with Cargo if it is missing.
Interactive Bash terminals display the system summary from `fastfetch/config.jsonc` at startup.
If Fastfetch is missing and apt cannot find it, the installer enables the [Fastfetch Ubuntu PPA](https://github.com/fastfetch-cli/fastfetch#installation).
Ghostty reads its configuration from `$XDG_CONFIG_HOME/ghostty/config.ghostty`, defaulting to `~/.config/ghostty/config.ghostty`.
Place custom themes in `ghostty/themes/` and select one by filename in `ghostty/config.ghostty`.
The installer links each theme into Ghostty’s user themes directory.
To expose your existing executable AppImage as `~/.local/bin/ghostty`, pass its path:

```sh
./install.sh --ghostty-appimage ~/Applications/Ghostty-1.4.0-x86_64.AppImage
```

Run the same command with the new filename when you replace the AppImage.

To also link every tracked software configuration, including WezTerm, run:

```sh
./install.sh --all
```

Use `./install.sh --help` to view the available options.
