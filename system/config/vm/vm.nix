{ pkgs, config, ... }:

{
  virtualisation = {
    libvirtd = {
      enable = true;
      onShutdown = "shutdown";
      qemu = {
        swtpm.enable = true;
        vhostUserPackages = [ pkgs.virtiofsd ]; 
      };
    };
    # podman = {
    #   enable = true;
    #   dockerCompat = true;
    # };
    docker = {
      enable = true;
    };
  };

  programs.virt-manager.enable = true;
  environment.sessionVariables.LIBVIRT_DEFAULT_URI = "qemu:///system";
}
