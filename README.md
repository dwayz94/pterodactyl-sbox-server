# pterodactyl-sbox-server

Pterodactyl egg and install assets for hosting an `s&box` dedicated server.

It supports both common deployment modes:

- published package identifiers such as `facepunch.walker`
- uploaded local `.sbproj` projects such as `/mnt/server/game/downrp.sbproj`

## Files

- `egg-sbox-server.json`: importable Pterodactyl egg
- `install.sh`: SteamCMD-based installation script for app `1892930`

## Supported startup modes

### Published package

```text
GAME_TARGET=facepunch.walker
MAP_TARGET=garry.scenemap
SERVER_HOSTNAME=My s&box Server
```

### Local project file

Upload your project into the server files, for example:

```text
/mnt/server/game/downrp.sbproj
```

Then use:

```text
GAME_TARGET=/mnt/server/game/downrp.sbproj
MAP_TARGET=
SERVER_HOSTNAME=DownRP Dev
```

## Notes

- The egg installs or updates the `s&box` dedicated server with SteamCMD.
- Local `.sbproj` mode is useful when the game package is not public.
- The dedicated server binary is installed into `/mnt/server`.
