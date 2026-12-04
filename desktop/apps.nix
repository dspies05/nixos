{ config, pkgs, ... }:
{
	qt = {
		enable = true;
		platformTheme = "qt5ct";
		style = "breeze";
	};

	environment.systemPackages = with pkgs; [
		libreoffice-qt
		kdePackages.bluedevil
		kdePackages.dolphin
		pavucontrol
	];
	environment.sessionVariables = {
		QT_QPA_PLATFORM = "wayland;xcb";
	};
	
}
