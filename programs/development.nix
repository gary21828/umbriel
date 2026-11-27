{ pkgs, ... }:

{
  # Compilers and runtimes used for development.
  home.packages = with pkgs; [

    # Assembler
    nasm

    # Build dependencies
    binutils
    file
    gcc
    gdb
    gnumake
  ];
}
