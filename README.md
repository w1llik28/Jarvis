
# JARVIS

**JARVIS** is a browser-like application designed for understanding web pages, navigating sites, and automating browser tasks using models powered by **Ollama**. Instead of treating AI as a separate chat window detached from what you see on screen, JARVIS focuses on working directly with web content, page elements, and browser workflows.

---

## Important Notice: Ollama Is Not Included

> **Ollama is not bundled with, redistributed in, or included as part of JARVIS.**

Because I do not hold distribution or licensing rights to bundle **Ollama** with this project, you must obtain, install, and configure Ollama separately on your own computer. JARVIS acts as the client/interface that connects to an already installed and running Ollama instance—it does not ship with Ollama binaries or pre-downloaded models.

---

## How It Works (Architecture Overview)

1. **Browser & Web Layer:** Handles loading pages, inspecting page structure/content, and executing browser actions or workflows.
2. **Ollama Backend (External):** Runs independently on your machine (or a reachable host/cloud endpoint configured in Ollama) and executes the selected language or multimodal model.
3. **JARVIS Settings Integration:** Connects JARVIS to your Ollama server address and lets you choose which model to use for web tasks.

---

## Prerequisites & Setup

Before using AI features in JARVIS, complete the setup steps below in order.

### 1. Download and Install Ollama

1. Go to the official **Ollama** website and download the installer for your operating system.
2. Run the installer and finish the initial setup on your machine.
3. Verify that Ollama can start and run properly outside of JARVIS.

### 2. Download (Pull) a Model in Ollama

Ollama manages models locally (or through cloud-enabled models supported by your Ollama setup). Open a terminal or command prompt and pull a model that fits your hardware and workload:

```bash
# Example: lightweight local model for fast everyday responses and basic web tasks
ollama pull qwen3.5:4b
<img width="407" height="230" alt="Snímek obrazovky 2026-11-28 184213" src="https://github.com/user-attachments/assets/829ca5af-f473-4461-ae38-171d33c7e86c" />
