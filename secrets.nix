let
  keys = import ./hosts/keys.nix;
  recipients = {
    icho = with keys.icho; [host yanville tvrz];
    pawass = with keys.pawass; [host yanville];
  };
in {
  # --- Icho ---
  "secrets/icho/mpc-bot-env.age".publicKeys = recipients.icho;
  "secrets/icho/caddy-cloudflare-env.age".publicKeys = recipients.icho;

  # --- Pawass ---
  "secrets/pawass/zipline.env.age".publicKeys = recipients.pawass;

}
