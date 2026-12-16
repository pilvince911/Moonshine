# Moonshine

![Moonshine: your PC games, from the couch. A Windows PC streams to a Moonlight client.](docs/moonshine/readme/hero.svg)

Stream the games installed on your Windows PC to a TV, handheld, or another device running **Moonlight**. Moonshine finds supported **Xbox PC, Steam, and EA app** installations and lets you review what gets added to your streaming library.

**[Download Moonshine 1.0.3 for Windows x64 (ZIP)](https://github.com/pilvince911/Moonshine/releases/download/v1.0.3/Moonshine-Windows-1.0.3.zip)** · [Release notes](https://github.com/pilvince911/Moonshine/releases/tag/v1.0.3) · [SHA-256 checksum](https://github.com/pilvince911/Moonshine/releases/download/v1.0.3/Moonshine-Windows-1.0.3.sha256)

## From your PC to your screen

![Three steps: keep your games on your Windows PC, sync your Moonshine library, then pair a Moonlight client and play.](docs/moonshine/readme/workflow.svg)

1. **Install on the PC.** Extract the ZIP completely, run **Moonshine.exe** from your usual Windows account, and choose **Install Moonshine**. Accept the administrator prompt and follow the driver prompts if shown.
2. **Build your library.** Open the library from the tray icon by the clock. Set up your credentials, then review and sync the games you want to see in Moonlight.
3. **Pair and play.** Pair a Moonlight client with your host and pick a game. Windows and your game launchers stay on the host PC.

You need a **64-bit Windows host** (tested on Windows 11), a **Moonlight client**, and installed games in the supported launchers. Keep the Windows account that plays the games signed in. Game Pass titles appear only if they are installed and recognized; Moonshine does not import the entire subscription catalog.

[Full Windows setup guide](tools/moonshine-setup/LIRE-MOI.txt) · [Project website](https://pilvince911.github.io/Moonshine/)

## What's new in 1.0.3

- **Analyze** and **Sync** now use the installed service’s configured local HTTPS port, while isolated previews keep their own port.
- The [Windows release checks](https://github.com/pilvince911/Moonshine/actions/runs/49909249226) cover the standard and custom ports and an in-place service upgrade.

## Previously in 1.0.2

- The **Open Library** and **Open Web Interface** shortcuts now follow the host's configured port.
- Fresh installs use **47989** for Moonlight and **47990** for the web interface. Upgrades keep existing ports, settings, the library, and pairings.
- The Windows manager and web interface now use the **Moonshine** name.

## Upgrading

Finish any active stream, stop the Moonshine service, and exit the old tray icon. Extract the new ZIP into a separate folder, run **Moonshine.exe**, and choose **Upgrade Moonshine**. The manager reuses working drivers.

The service and manager install to `Program Files\Moonshine`. The Moonshine application is unsigned; its bundled drivers retain their original signatures. Use the GitHub release and the linked checksum to verify the download.

## Day-to-day use

- **Tray icon:** Open the library, start or stop the service, and access maintenance tools. Exiting the icon does not stop the service.
- **Library:** Review changes before applying them. Undo recent changes or remove managed entries without rebuilding your library from scratch.
- **Maintenance:** Repair, make a private backup, run diagnostics, or uninstall with archive preservation.

For a fresh install, the local library is at `https://localhost:47990/v2/library` on the host. If you use custom ports, open it from the tray icon. DLSS and Frame Generation are configured in each game.

## Troubleshooting

- **Tray icon missing?** Check Windows' hidden icons or launch **Moonshine** from Start.
- **Game missing?** Check that it's installed in a supported launcher and that the account you use to play is signed in, then rescan.

## License and credits

Moonshine builds on VibeShine and Sunshine. See the [GPL-3.0 license](LICENSE) and [third-party notices](NOTICE).
