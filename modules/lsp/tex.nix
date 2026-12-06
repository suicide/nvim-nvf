{
  lib,
  pkgs,
  config,
  options,
  ...
}: {

  config = {
    vim = {
      languages.tex = {
        enable = true;
        format.enable = true; # use conform (tex-fmt)
      };
    };
  };
}
