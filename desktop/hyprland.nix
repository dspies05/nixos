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

environment.systemPackages = with pkgs; [
	hyprshutdown
	hyprpaper
	hyprlauncher
	hyprpolkitagent
	hyprlock
	hyprcursor
	brightnessctl
	pavucontrol
	waybar
	mako
	kdePackages.dolphin
	wl-clipboard
	grim
	xdg-desktop-portal-hyprland
	];

}

