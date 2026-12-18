{
  inputs,
  pkgs,
  ...
}: let
  tpl = file: output: extra:
    {
      input_path = "$XDG_CONFIG_HOME/noctalia/templates/${file}";
      output_path = output;
    }
    // extra;
in {
  imports = [
    inputs.noctalia.homeModules.default
  ];

  xdg.configFile."noctalia/templates".source =
    ./noctalia-templates;

  programs.mpv.enable = true;

  xdg.configFile."mpv/mpv.conf".text = ''
    include=~/.config/mpv/noctalia.conf
  '';

  xdg.configFile."noctalia/assets/nixos.svg".source =
    ../assets/nixos.svg;

  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    extraPackages = with pkgs; [
      gpu-screen-recorder
      slurp
    ];

    settings = {
      wallpaper = {
        directory = "$HOME/.local/share/wallpapers";
      };

      theme = {
        source = "wallpaper";

        templates = {
          enable_community_templates = true;

          community_ids = ["pywalfox" "discord"];

          user = {
            kitty =
              tpl "kitty.conf"
              "$XDG_CONFIG_HOME/kitty/noctalia.conf" {
                post_hook = "pkill -USR1 kitty";
              };

            nvim =
              tpl "nvim.lua"
              "$XDG_DATA_HOME/noctalia/nvim.lua" {
                post_hook = "pkill -USR1 -x nvim";
              };

            gtk3 =
              tpl "gtk3.css"
              "$XDG_CONFIG_HOME/gtk-3.0/noctalia.css" {};

            gtk4 =
              tpl "gtk4.css"
              "$XDG_CONFIG_HOME/gtk-4.0/noctalia.css" {};

            qt = tpl "qtct.conf" [
              "$XDG_CONFIG_HOME/qt5ct/colors/noctalia.conf"
              "$XDG_CONFIG_HOME/qt6ct/colors/noctalia.conf"
            ] {};

            kcolorscheme =
              tpl "kcolorscheme.colors"
              "$XDG_DATA_HOME/color-schemes/noctalia.colors" {
                post_action = "kde-color-scheme";
              };

            mpv =
              tpl "mpv.conf"
              "$XDG_CONFIG_HOME/mpv/noctalia.conf" {};

            stylus = tpl "stylus.css" "$XDG_CONFIG_HOME/noctalia/generated/stylus.css" {};
          };
        };
      };

      shell = {
        polkit_agent = true;
        panel = {
          transparency_mode = "glass";
          control_center_placement = "floating";
          control_center_position = "center";
        };

        animation = {
          enabled = true;
          speed = 1.0;
        };
      };

      bar.default = {
        position = "top";
        display_mode = "always_visible";
        floating = true;
        margin = 8;
        spacing = 6;
        outer_spacing = 4;
        thickness = 38;

        background_opacity = 0.0;
        compositor_blur = true;
        radius = 14;
        shadow = true;

        capsule = true;
        capsule_fill = "surface_container";
        capsule_opacity = 0.92;
        capsule_border = "outline_variant";
        capsule_border_width = 1.0;

        start = [
          "control-center"
          "launcher"
          "workspaces"
        ];

        center = [
          "clock"
        ];

        end = [
          "media"
          "tray"
          "notifications"
          "clipboard"
          "network"
          "bluetooth"
          "volume"
          "brightness"
          "battery"
        ];
      };

      plugins = {
        auto_update = "none";

        source = [
          {
            name = "official";
            kind = "path";
            location = "${inputs.noctalia-plugins}";
            enabled = true;
          }
        ];

        enabled = [
          "noctalia/lyrics"
          "noctalia/notes"
          "noctalia/timer"
          "noctalia/kaomoji"
          "noctalia/translator"
          "noctalia/screen_recorder"
        ];
      };
    };
  };
}
