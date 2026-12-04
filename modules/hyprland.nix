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
	hyprlock
	brightnessctl
	pavucontrol
	waybar
	mako
	kdePackages.dolphin
	wl-clipboard
	grim
	# xdg-desktop-portal-hyprland
	];
}

