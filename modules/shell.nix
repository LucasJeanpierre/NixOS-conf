{ pkgs, ... }: {

  environment.systemPackages = with pkgs; [
    bat
    eza
    htop
    screenfetch
    openssl
    pciutils
  ];

  services.resolved.enable = true;

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
  };

  programs.starship = {
    enable = true;
  };

  environment.shellAliases = {
    ls = "eza --icons --group-directories-first";
    ll = "eza -la --icons --group-directories-first";
    cat = "bat --style=auto --theme='Catppuccin Macchiato' --paging=never --plain";
    nix-switch = "sudo nixos-rebuild switch --flake ~/nixos-conf";
    nix-update = "nix flake update --flake ~/nixos-conf && nix-switch";
    nix-clean = "sudo nix-env --profile /nix/var/nix/profiles/system --delete-generations +3 && nix-collect-garbage -d";
  };

  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc.lib
  ];

  virtualisation.docker = {
    enable = true;
  };
}
