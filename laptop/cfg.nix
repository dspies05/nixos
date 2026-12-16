{ config, pkgs, ...}:

{
	# touchpad support
	services.libinput.enable = true;

  programs.gnupg.agent = {
    enable = true;
    pinentryPackage = pkgs.pinentry-curses;
  };

}
