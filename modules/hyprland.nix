{ config, pkgs, ... }:

{

programs.hyprland = {
	enable = true;
};

environment.systemPackages = with pkgs; [
	hyprshutdown
	hyprpaper
	hyprlauncher
	hyprpolkitagent
	waybar
	mako
	# xdg-desktop-portal-hyprland
	];
}

