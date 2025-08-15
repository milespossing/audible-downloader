{
  description = "Dev shell for audible-cli";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    audible-cli-src = {
      url = "github:devvythelopper/audible-cli";
      flake = false;
    };
  };
  outputs =
    {
      self,
      nixpkgs,
      audible-cli-src,
    }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
      python = pkgs.python3;
      audible-cli = python.pkgs.buildPythonApplication {
        pname = "audible-cli";
        version = "git";

        src = audible-cli-src;

        propagatedBuildInputs = with python.pkgs; [
          requests
          click
          tqdm
          audible
          packaging
          aiofiles
          httpx
          pillow
          tabulate
          toml
          questionary
        ];
        format = "setuptools";

        doCheck = false;
      };
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        nativeBuildInputs = [
          audible-cli
          pkgs.ffmpeg
          python
        ];

        shellHook = ''
          export AUDIBLE_PLUGIN_DIR=$HOME/.audible/cmds
        '';
      };
    };
}
