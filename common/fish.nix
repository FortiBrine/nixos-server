{
  programs.fish = {
    enable = true;
    useBabelfish = true;

    promptInit = ''
      fish_config prompt choose nim
    '';

    interactiveShellInit = ''
      set -g fish_color_autosuggestion brblack
    '';
  };
}
