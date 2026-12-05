# Jarvis Browser 1.1

Maintenance release based on the stable 1.0 installer. This release adds no browser features. It tidies the assistant side panel, makes active downloads easier to notice, and fixes opening completed downloads from the top of the downloads list.

## Release 1.1

- **Side panel:** clearer spacing, steadier sizing and improved scrolling when the window is resized.
- **Tabs:** the new-tab button stays beside the last tab; tabs narrow as the strip fills, then scroll together with the plus button when there is no room left.
- **Download feedback:** visible progress animation also appears when the server has not yet reported a file size.
- **Completed downloads:** the newest item appears first; clicking its filename or **Open** opens the downloaded file. Errors from Windows are shown instead of being silently ignored.
- **Stability:** download paths are checked before opening, and stale or incomplete entries produce a clear message.

## Run

Run `JarvisBrowser-1.1.0-Setup.exe` and launch **Jarvis Browser** from Start. The installer bundles Electron and Chromium; Node.js is not needed on the target computer. Ollama remains an optional, separately installed local service for the assistant.

## Build from source

Requires Windows, Node.js and npm.

```powershell
npm install
npm run dist
```

The installer is written to `release/`. This project does not have a trusted code-signing certificate; Windows may still show a publisher or reputation warning for the installer.

## Project structure

- `src/main.cjs` — Electron main process, browser tabs, download handling and IPC.
- `src/preload.cjs` — limited renderer API exposed through `contextBridge`.
- `src/app.js`, `src/index.html`, `src/style.css` — browser chrome and assistant panel.
- `build/installer.nsh` — per-user browser registration and uninstaller cleanup.

## Source backup

The repository includes the buildable 1.1 project and the recovered 1.0 source files under `archive/1.0/`. A ready-to-save snapshot is available as [JarvisBrowser-1.1.0-source.zip](archives/JarvisBrowser-1.1.0-source.zip). It omits generated dependencies and caches; run `npm install` before building.
