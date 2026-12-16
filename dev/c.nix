{ config, pkgs, ...}:

{

	environment.systemPackages = with pkgs; [
		bison
		flex
		bear
		gcc
		gnumake
		pkg-config
		clang-tools
	];
}
