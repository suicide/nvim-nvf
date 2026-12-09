{
  lib,
  pkgs,
  config,
  options,
  ...
}: let
  cfg = config.__cfg.undo;
in {
  options = {
    __cfg.undo = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = "Persist undo history across Neovim restarts";
      };

      directory = lib.mkOption {
        type = lib.types.str;
        default = ".vim/undodir";
        description = "Home-relative undo directory, used when enable is true";
        apply = value:
          if
            !lib.hasPrefix "/" value
            && value != ""
            && !(builtins.elem ".." (lib.splitString "/" value))
          then value
          else throw "nvim-nvf: __cfg.undo.directory must be a relative path inside the home directory, got '${value}'";
      };
    };
  };

  config = {
    vim = {
      undoFile = lib.mkIf cfg.enable {
        enable = true;
        path = lib.generators.mkLuaInline "os.getenv('HOME') .. ${lib.generators.toLua {} ("/" + cfg.directory)}";
      };

      utility.undotree = {
        enable = true;
      };

      lazy.plugins = {
        undotree = {
          # load on keymap
          keys = [
            {
              mode = "n";
              key = "<leader>u";
              action = "<cmd>UndotreeToggle<cr>";
              desc = "Toggle Undotree";
            }
          ];
        };
      };
    };
  };
}
