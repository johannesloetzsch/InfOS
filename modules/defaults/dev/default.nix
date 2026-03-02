{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    (python3.withPackages (python-pkgs: with python-pkgs; [
      ## LF5
      pip
      ipython
      turtle tkinter

      ## LF8
      requests
      fastapi
    ]))

    #spyder
    jetbrains.pycharm-oss
  ];
}
