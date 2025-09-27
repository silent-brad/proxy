# A Brutally Simple Caddy Nix Domain Server to Host my Website (and It's Various Subdomains)

Just run `nix build` and `sudo ./result/bin/start-proxy`

Run `./stop` to stop the server.

Add this to your Homelab's Nix config (`/etc/nixos/configuration.nix`):
```nix
systemd.user.services.proxy = {
  description = "Caddy Nix Domain Server";
  serviceConfig.PassEnvironment = "DISPLAY";
  script = ''
    cd /home/proxy # Or wherever you cloned this repo
    nix build
    ./result/bin/start-proxy # Must have root access to run this
    echo "Proxy server started"
  '';
};
```
