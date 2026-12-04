{ config, pkgs, ... }:


{

qt = {
	enable = true;
	platformTheme = "qt5ct";
	style = "breeze";
     };

environment.sessionVariables = {
	QT_QPA_PLATFORM = "wayland;xcb";
};

}
