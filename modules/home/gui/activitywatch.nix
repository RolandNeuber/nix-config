{ config, lib, ... }:
{
  services.activitywatch = {
    enable = true;
    watchers = {
      aw-watcher-afk = {
        settings = {
          timeout = 300;
          poll_time = 2;
        };
      };

      aw-watcher-window = {
        settings = {
          poll_time = 1;
        };
      };
    };
  };
  systemd.user.targets.activitywatch = lib.mkIf (config.services.activitywatch.enable) {
    Unit.After = lib.mkForce ["graphical-session.target"];
    Install.WantedBy = lib.mkForce ["graphical-session.target"];
  };
}
