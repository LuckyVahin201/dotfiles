{
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia.open = true;
  hardware.graphics.enable = true;

  hardware.openrazer.enable = true;

  fileSystems."/mnt/games" = {
    device = "/dev/disk/by-uuid/6e9a552e-ea75-4bb4-8a36-aa3316c8b6b1";
    fsType = "ext4";
    options = [ "nofail" ];
  };
}