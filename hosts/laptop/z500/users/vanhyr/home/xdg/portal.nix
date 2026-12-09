{
  pkgs,
  #inputs,
  ...
}:
{
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = with pkgs; [
      #inputs.luciole.packages.${stdenv.hostPlatform.system}.default
      xdg-desktop-portal-gtk
    ];
    config = {
      common = {
        default = [
          "gtk"
        ];
        #"org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
      };
      # not sure about dwm, but this is the structure for hyprland and so
      dwm = {
        default = [
          "gtk"
        ];
        "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
        "org.freedesktop.impl.portal.Access" = [ "gtk" ];
        "org.freedesktop.impl.portal.Notification" = [ "gtk" ];
      };
    };
  };
}
