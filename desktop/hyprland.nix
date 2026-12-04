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
	foot
	brightnessctl
	pavucontrol
	kdePackages.bluedevil
	waybar
	mako
	kdePackages.dolphin
	wl-clipboard
	grim
	xdg-desktop-portal-hyprland
	];

}

