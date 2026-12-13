{
  delib,
  host,
  lib,
  pkgs,
  ...
}:

delib.module {
  name = "core.xdg";

  options = delib.singleEnableOption (pkgs.stdenv.hostPlatform.isLinux && !host.isMobile);

  home.ifEnabled = {
    xdg.userDirs = {
      enable = true;
      createDirectories = true;
      setSessionVariables = false;
    };

    xdg.mimeApps = {
      enable = true;
      defaultApplicationPackages = lib.optionals host.guiFeatured [ pkgs.vivaldi ];
    };
  };
}
