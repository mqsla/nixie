let
  keys = import ./hosts/keys.nix;
  recipients = {
    icho = with keys.icho; [host yanville tvrz];
    pawass = with keys.pawass; [host yanville];
    fuchsia = with keys.fuchsia; [host yanville];
  };
in {
  # --- Icho ---
  "secrets/icho/mpc-bot-env.age".publicKeys = recipients.icho;
  "secrets/icho/caddy-cloudflare-env.age".publicKeys = recipients.icho;

  # --- Pawass ---
  "secrets/pawass/zipline.env.age".publicKeys = recipients.pawass;

  # --- Calagopus ---
  "secrets/fuchsia/calagopus/app-encryption-key.age".publicKeys = recipients.fuchsia;
  "secrets/fuchsia/calagopus/wings-token-id.age".publicKeys = recipients.fuchsia;
  "secrets/fuchsia/calagopus/wings-token.age".publicKeys = recipients.fuchsia;

  # --- RustDesk ---
  "secrets/fuchsia/rustdesk/id_ed25519.age".publicKeys = recipients.fuchsia;
}
