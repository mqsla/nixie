{
  virtualisation.arion = {
    backend = "docker";

    projects.alpine.settings = {
      project.name = "alpine";
      enableDefaultNetwork = false;

      networks.app-network = {
        name = "app-network";
        external = true;
      };

      services = {
        web = {
          image.nixBuild = false;
          service = {
            image = "nginx:alpine";
            container_name = "website-nginx";
            ports = ["127.0.0.1:9099:80"];
            volumes = [
              "/opt/alpine/html:/usr/share/nginx/html"
              "/opt/alpine/nginx.conf:/etc/nginx/conf.d/default.conf:ro"
            ];
            networks = ["app-network"];
            depends_on = ["php"];
          };
        };

        php = {
          image.nixBuild = false;
          service = {
            container_name = "website-php";
            build = {
              context = "/opt/alpine";
              dockerfile = "Dockerfile.php";
            };
            volumes = [
              "/opt/alpine/html:/var/www/html"
              "/opt/alpine/php.ini:/usr/local/etc/php/conf.d/custom.ini:ro"
              "/opt/alpine/php-fpm-errors.conf:/usr/local/etc/php-fpm.d/zz-errors.conf:ro"
            ];
            networks = ["app-network"];
          };
        };
      };
    };
  };
}
