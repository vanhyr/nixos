{
  pkgs,
  ...
}:
{
  # needs kernel 6.12 or above (deprecated)
  #services.scx = {
  #  enable = true;
  #  #enable = false;
  #  package = pkgs.scx.full;
  #  # scx_bpfland (lightweight for simple hardware)
  #  scheduler = "scx_bpfland";
  #  # scx_lavd (max performance)
  #  #scheduler = "scx_lavd";
  #  #extraArgs = [ "--performance" ];
  #  # scx_rusty (max graphics)
  #  #scheduler = "scx_rusty";
  #};

  # needs kernel 6.12 or above
  services.scx-loader = {
    enable = true;
    #enable = false;
    package = pkgs.scx.full;
    config = {
      # scx_bpfland (lightweight for simple hardware)
      default_sched = "scx_bpfland";
      default_mode = "Auto";
      # scx_lavd (max performance)
      #default_sched = "scx_lavd";
      #default_mode = "lowlatency_mode";
      #scheds.scx_lavd = {
      #  auto_mode = [ "--performance" ];
      #};
      # scx_rusty (max graphics)
      #default_sched = "scx_rusty";
    };
  };
}
