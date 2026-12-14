{
  programs.helium-browser = {
    enable = true;
    setAsDefaultBrowser = false;
    enablePrivateDesktopEntry = true;
    crashReporting = "disabled";

    extensions = [
      {id = "cjpalhdlnbpafiamejdnhcphjbkeiagm";} # uBlock Origin
      {id = "ldpochfccmkkmhdbclfhpagapcfdljkj";} # Decentraleyes
      {id = "pkehgijcmpdhfbdbbnkijodmdjhbjlgp";} # Privacy Badger
    ];

    commandLineArgs = [
      "--enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer"
      "--no-default-browser-check"
      "--no-first-run"
    ];

    profiles.default = {
      appearance = {
        layout = "vertical";
        centeredLocationBar = true;
        minimalLocationBar = false;
        roundedFrame = true;
      };
      toolbar = {
        showAvatarButton = false;
        showMediaButton = false;
      };
      behavior = {
        newTabNextToActive = true;
        mruTabCycling = true;
      };
      privacy = {
        noise = true;
        globalPrivacyControl = true;
      };
      services = {
        enable = false;
        extensionProxy = false;
        browserUpdates = false;
        ublockAssets = false;
      };
      settings = {
        browser = {
          has_seen_welcome_page = true;
          show_welcome_page = false;
          first_run_tabs = [];
        };
        download.prompt_for_download = true;
        profile = {
          password_manager_enabled = false;
          default_content_setting_values.geolocation = 2;
        };
        autofill = {
          profile_enabled = false;
          credit_card_enabled = false;
        };
        credentials_enable_service = false;
        credentials_enable_autosignin = false;
        helium = {
          services.user_consented = true;
          completed_onboarding = true;
        };
        default_search_provider_data = {
          template_url_data = {
            keyword = "duckduckgo.com";
            short_name = "DuckDuckGo";
            suggestions_url = "https://duckduckgo.com/ac/?q={searchTerms}&type=list";
            url = "https://duckduckgo.com/?q={searchTerms}";
          };
          mirrored_template_url_data = {
            alternate_urls = [];
            context_menu_access_allowed = false;
            enabled = true;
            keyword = "duckduckgo.com";
            short_name = "DuckDuckGo";
            suggestions_url = "https://duckduckgo.com/ac/?q={searchTerms}&type=list";
            url = "https://duckduckgo.com/?q={searchTerms}";
          };
        };
      };
    };
  };
}
