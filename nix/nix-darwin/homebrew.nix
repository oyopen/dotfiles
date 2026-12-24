{
  extraHomebrewCasks,
  username,
  ...
}:
{
  nix-homebrew = {
    enable = true;
    user = username;
    enableRosetta = false;
    autoMigrate = true;
  };

  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "uninstall";
    };
    taps = [ "laishulu/homebrew" ];
    brews = [ "laishulu/homebrew/macism" ];
    casks = [
      "atok"
      "chatgpt"
      "claude"
      "datagrip"
      "thebrowsercompany-dia"
      "font-code-new-roman-nerd-font"
      "ghostty"
      "gitify"
      "karabiner-elements"
      "kitty"
      "meetingbar"
      "notion"
      "notion-calendar"
      "obs"
      "obsidian"
      "pgadmin4"
      "postman"
      "rancher"
      "raycast"
      "redis-insight"
      "slack"
      "slack-cli"
      "soundsource"
      "session-manager-plugin"
      "spotify"
      "tableplus"
      "typora"
      "visual-studio-code"
      "wezterm"
      "zed"
      "1password"
      "1password-cli"
    ]
    ++ extraHomebrewCasks;
  };
}
