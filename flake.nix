{
  description = "Caddy reverse proxy for my homelab";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let pkgs = import nixpkgs { inherit system; };
      in {
        packages.default = pkgs.stdenv.mkDerivation {
          pname = "proxy";
          version = "0.0.1";
          src = ./.;

          buildInputs = [ pkgs.caddy ];

          installPhase = ''
            mkdir -p $out/bin $out/data
            cp Caddyfile $out/data/Caddyfile
            cat > $out/bin/start-proxy <<EOF
            #!/bin/sh
            echo "Starting reverse proxy"
            CONFIG_PATH="\$(dirname "\$0")/../data/Caddyfile"
            exec ${pkgs.caddy}/bin/caddy run --config "\$CONFIG_PATH"
            EOF
            chmod +x $out/bin/start-proxy
          '';
        };

        devShells.default = pkgs.mkShell {
          packages = [ pkgs.caddy ];
          shellHook = ''
            echo "Caddy version: $(caddy --version)"
          '';
        };
      });
}
