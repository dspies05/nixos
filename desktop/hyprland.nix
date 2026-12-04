{ config, pkgs, ... }:

{

programs.xwayland = {
	enable = true;
};
programs.hyprland = {
	enable = true;
	withUWSM = false;
};
programs.waybar = {
	enable = true;
	systemd.target = "graphical-session.target";
};

security.polkit.enable = true;

hardware.bluetooth.enable = true;

environment.systemPackages = with pkgs; [
	hyprshutdown
	hyprpaper
	hyprlauncher
	hyprpolkitagent
	hyprlock
	hyprcursor
	bibata-cursors
	brightnessctl
	waybar
	mako
	wl-clipboard
	grim
	xdg-desktop-portal-hyprland
	foot
	];

}

