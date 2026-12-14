{
  delib,
  host,
  inputs,
  lib,
  pkgs,
  ...
}:

let
  wlctl = inputs.wlctl.packages.${pkgs.stdenv.hostPlatform.system}.default;
in

delib.module {
  name = "core.networking";

  options = delib.singleEnableOption true;

  nixos.ifEnabled = {
    networking = {
      hostName = host.name;
      networkmanager.enable = true;
      firewall.enable = true;
    };

    environment.systemPackages = lib.optionals host.guiFeatured [ wlctl ];
  };

  darwin.ifEnabled = {
    networking = {
      hostName = host.name;
    };
  };
}
