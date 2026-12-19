# Dotfiles

My personal dotfiles for setting up a **Debian 13 (Xfce)** development environment using **GNU Stow**.

This repository contains my shell and Neovim configurations, making it easier to reproduce my development environment on a fresh machine.

## Prerequisites
- [GNU Stow](https://www.gnu.org/software/stow/)
- [Git](https://git-scm.com/)
- [Neovim](https://neovim.io/doc/install/)
  
## 1. Install Base Packages

Update your package lists and install the required dependencies:

```bash
sudo apt update
sudo apt install -y git stow zsh curl ripgrep fd-find build-essential
```

> **Note:** Install the latest version of Neovim manually or use an AppImage/tarball in `/opt/nvim` if the version available through APT is outdated.

## 2. Install Oh My Zsh & Powerlevel10k

### Oh My Zsh

Install Oh My Zsh in unattended mode:

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
```

### Powerlevel10k

Clone the Powerlevel10k repository into the Oh My Zsh custom themes directory:

```bash
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
  ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k
```

## 3. Clean Existing Configurations

Remove existing configuration files to prevent conflicts when GNU Stow creates symbolic links.

```bash
rm -f ~/.zshrc ~/.zshenv ~/.p10k.zsh ~/.bashrc
rm -rf ~/.config/nvim
```

> **Warning:** Back up any existing configurations you want to keep before running these commands.

## 4. Clone & Stow Dotfiles

Clone this repository into your home directory.

**Using SSH:**

```bash
git clone git@github.com:ZalaNihir/dotfiles.git ~/dotfiles
```

**Using HTTPS:**

```bash
git clone https://github.com/ZalaNihir/dotfiles.git ~/dotfiles
```

Navigate to the repository and create symbolic links using GNU Stow:

```bash
cd ~/dotfiles
stow .
```

## 5. Final Setup

### Set Zsh as the Default Shell

Change your default shell to Zsh:

```bash
chsh -s "$(which zsh)"
```

Start a new Zsh session:

```bash
exec zsh
```

### Install a Nerd Font

Install a Nerd Font to ensure proper rendering of terminal icons and glyphs.

For example: **JetBrainsMono Nerd Font**

1. Download your preferred Nerd Font.
2. Extract the font files.
3. Copy the font files into:

   ```bash
   ~/.local/share/fonts
   ```

4. Refresh the font cache:

   ```bash
   fc-cache -fv
   ```

5. Open **Xfce Terminal Preferences**.
6. Select your newly installed Nerd Font.

## 6. Verify Neovim

Launch Neovim:

```bash
nvim
```

During the initial launch:

- Allow plugins to install automatically.
- Wait for the plugin installation process to finish.
- Verify that the dashboard loads correctly.
- Check for any plugin or configuration errors.

---

## What's Included?

| Tool | Purpose |
|---|---|
| **GNU Stow** | Dotfile and configuration management |
| **Zsh** | Default shell |
| **Oh My Zsh** | Zsh configuration framework |
| **Powerlevel10k** | Custom shell prompt |
| **Nerd Font** | Terminal icons and glyph support |
| **Neovim** | Configured text editor |
