{
  config,
  extraNixPackages,
  pkgs,
  username,
  herdr,
  ...
}:

{
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = username;
  home.homeDirectory = "/Users/${username}";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05"; # Please read the comment before changing.

  # The home.packages option allows you to install Nix packages into your
  # environment.
  home.packages =
    (with pkgs; [
      cocoapods
      comma
      curl
      deno
      fzf
      gcc
      gh
      ghq
      git
      gitui
      lazygit
      go-task
      herdr.packages.${pkgs.stdenv.hostPlatform.system}.default
      (google-cloud-sdk.withExtraComponents [
        google-cloud-sdk.components.kubectl
        google-cloud-sdk.components.gke-gcloud-auth-plugin
      ])
      jq
      neovim
      nixfmt
      postgresql
      ripgrep
      sheldon
      sqlite
      tree
      zsh
    ])
    ++ extraNixPackages pkgs;

  home.file.".config/sheldon" = {
    source = ../../config/sheldon;
    recursive = true;
  };

  home.file.".zshrc" = {
    source = ../../config/zsh/.zshrc;
  };

  home.file.".zprofile" = {
    source = ../../config/zsh/.zprofile;
  };

  home.file.".config/nvim" = {
    source = ../../config/nvim;
    recursive = true;
  };

  # miseが config.toml に直接書き込むため、
  # Nixストアへの読み取り専用リンクではなく、リポジトリ内の実ファイルへの
  # 書き込み可能なシンボリックリンクにする。
  home.file.".config/mise/config.toml" = {
    source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/ghq/github.com/oyopen/dotfiles/config/mise/config.toml";
    force = true;
  };

  home.file.".config/gitui" = {
    source = ../../config/gitui;
    recursive = true;
  };

  home.file."Library/Application Support/lazygit/config.yml" = {
    source = ../../config/lazygit/config.yml;
  };

  home.file.".config/ghostty" = {
    source = ../../config/ghostty;
    recursive = true;
  };

  home.file.".config/kitty/kitty.conf" = {
    source = ../../config/kitty/kitty.conf;
  };

  home.file.".config/wezterm/wezterm.lua" = {
    source = ../../config/wezterm/wezterm.lua;
  };

  # Karabiner-Elements のGUIが直接 karabiner.json を書き換えるため、
  # Nixストアへの読み取り専用リンクではなく、リポジトリ内の実ファイルへの
  # 書き込み可能なシンボリックリンクにする。
  home.file.".config/karabiner/karabiner.json" = {
    source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/ghq/github.com/oyopen/dotfiles/config/karabiner/karabiner.json";
    force = true;
  };

  imports = [
    ./tmux.nix
  ];

  programs.starship.enable = true;

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
}
