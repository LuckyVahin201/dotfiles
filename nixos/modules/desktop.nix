{ pkgs, ... }:

{
  fonts = {
    enableDefaultPackages = true;
    packages = with pkgs; [ 
      lmodern
      carlito
      caladea
      liberation_ttf
      corefonts
      vista-fonts
    ]
    ++ builtins.filter lib.attrsets.isDerivation (builtins.attrValues pkgs.nerd-fonts);
  };

  services.displayManager.dux-greeter = {
    enable = true;
    compositor.name = "niri";
    configHome = "/home/vahin";
  };

  programs.niri.enable = true;
  boot.plymouth.enable = true;
}