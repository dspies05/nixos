{ config, pkgs, ... }:

{

programs.xwayland = {
	enable = true;
};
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
	wl-clipboard
	grim
	# xdg-desktop-portal-hyprland
	];
}

