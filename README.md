<br>
<img src="src_assets/common/assets/web/public/images/moonshine-mark.svg" width="72" height="72" alt="Moonshine Logo">

# Moonshine

Streaming host for Windows with an Xbox PC, Steam, and EA game library. Launch your games from a **Moonlight** client.

**Version 1.0.1 · Standalone ZIP for Windows 64-bit**

[Download ZIP](https://github.com/pilvince911/Moonshine/releases/download/v1.0.1/Moonshine-Windows-1.0.1.zip) · [Release Notes](https://github.com/pilvince911/Moonshine/releases/tag/v1.0.1) · [SHA-256 Checksum](https://github.com/pilvince911/Moonshine/releases/download/v1.0.1/Moonshine-Windows-1.0.1.sha256) · [GitHub Pages](https://pilvince911.github.io/Moonshine/)

## What's New in 1.0.1

- **Terminal-free startup.** The desktop shortcut and Windows sign-in startup now use the graphical launcher `Moonshine.exe`. The update automatically adopts recognized startup entries from version 1.0.
- **Simplified installation.** The window offers either installation or upgrade depending on the PC's current state. The legacy 0.9 service recovery option has been removed.
- **Daily management from the tray icon.** Library access, startup, shutdown, and maintenance remain available near the system clock.

## Before You Begin

The host PC must run a 64-bit version of Windows; real-world usage has been validated on Windows 11. You will need a Moonlight client, installed games, and the corresponding Xbox PC, Steam, or EA launchers. The Windows account used to play the games must be signed in. Moonshine detects recognized installations, not the full catalog of games available through a Game Pass subscription.

## Install on Windows

1. Extract the ZIP archive completely into a local folder.
2. Launch **Moonshine.exe** from your regular Windows account. Select **Install Moonshine** and accept the administrator confirmation.
3. Follow the installer window to prepare the signed drivers if prompted. Restart Windows if instructed.
4. Start Moonshine from the tray icon near the clock and open the library. Create your credentials and pair your Moonlight client.

The service and manager are installed in `Program Files\Moonshine`. The library belongs to the Windows account that uses the games. That account must be signed in to launch them. Games continue to use their installed launchers. The Moonshine application itself is unsigned, while the bundled drivers retain their original signatures.

[Full Windows Setup Guide](tools/moonshine-setup/LIRE-MOI.txt)

## Upgrade an Existing Installation

Finish any active stream and stop the Moonshine service. Close its window and exit the old tray icon if it is still displayed. Extract version 1.0.1 into a new folder, launch **Moonshine.exe**, and select **Upgrade Moonshine**. Your catalog, pairing information, and settings are preserved. The manager reuses existing working drivers.

## Using Moonshine

- **Library.** Scans recognized Xbox PC, Steam, and EA installations, reviews the planned changes, and synchronizes them. Recovery actions allow you to undo recent changes or remove managed entries. Previously configured games retain their identity.
- **Windows tray icon.** The graphical launcher starts the manager without a console window. The icon reappears when the selected account signs in. Its menu opens the library, starts or stops the service, and provides maintenance tools. Exiting the icon leaves the service in its current state.
- **Maintenance.** Repair from the installed package, private backup, diagnostics, and uninstall with archive preservation. Moonshine also appears under **Installed Apps**.
- **Connection.** The local interface is available at `https://localhost:48990/v2/library`. The Moonlight client connection port is **48989**. DLSS and Frame Generation settings are configured within each game.

## Troubleshooting

- **Tray icon missing:** Check under Windows' hidden icons arrow or launch **Moonshine** from the Start menu.
- **Game missing:** Verify that
