{
  inputs,
  pkgs,
  ...
}:
{
  environment.systemPackages = [
    inputs.yapfast.packages.${pkgs.system}.default
  ];
}
