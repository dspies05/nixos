{ config, pkgs, ... }:
{
	qt = {
		enable = true;
		platformTheme = "qt5ct";
		style = "breeze";
	};

	nixpkgs.config.allowUnfree = true;

	environment.systemPackages = with pkgs; [
		libreoffice-qt
		kdePackages.bluedevil
		kdePackages.dolphin
		pavucontrol
		librewolf
		mpv
		vscode
	];
	environment.sessionVariables = {
		QT_QPA_PLATFORM = "wayland;xcb";
	};
	
}
