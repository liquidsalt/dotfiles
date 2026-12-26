{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    helium            # web browser
    kitty             # terminal emulator
    nautilus          # file manager
    varia             # download manager
    loupe             # image viewer
    drawing           # test image viewer
    celluloid         # video viewer

    awww              # still wallpaper manager
    mpvpaper          # video wallpaper manager

    spotify           # music player
    unstable.vesktop           # discord + vencord
    deltachat-desktop # messaging

    blender           # 3d modeling
    libresprite       # pixel art editor

    obsidian          # notes
    anki              # flashcards

    # Game Perf Monitoring
    mangohud
    goverlay

    # heroic game launcher
    (heroic.override {
      extraPkgs = pkgs': [
        pkgs'.gamemode
        pkgs'.gamescope
      ];
    })

    (pkgs.prismlauncher.override { # minecraft launcher
      additionalLibs = with pkgs; [
        libx11
        libxtst
        libxt
        libxinerama
        libxcb
        libxkbcommon
      ];
    })
    libXtst        # needed for mcsr

    # Emulators
    ryubing          # switch
    cemu             # wii u
    unstable.shadps4 # ps4
    pcsx2            # ps2

    # Office Suite
    libreoffice
    hunspell
    hunspellDicts.en-us
    hunspellDicts.fr-moderne

    # testing stuff
    chezmoi
    wayle
  ];

  # Helium only installs extensions from a root policy, the applied profile puts its own in this folder
  systemd.tmpfiles.rules = [ "d /var/lib/dotfiles/helium-policy 0755 commander users -" ];
  environment.etc."chromium/policies/managed".source = "/var/lib/dotfiles/helium-policy";

  # Gaming
  users.users.commander.extraGroups = [ "gamemode" ];
  programs.gamemode.enable  = true;
  programs.steam.enable = true;

  # testing stuff
  hardware.bluetooth.enable = true;
  networking.networkmanager.enable = true;
  services.upower.enable = true;
  services.power-profiles-daemon.enable = true;
}
