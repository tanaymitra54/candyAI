# Home-manager module for candyAI speech-to-text
#
# Provides a systemd user service for autostart.
# Usage: imports = [ candyai.homeManagerModules.default ];
#        services.candyai.enable = true;
{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.candyai;
in
{
  options.services.candyai = {
    enable = lib.mkEnableOption "candyAI speech-to-text user service";

    package = lib.mkOption {
      type = lib.types.package;
      defaultText = lib.literalExpression "candyai.packages.\${system}.candyai";
      description = "The candyAI package to use.";
    };
  };

  config = lib.mkIf cfg.enable {
    systemd.user.services.candyai = {
      Unit = {
        Description = "candyAI speech-to-text";
        After = [ "graphical-session.target" ];
        PartOf = [ "graphical-session.target" ];
      };
      Service = {
        ExecStart = "${cfg.package}/bin/candyai";
        Restart = "on-failure";
        RestartSec = 5;
      };
      Install.WantedBy = [ "graphical-session.target" ];
    };
  };
}
