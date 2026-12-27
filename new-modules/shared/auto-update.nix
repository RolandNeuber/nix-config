{
  # See: https://wiki.nixos.org/wiki/Automatic_system_upgrades
  system.autoUpgrade = {
    enable = true;
    flake = "/path/to/flake";
    flags = [
      "--print-build-logs"
      "--commit-lock-file"  # If you want to automatically commit the updated flake.lock
    ];
    dates = "02:00";
    randomizedDelaySec = "45min";
  };
}