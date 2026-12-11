{ config, pkgs, ... }:

{
  programs.obs-studio = {
    enable = true;
    plugins = [ pkgs.obs-studio-plugins.wlrobs ];
    package = pkgs.obs-studio.override {
      cudaSupport = true;
    };
  };
}
