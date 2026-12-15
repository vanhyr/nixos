{
  #lib,
  ...
}:
{
  nix = {
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 30d";
    };
    optimise = {
      automatic = true;
      dates = [ "daily" ];
    };
    settings = {
      cores = 0; # use all threads (default)
      #cores = 8;
      max-jobs = "auto"; # as many derivations as cores (auto)
      #use-xdg-base-directories = true;
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      auto-optimise-store = true;
      extra-substituters = [
        "https://nix-community.cachix.org"
        #"https://noctalia.cachix.org"
      ];
      extra-trusted-public-keys = [
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        #"noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      ];
    };
  };
  nixpkgs = {
    config = {
      #enableParallelBuildingByDefault = true; # will rehash all builds, not using cache
      allowUnfree = true;
      #allowUnfreePredicate = (_:true); # TODO -> see how to integrate this
      nvidia.acceptLicense = true;
      #allowBroken = true; # general option, allow broken packages

      # granular allowing of broken packages
      problems.handlers = {
        nvidia-x11.broken = "warn"; # or "ignore"
        cups.broken = "warn";
        "gtk+".broken = "warn"; # or "ignore" (temporal fix for onlyoffice)
      };

      # granular allowing of broken packages
      #allowBrokenPredicate =
      #  pkg:
      #  builtins.elem (lib.getName pkg) [
      #    "nvidia-x11"
      #    "cups"
      #  ];
    };
  };
}
