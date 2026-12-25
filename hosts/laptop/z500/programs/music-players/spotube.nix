{
  pkgs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    spotube
    #self.inputs.spotube-nix.packages.${pkgs.stdenv.hostPlatform.system}.default
    yt-dlp
  ];
}
