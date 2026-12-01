{ pkgs, ... }:
{
  home.packages = with pkgs; [
    prismlauncher
    olympus
    lutris
    wine
    winetricks
    protonup-qt
    (retroarch.withCores (
      cores: with cores; [
        mgba
        pcsx2
        citra
      ]
    ))
  ];
}
