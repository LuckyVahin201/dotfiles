{ lib, pkgs, ... }:

{
  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";
    configurationLimit = 50;
  };
  boot.loader.efi.canTouchEfiVariables = true;

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  networking.hostName = "hades";
  networking.networkmanager.enable = true;

  virtualisation.docker.enable = true;
  programs.direnv.enable = true;
  programs.direnv.nix-direnv.enable = true;

  services.gnome.gnome-keyring.enable = true;
  programs.seahorse.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true;
  security.pam.services.hyprlock.enableGnomeKeyring = true;

  time.timeZone = "Europe/London";

  services.printing.enable = true;
  services.printing.drivers = with pkgs; [
    hplip # its in the name - hp driver
  ];
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  i18n.defaultLocale = "en_GB.UTF-8";
  i18n.extraLocaleSettings = lib.genAttrs [
    "LC_ADDRESS"
    "LC_IDENTIFICATION"
    "LC_MEASUREMENT"
    "LC_MONETARY"
    "LC_NAME"
    "LC_NUMERIC"
    "LC_PAPER"
    "LC_TELEPHONE"
    "LC_TIME"
  ] (_: "en_GB.UTF-8");

  services.tailscale = {
    enable = true;
    openFirewall = true;
    useRoutingFeatures = "client";
    extraSetFlags = [ "--operator=vahin" ];
  };

  services.resolved.enable = true;
  networking.networkmanager.unmanaged = [ "tailscale0" ];

  services.xserver.xkb.layout = "gb";
  console.keyMap = "uk";

  users.users.vahin = {
    isNormalUser = true;
    description = "Vahin M";
    extraGroups = [ "networkmanager" "wheel" "openrazer" "docker"];
  };
}