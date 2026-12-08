{ pkgs, ... }: {
  home.packages = with pkgs; [
    slack
    spotify
    telegram-desktop

    # https://github.com/NixOS/nixpkgs/pull/596428
    nixpkgs-master.discord-canary
  ];

  xdg.mimeApps.defaultApplications = {
    "x-scheme-handler/tg" = "org.telegram.desktop.desktop";
  };
}
