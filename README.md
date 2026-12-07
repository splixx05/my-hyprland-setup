# My Hyprland Setup 🐧📦

### A arch based setup with hyprland as a DE

My definition of a consistent, clean and harmonious DE is to use it without a GUI.
So I decided to only use programs that run via a terminal (with the exception of the browser and the mail client).

![Screenshot clean DE](assets/DE-clear.png)

The runtime environments and dotfiles are kept very minimalistic and require almost no memory.
This leaves more space and time for the cool stuff :)

![Screenshot of a harmonic DE](assets/DE-info.png)

---

## 🔧 Features

This setup uses Arch Linux as the basis (but can also work under other distros).
To keep the environment harmonious I use most of the features via Hyprland itself:

- Hyprpaper
- Hypridle
- Hyprlock
- Hyprdock
- Hyprpicker
- GTK-3.0
- QT6CT
- Waybar
- Wlogout
- Wofi

Take also a look to basepkg.txt in the repo under "basis-setup".

---

## 🚀 Installation & Usage

The best way to use the setup is as follows:

- Clone this repo
- first install the basic setup for Arch Linux.
- move fonts & icons to the appropriate folder for your distro
- move the folder “dotfiles” to your home directory
- change to $HOME/dotfiles
- execute this command:

```
$ stow .
```

You can then fine-tune the settings in the dotfiles according to your wishes

## 📋 Requirements

The repository includes a basic setup (based on Arch), meaning nothing extra needs to be installed.
If you prefer to use a different setup, make sure to install the following packages:

- Alacritty or wezterm
- Zsh
- Optional: Oh-My-Zsh (I don't use it, but it's possible as well)
- Tmux
- Neovim
- Gum
- JetbrainsMono Nerd Font
- Noto Color Emoji (emoji font)

## 🛡️ Safety

I give no guarantee of functionality or compatibility for this setup, so each installation must be checked individually.
I am happy to receive feedback, but can only provide limited support.
Therefore, use this setup at your own risk.

## 📃 License

**MIT** – feel free to fork, improve, and share!
