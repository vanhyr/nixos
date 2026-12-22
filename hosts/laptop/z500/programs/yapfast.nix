{
  #inputs,
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    #inputs.yapfast.packages.${pkgs.stdenv.hostPlatform.system}.default
    yapfast
  ];
}
