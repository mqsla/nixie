{
  pkgs,
  spicetify,
  ...
}: {
  programs.spicetify = {
    enable = true;

    enabledExtensions =
      (with spicetify.legacyPackages.${pkgs.stdenv.hostPlatform.system}.extensions; [
        trashbin
        adblock
        volumePercentage
        sidebarCustomizer
      ])
      ++ [
        {
          name = "oldLikeButton.js";
          src = pkgs.fetchFromGitHub {
            owner = "K4HVH";
            repo = "spicetify-old-like-button-revamped";
            rev = "main";
            hash = "sha256-hUn2emebXc9FdCWg3VhzijMbeymwS6aK6zh9rjKA0S4=";
          };
        }
      ];
  };
}
