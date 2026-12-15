{ config, pkgs, ... }:

{

fonts.packages = with pkgs; [
	font-awesome
	nerd-fonts.jetbrains-mono
];

programs.xwayland = {
	enable = true;
};
programs.hyprland = {
	enable = true;
	withUWSM = false;
};

services.power-profiles-daemon.enable = true;

security.polkit.enable = true;

hardware.bluetooth.enable = true;

environment.systemPackages = with pkgs; [
	hyprshutdown
	hyprpaper
	hyprlauncher
	hyprpolkitagent
	hyprlock
	hypridle
	hyprcursor
	hyprsunset
	bibata-cursors
	brightnessctl
	playerctl
	waybar
	mako
	wl-clipboard
	grim
	xdg-desktop-portal-hyprland
	foot
	];

}

