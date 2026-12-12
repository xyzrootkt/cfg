{...}:
# Showcase rice: fastfetch "box" fetch, cava visualizer and floating
# windows for both (rules + binds live in niri.nix:
# SUPER+C = cava, SUPER+SHIFT+F = fetch).
{
  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        type = "data";
        source = ''
             ⢀⣾⣧⠀⠀⠀⢠⣾⣆⠀⠀⠀
          ⠀⠀⠀⣼⣿⣿⣇⠀⠀⣾⣿⣿⡄⠀⠀
          ⠀⠀⢠⣿⣿⣿⣿⣤⣴⣿⣿⣿⡇⠀⠀
          ⠀⠀⢸⣿⡿⠛⠻⣿⣿⡿⡻⣿⡟⠀⠀
          ⠀⠀⢸⣿⣇⡄⢷⣿⣿⡸⠇⣸⣷⠀⠀
          ⠐⣒⣞⢿⣿⣿⣿⣿⣿⣿⣿⣿⠯⠭⣁
          ⠀⠐⠚⠉⠉⣿⣿⣿⣿⣿⠋⠉⠉⠒⠀
          ⠀⠀⠀⠀⣸⣿⣿⣿⣿⣿⡀⠀⠀⠀⠀
          ⠀⠀⠀⣰⣿⣿⣿⣿⣿⣿⡇⠀⠀⠀⠀
          ⠀⠀⢰⣿⣿⣿⣿⣿⣿⣿⣿⠀⠀⠀⠀
        '';
        padding = {
          top = 1;
          left = 1;
          right = 3;
        };
      };
      display = {
        separator = " ";
        color.keys = "white";
      };
      modules = [
        "break"
        {
          type = "title";
          format = "{user-name}";
          key = "{#33}user";
          outputColor = "37";
        }
        {
          type = "title";
          format = "{host-name}";
          key = "{#37}host";
          outputColor = "37";
        }
        {
          type = "os";
          format = "{pretty-name}";
          key = "{#32}os";
          outputColor = "37";
        }
        {
          type = "kernel";
          format = "{release}";
          key = "{#34}kernel";
          outputColor = "37";
        }
        {
          type = "uptime";
          key = "{#35}uptime";
          outputColor = "37";
        }
        {
          type = "memory";
          format = "{used} / {total}";
          key = "{#33}memory";
          outputColor = "37";
        }
        {
          type = "packages";
          format = "{all}";
          key = "{#36}pkgs";
          outputColor = "37";
        }
      ];
    };
  };

  programs.cava = {
    enable = true;
    settings = {
      general = {
        framerate = 60;
        bar_width = 3;
        bar_spacing = 1;
        sleep_timer = 3;
      };
      input.method = "pipewire";
      smoothing.noise_reduction = 70;
      color = {
        background = "default";
        gradient = 1;
        gradient_count = 4;
        gradient_color_1 = "'#94e2d5'";
        gradient_color_2 = "'#89dceb'";
        gradient_color_3 = "'#b4befe'";
        gradient_color_4 = "'#f5c2e7'";
      };
    };
  };
}
