{ config, pkgs, ... }:

{
  home.username = "anon";
  home.homeDirectory = "/home/anon";

  nixpkgs.config = {
    allowUnfree = true;
    allowUnfreePredicate = (_: true);
  };

  programs.home-manager.enable = true;

  # ---------- Packages ----------
  home.packages = with pkgs; [
    # Browsers
    brave
    ladybird

    # Communication
    kdePackages.konversation # irc
    telegram-desktop # telegram
    #ratspeak # reticulum client
    # nomadnet # reticulum client
    # gossip

    # Media / Creative
    obs-studio
    mpv
    lbry
    libreoffice
    gimp
    inkscape
    blender

    # Tools
    kdePackages.filelight
    # btop
    # jq
    # unzip
    # ripgrep
    # fd

    # Editors
    lapce
    helix
    zed-editor
    vscodium
  ];



  # ---------- Hyprland (idiomatic) ----------
#   wayland.windowManager.hyprland = {
#     enable = true;
#     package = null;
#     portalPackage = null;
#     systemd.enable = false;          # required with UWSM
#     configType = "hyprlang";
#
#     settings = {
#       "$mod" = "SUPER";
#       "$terminal" = "kitty";
#       "$menu" = "hyprlauncher";
#       "$fileManager" = "nautilus";
#
#       exec-once = [
#         # "dbus-update-activation-environment --systemd --all"
#         # "systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP"
#         # "sleep 1"
#         # "systemctl --user restart xdg-desktop-portal xdg-desktop-portal-hyprland xdg-desktop-portal-gtk || true"
#
#         "waybar"
#         "mako"
#         "hyprpaper"
#         "hypridle"
#         "wl-paste --type text --watch cliphist store"
#         "wl-paste --type image --watch cliphist store"
#         "nm-applet --indicator"
#         "blueman-applet"
#         "systemctl --user start hyprpolkitagent"
#       ];
#
#       general = {
#         gaps_in = 5;
#         gaps_out = 10;
#         border_size = 2;
#         "col.active_border" = "rgba(33ccffee) rgba(00ff99ee) 45deg";
#         "col.inactive_border" = "rgba(595959aa)";
#         layout = "dwindle";
#         resize_on_border = true;
#       };
#
#       decoration = {
#         rounding = 8;
#         blur = {
#           enabled = true;
#           size = 4;
#           passes = 2;
#         };
#         shadow = {
#           enabled = true;
#           range = 8;
#           render_power = 2;
#         };
#       };
#
#       animations = {
#         enabled = true;
#       };
#
#       input = {
#         kb_layout = "au";
#         follow_mouse = 1;
#         sensitivity = 0;
#         touchpad = {
#           natural_scroll = true;
#           disable_while_typing = true;
#         };
#       };
#
#       dwindle = {
#         pseudotile = true;
#         preserve_split = true;
#       };
#
#       # Keybinds
#       bind = [
#         # Core
#         "$mod, Return, exec, $terminal"
#         "$mod, Q, killactive,"
#         "$mod, M, exit,"
#         "$mod, E, exec, $fileManager"
#         "$mod, V, togglefloating,"
#         "$mod, R, exec, $menu"
#         "$mod, P, pseudo,"
#         "$mod, J, togglesplit,"
#         "$mod, F, fullscreen,"
#         "$mod, L, exec, hyprlock"
#
#         # Focus
#         "$mod, left, movefocus, l"
#         "$mod, right, movefocus, r"
#         "$mod, up, movefocus, u"
#         "$mod, down, movefocus, d"
#         "$mod, H, movefocus, l"
#         "$mod, L, movefocus, r"
#         "$mod, K, movefocus, u"
#         "$mod, J, movefocus, d"
#
#         # Workspaces
#         "$mod, 1, workspace, 1"
#         "$mod, 2, workspace, 2"
#         "$mod, 3, workspace, 3"
#         "$mod, 4, workspace, 4"
#         "$mod, 5, workspace, 5"
#         "$mod, 6, workspace, 6"
#         "$mod, 7, workspace, 7"
#         "$mod, 8, workspace, 8"
#         "$mod, 9, workspace, 9"
#         "$mod, 0, workspace, 10"
#
#         "$mod SHIFT, 1, movetoworkspace, 1"
#         "$mod SHIFT, 2, movetoworkspace, 2"
#         "$mod SHIFT, 3, movetoworkspace, 3"
#         "$mod SHIFT, 4, movetoworkspace, 4"
#         "$mod SHIFT, 5, movetoworkspace, 5"
#         "$mod SHIFT, 6, movetoworkspace, 6"
#         "$mod SHIFT, 7, movetoworkspace, 7"
#         "$mod SHIFT, 8, movetoworkspace, 8"
#         "$mod SHIFT, 9, movetoworkspace, 9"
#         "$mod SHIFT, 0, movetoworkspace, 10"
#
#         # Screenshots
#         ", Print, exec, grimblast copy area"
#         "$mod, Print, exec, grimblast copy output"
#         "$mod SHIFT, S, exec, grimblast copy area"
#
#         # Night light controls
#         "$mod, N, exec, hyprctl hyprsunset temperature 4000"   # Force night mode
#         "$mod SHIFT, N, exec, hyprctl hyprsunset identity"     # Back to normal
#
#         # Media / brightness
#         ", XF86AudioRaiseVolume, exec, wpctl set-volume -l 1.4 @DEFAULT_AUDIO_SINK@ 5%+"
#         ", XF86AudioLowerVolume, exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
#         ", XF86AudioMute, exec, wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
#         ", XF86MonBrightnessUp, exec, brightnessctl set +5%"
#         ", XF86MonBrightnessDown, exec, brightnessctl set 5%-"
#       ];
#
#       bindm = [
#         "$mod, mouse:272, movewindow"
#         "$mod, mouse:273, resizewindow"
#       ];
#     };
#   };


  # ---------- Polkit agent (proper way) ----------
  # systemd.user.services.hyprpolkitagent = {
  #   Unit = {
  #     Description = "Hyprland Polkit Authentication Agent";
  #     PartOf = [ "graphical-session.target" ];
  #     After = [ "graphical-session.target" ];
  #   };
  #   Service = {
  #     Type = "simple";
  #     ExecStart = "${pkgs.hyprpolkitagent}/libexec/hyprpolkitagent";
  #     Restart = "on-failure";
  #     RestartSec = 1;
  #     TimeoutStopSec = 10;
  #   };
  #   Install = {
  #     WantedBy = [ "graphical-session.target" ];
  #   };
  # };

  # ---------- Idle + Lock ----------
#   services.hypridle = {
#     enable = true;
#     settings = {
#       general = {
#         after_sleep_cmd = "hyprctl dispatch dpms on";
#         ignore_dbus_inhibit = false;
#         lock_cmd = "pidof hyprlock || hyprlock";
#       };
#       listener = [
#         {
#           timeout = 300;   # 5 min
#           on-timeout = "hyprlock";
#         }
#         {
#           timeout = 600;   # 10 min
#           on-timeout = "hyprctl dispatch dpms off";
#           on-resume = "hyprctl dispatch dpms on";
#         }
#       ];
#     };
#   };
#
#   programs.hyprlock = {
#     enable = true;
#     # You can customize later
#   };

  # ---------- Notifications ----------
#   services.mako = {
#     enable = true;
#     settings = {
#       default-timeout = 5000;
#       border-radius = 8;
#       background-color = "#1e1e2e";
#       text-color = "#cdd6f4";
#       border-color = "#89b4fa";
#     };
#   };
#
#   # ---------- Night Light (hyprsunset) ----------
#   services.hyprsunset = {
#     enable = true;
#     settings = {
#       max-gamma = 150;
#
#       profile = [
#         {
#           # Daytime – normal colours
#           time = "7:00";
#           identity = true;
#         }
#         {
#           # Evening – warmer
#           time = "19:30";
#           temperature = 4500;
#           gamma = 0.9;
#         }
#         {
#           # Late night – even warmer
#           time = "22:00";
#           temperature = 3800;
#           gamma = 0.85;
#         }
#       ];
#     };
#   };

  # ---------- Bar + Terminal ----------
  # programs.waybar.enable = true;
  # programs.kitty.enable = true;

  # ---------- Session variables ----------
  # home.sessionVariables = {
  #   NIXOS_OZONE_WL = "1";
  #   MOZ_ENABLE_WAYLAND = "1";
  #   XDG_CURRENT_DESKTOP = "Hyprland";
  #   XDG_SESSION_TYPE = "wayland";
  #   XDG_SESSION_DESKTOP = "Hyprland";
  #   EDITOR = "zeditor";
  #   TERMINAL = "kitty";
  # };

  home.stateVersion = "24.11";
}
