# Yvan Vivid - 'black-umbrella' NixOS config
{
  lib,
  pkgs,
  inputs,
  ...
}: {
  imports = with inputs.nixos-hardware.nixosModules; [
    ./hardware-configuration.nix
    common-pc-laptop
    common-pc-laptop-ssd
  ];

  boot = {
    kernelPackages = pkgs.linuxPackages_7_0;

    kernelParams = [
       # TODO: figure out what params are necessary
    ];
  };

  hardware.sensor.iio.enable = true;
  services.thermald.enable = true;

  yvan = {
    name = "black-umbrella";
    primary = "hexxiiiz";

    machine.laptop.enable = true;
    dev.full = true;

    services = {
      docker.enable = true;
      ssh.enable = true;
    };

    environments = {
      runtime.enable = true;
      graphical = {
        sway.enable = true;
        apps.enable = true;
      };
    };
  };
}
