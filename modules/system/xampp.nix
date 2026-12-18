# XAMPP-like local web stack: Apache + PHP + MariaDB + phpMyAdmin.
# Off at boot; control it with `xampp start|stop|restart|status|logs`.
#   http://localhost          -> files in /srv/http
#   http://localhost/phpmyadmin  -> database UI (user: dev, password: dev)
{
  lib,
  pkgs,
  username,
  ...
}: let
  webRoot = "/srv/http";
  units = ["httpd.service" "mysql.service"];
  pmaTmp = "/var/cache/phpmyadmin";

  # Local-only cookie key (must be 32 bytes).
  pmaConfig = pkgs.writeText "config.inc.php" ''
    <?php
    $cfg['blowfish_secret'] = 'xampp-local-development-only-key';
    $cfg['TempDir'] = '${pmaTmp}';
    $i = 1;
    $cfg['Servers'][$i]['auth_type'] = 'cookie';
    $cfg['Servers'][$i]['host'] = 'localhost';
  '';

  # Not packaged in nixpkgs, so take the official release.
  phpmyadmin = pkgs.stdenvNoCC.mkDerivation rec {
    pname = "phpmyadmin";
    version = "5.2.3";
    src = pkgs.fetchurl {
      url = "https://files.phpmyadmin.net/phpMyAdmin/${version}/phpMyAdmin-${version}-all-languages.tar.xz";
      sha256 = "57881348297c4412f86c410547cf76b4d8a236574dd2c6b7d6a2beebe7fc44e3";
    };
    installPhase = ''
      mkdir -p $out
      cp -r . $out/
      cp ${pmaConfig} $out/config.inc.php
    '';
    dontFixup = true;
  };

  indexPage = pkgs.writeText "index.php" ''
    <h1>It works!</h1>
    <p><a href="/phpmyadmin">phpMyAdmin</a></p>
    <?php phpinfo(); ?>
  '';

  # Runs only when MariaDB initialises an empty data directory.
  # A password account is needed because Apache can't use your socket login.
  devUser = pkgs.writeText "xampp-dev-user.sql" ''
    CREATE USER IF NOT EXISTS 'dev'@'localhost' IDENTIFIED BY 'dev';
    GRANT ALL PRIVILEGES ON *.* TO 'dev'@'localhost' WITH GRANT OPTION;
  '';

  xampp = pkgs.writeShellScriptBin "xampp" ''
    case "$1" in
      start) systemctl start xampp.target ;;
      stop) systemctl stop xampp.target ;;
      restart) systemctl restart ${toString units} ;;
      status) systemctl status --no-pager ${toString units} ;;
      logs) journalctl -f -u httpd -u mysql ;;
      *) echo "usage: xampp start|stop|restart|status|logs" >&2; exit 1 ;;
    esac
  '';
in {
  services.httpd = {
    enable = true;
    adminAddr = "webmaster@localhost";
    enablePHP = true;
    extraModules = ["rewrite"];
    phpOptions = {
      display_errors = "On";
      error_reporting = "E_ALL";
      upload_max_filesize = "128M";
      post_max_size = "128M";
    };

    virtualHosts.localhost = {
      # Loopback only: the firewall has port 80 open (services.nix).
      listen = [
        {
          ip = "127.0.0.1";
          port = 80;
        }
      ];
      documentRoot = webRoot;
      extraConfig = ''
        <Directory "${webRoot}">
          Options Indexes FollowSymLinks
          AllowOverride All
          Require all granted
          DirectoryIndex index.php index.html
        </Directory>

        Alias /phpmyadmin ${phpmyadmin}
        <Directory "${phpmyadmin}">
          DirectoryIndex index.php
          Require all granted
        </Directory>
      '';
    };
  };

  services.mysql = {
    enable = true;
    package = pkgs.mariadb;
    settings.mysqld.bind-address = "127.0.0.1";
    initialScript = devUser;
    # `mariadb` as your own user, no password.
    ensureUsers = [
      {
        name = username;
        ensurePermissions."*.*" = "ALL PRIVILEGES";
      }
    ];
  };

  # Start on demand instead of at boot.
  systemd.targets.xampp = {
    description = "Local web development stack";
    wants = units;
  };
  systemd.services.httpd = {
    wantedBy = lib.mkForce [];
    partOf = ["xampp.target"];
  };
  systemd.services.mysql = {
    wantedBy = lib.mkForce [];
    partOf = ["xampp.target"];
  };

  # Web root owned by you; Apache only needs to read it.
  systemd.tmpfiles.rules = [
    "d ${webRoot} 0755 ${username} users -"
    "d ${pmaTmp} 0700 wwwrun wwwrun -"
    "C ${webRoot}/index.php 0644 ${username} users - ${indexPage}"
  ];

  environment.systemPackages = [xampp];
}
