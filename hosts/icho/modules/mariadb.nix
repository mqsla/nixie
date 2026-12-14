{pkgs, ...}: {
  services.mysql = {
    enable = false;
    package = pkgs.mariadb;
    settings.mysqld = {
      bind-address = "127.0.0.1";
      port = 3306;
      skip-name-resolve = true;
    };
  };
}
