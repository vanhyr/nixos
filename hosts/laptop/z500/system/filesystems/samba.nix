{
  #config,
  lib,
  pkgs,
  ...
}:
let
  shares = [
    "cipreses"
    "multimedia"
    "code"
    "devices"
    "personal"
    "private"
  ];
  sambaOptions = [
    "_netdev"
    "iocharset=utf8"
    "cifsacl"

    "noauto"
    "nofail"

    "soft"

    #"vers=3.1.1"

    "x-systemd.automount"
    "x-systemd.idle-timeout=60s"
    #"x-systemd.mount-timeout=5s"
    "x-systemd.mount-timeout=3s"
    "x-systemd.device-timeout=5s"

    #"credentials=${config.sops.secrets.samba-credentials.path}"
    "credentials=/home/vanhyr/.local/.samba/.valentin" # TODO -> change this (use sops)!

    "uid=1000"
    "gid=1000"

    #"file_mode=0660"
    #"dir_mode=0770"

    # no hang when nas is down, possible fix
    #"echo_interval=10s"

    # TODO -> take a look at this
    #"rsize=4194304" # Buffer optimizado de lectura secuencial (4MB)
    #"wsize=4194304" # Buffer optimizado de escritura secuencial (4MB)
    #"cache=strict" # Mantiene consistencia estricta en tiempo real si modificas ficheros concurrentemente
  ];
in
{
  environment.systemPackages = [
    pkgs.cifs-utils
  ];
  fileSystems = lib.listToAttrs (
    map (share: {
      name = "/data/samba/${share}";
      value = {
        device = "//192.168.18.51/${share}";
        fsType = "cifs";
        options = sambaOptions;
        noCheck = true;
      };
    }) shares
  );
}
