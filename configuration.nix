{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Seoul";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the GNOME Desktop Environment.
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
  };

  # Enable sound with pipewire.
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.song = {
    isNormalUser = true;
    description = "hooreique";
    extraGroups = [ "networkmanager"  "wheel"  "input"  "uinput" ];
    shell = pkgs.zsh;
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?

  nix.settings = {
    extra-substituters = [
      "https://cache.numtide.com"
      "https://hooreique.cachix.org"
    ];
    extra-trusted-substituters = [
      "https://cache.numtide.com"
      "https://hooreique.cachix.org"
    ];
    extra-trusted-public-keys = [
      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
      "hooreique.cachix.org-1:xuPFUhHZkm48tim3zma5/v67Fag5vn8XLBXLiYYeXOE="
    ];
  };

  zramSwap.enable = true;

  networking.firewall = {
    enable = true;
    allowedTCPPortRanges = [ { from = 1025; to = 65535; } ];
    allowedUDPPortRanges = [ { from = 1025; to = 65535; } ];
  };

  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
      AllowUsers = [ "song" ];
      AcceptEnv = [ "COLORTERM" ];
    };
  };

  # Wake-on-Lan
  networking.networkmanager.settings.connection-wol.match-device = "interface-name:enp34s0";
  networking.networkmanager.settings.connection-wol."ethernet.wake-on-lan" = 64; # Magic packet
  services.displayManager.gdm.autoSuspend = false;

  programs.git.enable = true;
  programs.vim.enable = true;
  programs.zsh.enable = true;
  programs.steam.enable = true;
  programs.lisle.enable = true;

  hardware.uinput.enable = true;
  hardware.keyboard.uhk.enable = true;

  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    modesetting.enable = true;
    open = false;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
  };

  fonts.fontconfig.subpixel.rgba = "rgb";

  # For Zen, Orion
  #   flatpak remotes
  #   flatpak remote-add flathub https://dl.flathub.org/repo/flathub.flatpakrepo
  #   flatpak remote-delete flathub
  #   flatpak remote-add orion-beta https://flatpak.orionbrowser.com/orion-beta.flatpakrepo
  #   flatpak remote-delete orion-beta
  #   flatpak install flathub app.zen_browser.zen
  #   flatpak uninstall app.zen_browser.zen
  #   flatpak install orion-beta com.kagi.Orion
  #   flatpak uninstall com.kagi.Orion
  #   flatpak uninstall --unused
  services.flatpak.enable = true;

  services.smartd.enable = true;

  fileSystems."/mnt/projects" = {
    device = "/dev/disk/by-uuid/BC40524740520892";
    fsType = "ntfs3";
    options = [
      "rw"
      "exec"
      "uid=1000" # song
      "gid=100"  # users
      "umask=0022"
      "nofail"
    ];
  };
}
