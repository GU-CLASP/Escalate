{
  sources ? import ./npins,
  system ? builtins.currentSystem,
  pkgs ?
    import sources.nixpkgs {
      inherit system;
      config = {};
      overlays = [];
    },
}: rec {
  package = pkgs.hello;
  R-with-my-packages = pkgs.rWrapper.override {
    packages = with pkgs.rPackages; [ggplot2 dplyr tidyr remotes rater];
  };
  shell = pkgs.mkShellNoCC {
    inputsFrom = [package];
    packages = with pkgs; [
      npins
      R-with-my-packages
    ];
  };
}
