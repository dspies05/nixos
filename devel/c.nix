{ config, pkgs, ...}:

{

	environment.systemPackages = with pkgs; [
		bison
		flex
		bear
	];
}
