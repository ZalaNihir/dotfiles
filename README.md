# Arch Linux Dotfiles

My personal Arch Linux configuration managed using [GNU Stow](https://www.gnu.org/software/stow/).

This repository contains my configurations for the shell, terminal, window manager, status bar, application launcher, text editor and desktop utilities.

The goal is to keep everything organized, reproducible and easy to deploy on a fresh Arch Linux installation.

## Repository Structure

```text
dotfiles/
├── alacritty/
│   └── .config/alacritty/
├── i3/
│   └── .config/i3/
├── nvim/
│   └── .config/nvim/
├── picom/
│   └── .config/picom/
├── polybar/
│   └── .config/polybar/
├── rofi/
│   └── .config/rofi/
├── shell/
│   ├── .bashrc
│   ├── .p10k.zsh
│   ├── .zshenv
│   └── .zshrc
├── Thunar/
│   └── .config/Thunar/
└── xfce4/
    └── .config/xfce4/
```

Each directory is an independent GNU Stow package.

## Software

| Software | Purpose |
|---|---|
| [i3](https://i3wm.org/) | Tiling window manager |
| [Polybar](https://github.com/polybar/polybar) | Status bar |
| [Rofi](https://github.com/davatorium/rofi) | Application launcher |
| [Picom](https://github.com/yshui/picom) | X11 compositor |
| [Alacritty](https://alacritty.org/) | Terminal emulator |
| [Neovim](https://neovim.io/) | Text editor |
| [Zsh](https://www.zsh.org/) | Shell |
| [Oh My Zsh](https://ohmyz.sh/) | Zsh configuration framework |
| [Powerlevel10k](https://github.com/romkatv/powerlevel10k) | Zsh prompt |
| [Thunar](https://docs.xfce.org/xfce/thunar/start) | File manager |
| [XFCE](https://www.xfce.org/) | Desktop utilities and settings |
| [GNU Stow](https://www.gnu.org/software/stow/) | Dotfiles management |

## Installation

These instructions assume a fresh Arch Linux installation with an X11-based desktop environment.

### 1. Update the system

```bash
sudo pacman -Syu
```

### 2. Install essential tools

Install Git, GNU Stow, development tools and common utilities.

```bash
sudo pacman -S --needed \
    git \
    stow \
    base-devel \
    curl \
    wget \
    unzip \
    zip \
    tar \
    gzip \
    make \
    gcc \
    clang \
    cmake \
    pkgconf \
    ripgrep \
    fd \
    fzf
```

### 3. Install shell dependencies

Install Zsh:

```bash
sudo pacman -S --needed zsh
```

Install Oh My Zsh:

```bash
git clone https://github.com/ohmyzsh/ohmyzsh.git \
    ~/.oh-my-zsh
```

Install Powerlevel10k:

```bash
git clone --depth=1 \
    https://github.com/romkatv/powerlevel10k.git \
    ~/.oh-my-zsh/custom/themes/powerlevel10k
```

If your `.zshrc` uses the following plugins, install them as well:

```bash
git clone https://github.com/zsh-users/zsh-autosuggestions \
    ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions

git clone https://github.com/zsh-users/zsh-syntax-highlighting.git \
    ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
```

Set Zsh as the default shell:

```bash
chsh -s "$(command -v zsh)"
```

The shell configuration will be deployed later using GNU Stow.

### 4. Install desktop environment and utilities

Install i3:

```bash
sudo pacman -S --needed i3-wm
```

Install Polybar, Rofi and Picom:

```bash
sudo pacman -S --needed \
    polybar \
    rofi \
    picom
```

Install XFCE utilities and Thunar:

```bash
sudo pacman -S --needed \
    thunar \
    xfce4-panel \
    xfce4-settings \
    xfce4-session \
    xfdesktop \
    xfwm4 \
    xfce4-screenshooter
```

### 5. Install terminal and fonts

Install Alacritty:

```bash
sudo pacman -S --needed alacritty
```

Install common fonts and Font Awesome icons:

```bash
sudo pacman -S --needed \
    noto-fonts \
    noto-fonts-emoji \
    ttf-dejavu \
    ttf-font-awesome
```

Refresh the font cache:

```bash
fc-cache -fv
```

The Alacritty Tokyo Night theme is included in this repository.

### 6. Install Neovim and development dependencies

Install Neovim:

```bash
sudo pacman -S --needed neovim
```

Install development and build dependencies:

```bash
sudo pacman -S --needed \
    base-devel \
    gcc \
    clang \
    make \
    cmake \
    unzip \
    curl \
    git \
    ripgrep \
    fd \
    fzf \
    nodejs \
    npm \
    python \
    python-pip
```

#### Install Rust and Cargo

Install Rust using rustup:

```bash
sudo pacman -S --needed rustup

rustup default stable
```

Verify the installation:

```bash
rustc --version
cargo --version
```

#### Install Tree-sitter CLI

Install Tree-sitter CLI using Cargo:

```bash
cargo install tree-sitter-cli
```

Verify:

```bash
tree-sitter --version
```

Neovim's Tree-sitter plugin and other configured plugins are managed by the Neovim plugin manager. They can be installed when Neovim is launched.

**Note:** Some language servers and formatters may require additional runtimes. Install those according to the languages you use and the tools configured in your Neovim setup.

### 7. Install additional utilities (optional)

Some desktop configurations may use additional programs for screenshots, audio control, notifications, wallpaper management and display configuration.

Install these only if your configuration references them:

```bash
sudo pacman -S --needed \
    feh \
    dunst \
    playerctl \
    pavucontrol \
    xorg-xrandr \
    xorg-xsetroot
```

### 8. Clone this repository

Once the required software is installed:

```bash
git clone https://github.com/ZalaNihir/dotfiles.git ~/dotfiles

cd ~/dotfiles
```

### 9. Deploy configurations using GNU Stow

GNU Stow creates symbolic links from the repository into your home directory.

Before deploying, back up any existing configuration files that would conflict with these packages.

Deploy all configurations with one command:

```bash
stow --target="$HOME" \
    shell nvim alacritty picom i3 polybar rofi Thunar xfce4
```

That's it! Your configurations are now linked to your home directory.

You can verify the links using:

```bash
ls -la ~
ls -la ~/.config
```

## Managing Dotfiles

All configuration changes should be made directly inside this repository.

For example, to edit the i3 configuration:

```bash
nvim ~/dotfiles/i3/.config/i3/config
```

Changes are automatically reflected in the active configuration because Stow uses symbolic links.

### Add a new configuration

Create a new package and reproduce the target directory structure inside it.

Example:

```bash
mkdir -p ~/dotfiles/example/.config/example

stow --target="$HOME" example
```

### Remove a package

To remove the symbolic links for an individual package:

```bash
stow --delete --target="$HOME" nvim
```

This removes the links, not the configuration files stored in the repository.

### Update dotfiles

Commit and push your changes:

```bash
cd ~/dotfiles

git add .
git commit -m "Update dotfiles"
git push origin main
```

## Notes

- These configurations are primarily designed for my Arch Linux environment.
- The desktop configuration assumes an X11-based session.
- Neovim plugins are managed separately by the Neovim plugin manager.
- Some optional utilities may not be required on every machine.
- Always back up existing configurations before deploying dotfiles on a new system.

## License

Personal configuration files. Feel free to explore and adapt them for your own setup.
