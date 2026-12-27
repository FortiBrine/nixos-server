{
  programs.fish = {
    enable = true;
    useBabelfish = true;

    promptInit = ''
      source ${./fish_prompt.fish}
    '';

    interactiveShellInit = ''
      set -g fish_color_autosuggestion brblack
    '';
  };
}
