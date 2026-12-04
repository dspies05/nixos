{ config, pkgs, ... }:

{

programs.fish.enable = true;
users.users.moby.shell = pkgs.fish;

environment.systemPackages = with pkgs; [
	foot
	tmux
	];

}
