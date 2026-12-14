{
  config,
  pkgs,
  lib,
  ...
}:

let
  MonitorLayout = pkgs.writeShellScript "monitor-layout" ''
    #!/bin/sh

    # ${pkgs.xrandr}/bin/xrandr --output HDMI-2 --auto --left-of eDP-1
    # ${pkgs.xrandr}/bin/xrandr --output DP-1 --auto --left-of HDMI-2
    ${pkgs.xrandr}/bin/xrandr --output HDMI-2 --auto --left-of eDP-1
    ${pkgs.xrandr}/bin/xrandr --output DP-1 --auto --left-of HDMI-2
  '';
in
{

  services.displayManager.sddm.setupScript = "${MonitorLayout}";

  services.acpid = {
    enable = true;
    lidEventCommands = ''
        export DISPLAY=:0
        export PATH=$PATH:/run/current-system/sw/bin
        export XAUTHORITY=/var/run/sddm/$(ls /var/run/sddm/ | head -n1)
        echo "xauthority: $XAUTHORITY"

        LID_STATE=$(cat /proc/acpi/button/lid/LID/state | awk '{print $2}')
        EXTERNAL_MONITOR=$(xrandr | grep " connected" | grep -v "eDP" | awk '{print $1}')

        if [ "$LID_STATE" = "closed" ] && [ -n "$EXTERNAL_MONITOR" ]; then
          xrandr --output eDP-1 --off --output $EXTERNAL_MONITOR --auto
        elsenix-shell -p libsigcxx_3_0
          xrandr --output eDP-1 --auto 
          ${MonitorLayout}
          i3-msg reload
        fi
    '';
  };
}
