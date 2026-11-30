{ pkgs, ... }:

{
  # apps that need system stuff otherwise they go into home manager.
  programs._1password.enable = true;
  programs._1password-gui = {
    enable = true;
    polkitPolicyOwners = [ "vahin" ];
  };
  programs.dux-shell.enable = true;

  # dev stuff
  programs.git.enable = true;
  programs.nix-ld.enable = true;

  # hopefully this makes soloist work?
  programs.nix-ld.libraries = [ pkgs.libpulseaudio ];

  # games? unlimited games. but no games :(
  programs.steam.enable = true;
  programs.steam.extraCompatPackages = [ pkgs.proton-ge-bin ];

  # file manager
  programs.thunar.enable = true;
  services.gvfs.enable = true;
  services.tumbler.enable = true;
  services.udisks2.enable = true;
  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
      pkgs.xdg-desktop-portal-gnome
    ];
    config.niri = {
      default = [ "gnome" "gtk" ];
      "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
    };
  };

  # native app image support for things that make no sense to become flakes
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  # NixOS config (system level)
  security.wrappers.btop = {
    source = "${pkgs.btop.override { cudaSupport = true; }}/bin/btop";
    capabilities = "cap_perfmon+ep";
    owner = "root";
    group = "root";
  };

  environment.systemPackages = with pkgs;  [
    (writeShellScriptBin "rebuild" ''
      sudo nixos-rebuild "''${1:-switch}" --flake /etc/nixos#hades
    '')

    ncdu
    sbctl
    xwayland-satellite
    lutris
    heroic
    nixd
    nixfmt-rfc-style
  ];
}