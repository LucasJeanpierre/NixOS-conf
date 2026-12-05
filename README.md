
# NixOS-conf
NixOS configuration

## Install
```Shell
git clone https://github.com/LucasJeanpierre/NixOS-conf.git ~/nixos-conf && cd ~/nixos-conf
nixos-generate-config --show-hardware-config > hosts/<name>/hardware-configuration.nix
git add hosts/<name>
sudo nixos-rebuild switch --flake .#<name>
```

## Rebuild
```Shell
nix-switch
```
## Update
```Shell
nix-update
```

## Result
<img width="1920" height="1200" alt="screen_example" src="https://github.com/user-attachments/assets/56a9fac7-63c9-4900-a81e-62dcda34f22f" />
