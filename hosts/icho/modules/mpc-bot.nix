{config, ...}: {
  age.secrets.mpc-bot-env = {
    file = ../../../secrets/icho/mpc-bot-env.age;
    owner = "root";
    group = "root";
    mode = "0400";
  };

  services.mpc-bot = {
    enable = true;
    environmentFile = config.age.secrets.mpc-bot-env.path;
  };
}
