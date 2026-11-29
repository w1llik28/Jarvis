![Ollama](https://img.shields.io/badge/AI%20Backend-Ollama-0078D4?style=flat-square)
![Tested Model](https://img.shields.io/badge/Tested%20Model-qwen3.5%3A4b-333333?style=flat-square)
![Platform](https://img.shields.io/badge/Platform-Windows%20(PowerShell)-0078D4?style=flat-square)

# Local AI Setup Guide (Ollama)

**Jarvis** uses **Ollama** to run local language models directly on your computer without relying on external cloud APIs. Follow the steps below to install Ollama on Windows, download a model, and connect it to the browser.

> **Note on Model Selection:**
> Development and testing were primarily conducted using **`qwen3.5:4b`**, which offers a solid balance between response speed and reasoning on standard hardware. You may try other models or parameter sizes depending on your system specifications—the activation process inside Jarvis remains identical regardless of which model you select.

---

## 1. Install Ollama via PowerShell

1. Open **PowerShell** from the Start menu.
2. Run the official installation script:
   ```powershell
   irm [https://ollama.com/install.ps1](https://ollama.com/install.ps1) | iex
