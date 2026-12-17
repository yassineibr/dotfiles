{ inputs, pkgs, ... }:
let
  pkgs-unstable = inputs.hyprland.inputs.nixpkgs.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  imports = [
    ../cache/hyprland.nix
    ../services/greetd.nix
    ./xdg.nix
    # inputs.hyprland.nixosModules.default
  ];

  # Noctalia Services
  services.gnome.evolution-data-server.enable = true;

  # Fix wayland for electron based apps
  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  hardware.brillo.enable = true;

  services.gvfs.enable = true;

  # Piper service (logitech mouse)
  services.ratbagd.enable = true;

  services.upower.enable = true;

  programs.hyprland = {
    enable = true;
    # package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    # package = pkgs.unstable.hyprland;
  };

  hardware.graphics = {
    package = pkgs-unstable.mesa;

    # if you also want 32-bit support (e.g for Steam)
    enable32Bit = true;
    package32 = pkgs-unstable.pkgsi686Linux.mesa;
  };

  # hardware.graphics = {
  #   package = pkgs.unstable.mesa;
  #
  #   # if you also want 32-bit support (e.g for Steam)
  #   # driSupport32Bit = true;
  #   package32 = pkgs.unstable.pkgsi686Linux.mesa;
  # };

  security.pam.services.hyprlock = { };

  # gnome polkit and keyring are used for hyprland sessions
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true;

  # security.pam.services.login.kwallet.enable = true;
}
