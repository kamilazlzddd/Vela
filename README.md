# Vela
<img width="1768" height="440" alt="image" src="https://github.com/user-attachments/assets/9a191775-2536-4baf-9cfe-0edd0f6a9dbe" />


Windows 10 və 11 üçün Apple macOS üslubunda minimalist, futuristik səs və ekran AI agenti.

## Əsas imkanlar
- **Çoxdilli canlı mikrofon:** Azərbaycan (`az`), Türk (`tr`) və İngilis (`en`) dillərini başa düşür (Push-to-talk `Ctrl+Space` və ya Always-on VAD).
- **~1 ms ani əmrlər:** `"aşağı sürüşdür"`, `"yuxarı"`, `"növbəti vərəq"`, `"kliklə"`, `"aç notepad"`, `"ekranı dayandır"`, `"dayan"` və s.
- **İstənilən model və ya öz serverin:** OpenRouter, OpenAI, Gemini, Anthropic, lokal Ollama/LM Studio, Demo (offline) və ya `localhost` / ev serveri / internet üzərindən öz Vela serverin.
- **3 icazə rejimi:** `Private / Review` (hər kritik addımda icazə), `Auto / Normal` (riskli işlərdə icazə), `Turbo` (təsdiqsiz maksimum sürət).
- **3 icra rejimi:** `Dry-run`, `Background`, `Drive`.
- **Təhlükəsizlik:** `Esc × 2` hər şeyi dərhal dayandırır, ekran paylaşımı tək kliklə dayandırıla bilər, API açarları Windows DPAPI ilə şifrələnir.

## İşə salma

```powershell
# Desktop tətbiqi
python -m vela
# və ya sadəcə Vela.bat faylını açın

# Öz serverini işə salmaq (ev / LAN / VPS)
$env:VELA_SERVER_TOKEN = "gizli-token"
python -m vela --server --host 0.0.0.0 --port 8765

# Windows .exe build etmək
.\build_exe.ps1
```
# Vela

**Vela** is described by this repository as a minimalist, macOS-inspired voice-and-screen AI desktop agent for Windows 10 and Windows 11. It is intended to let a user control and interact with their computer through spoken or typed instructions, using a configurable AI model and a local execution layer.

> **Repository snapshot note (31 December 2026):** This README is based on the files present in the supplied `Vela-main.zip`. That archive contains the packaged `Vela.exe`, documentation, build scripts, and configuration examples, but it does **not** contain the application source directories referenced by those scripts (`VelaHUD/` and `engine_src/`), nor the Python package referenced by the setup instructions (`src/vela` or `src/freefall`). Consequently, the product description below distinguishes features stated by the existing project documentation from implementation details that could not be verified from this archive. See [Repository completeness](#repository-completeness-and-known-gaps).

## Product overview

Vela's stated goal is to provide a voice-and-screen assistant that can understand natural-language requests and operate desktop applications. The project documentation lists three main capabilities:

- Multilingual live microphone input for Azerbaijani (`az`), Turkish (`tr`), and English (`en`).
- Fast local command handling for common desktop actions.
- Model/provider flexibility, including hosted AI providers and local model servers.

The intended interface is described as minimalist and inspired by macOS while targeting Windows 10/11.

## Declared features

The following capabilities are listed in the repository's original README. The source code needed to independently verify their implementation is not included in the supplied archive.

### Voice and language

- Azerbaijani, Turkish, and English voice input.
- Push-to-talk, documented with the `Ctrl+Space` shortcut.
- An always-listening voice activity detection (VAD) mode.

### Local command grammar

The original documentation describes approximately 1 ms handling for supported direct commands. Examples include:

- Scroll up and down.
- Move to the next page.
- Click.
- Open Notepad.
- Pause screen sharing.
- Stop the current operation.

The stated design is to handle recognized, supported commands locally rather than sending every request to an AI model. The performance claim should be treated as a project-documented claim, not as a benchmark independently reproduced from this source snapshot.

### AI model and server options

The original README names these provider choices:

- OpenRouter
- OpenAI
- Google Gemini
- Anthropic
- Local Ollama
- Local LM Studio
- Offline demo mode
- A custom Vela server reachable through localhost, a home network, or the internet

The exact provider adapters, supported model identifiers, authentication flow, and network protocol cannot be confirmed from the supplied archive because the relevant source code is absent.

### Permission and execution modes

The original README lists three permission profiles:

| Profile | Documented behavior |
|---|---|
| `Private / Review` | Requests permission at each critical step. |
| `Auto / Normal` | Requests permission for risky operations. |
| `Turbo` | Runs at maximum speed without confirmation, as described by the project. |

It also lists three execution modes:

| Mode | Meaning in the original documentation |
|---|---|
| `Dry-run` | Intended for previewing or simulating actions. |
| `Background` | Intended to run without foreground interaction. |
| `Drive` | Intended for direct computer control. |

The precise behavior and safeguards of each mode require source-code verification.

### Safety controls

The project README documents the following safety-related features:

- Pressing `Esc` twice is intended to stop activity immediately.
- Screen sharing can be stopped with one click.
- API keys are described as being encrypted locally with Windows Data Protection API (DPAPI).

These are documented product claims. The archive does not include the implementation needed to audit their coverage, failure handling, or security guarantees. Do not assume that every application field, browser extension, remote session, or custom control is protected without testing the actual implementation.

## Repository contents

The supplied archive contains the following top-level files and assets:

| Path | Purpose indicated by its contents |
|---|---|
| `README.md` | Project overview and basic launch instructions. |
| `Vela.exe` | Packaged Windows executable included in the archive. |
| `Vela.pdb` | Program database/debug-symbol file associated with a Windows build. |
| `Vela.bat` | Windows launcher batch file. |
| `StartFreefallBrain.bat` | Batch file intended to start a Python `freefall` server from `engine_src`. |
| `build_exe.ps1` | PowerShell script intended to publish `VelaHUD` as a self-contained Windows x64 executable. |
| `pyproject.toml` | Python packaging metadata. Notably, it currently identifies the Python distribution as `freefall`, version `0.3.1`. |
| `requirements.txt` | Additional Python dependency list. |
| `.env.example` | Example environment-variable names for model/provider configuration. |
| `Makefile` | Build, test, and development targets associated with the Python/Rust/Swift Freefall codebase. |
| `CONTRIBUTING.md` | Contribution instructions. |
| `SECURITY.md` | Security policy and security-related documentation. |
| `THIRD_PARTY_NOTICES.md` | Third-party and architectural notices. |
| `LICENSE` | MIT license. |
| `BENCHMARKS.md` | Benchmark documentation from the included Freefall documentation set. |
| `SPONSORS.md` | Sponsor information. |
| `SHA256SUMS.txt` | SHA-256 checksum manifest. |
| `Screenshot *.png`, `agent-live.png`, `assets/agent-live.png` | Image assets included in the archive. |

## Launching the packaged Windows application

The archive includes `Vela.exe`. If it is a trusted build obtained from the project's official repository, it can be launched directly on a compatible Windows system.

The included `Vela.bat` contains:

```bat
@echo off
title Vela
start "" "%~dp0dist\Vela.exe"
```

**Important:** This launcher expects the executable at `dist\Vela.exe`, while the supplied archive places `Vela.exe` in the repository root. As packaged in this archive, the batch file and executable paths do not match. Launch the root `Vela.exe` directly, or correct the packaging/layout so the executable is placed in `dist\`.

## Building from source

The included `build_exe.ps1` describes a .NET publish operation:

```powershell
dotnet publish "VelaHUD\VelaHUD.csproj" `
  -c Release `
  -r win-x64 `
  --self-contained true `
  -p:PublishSingleFile=true `
  -p:IncludeNativeLibrariesForSelfExtract=true `
  -o "dist" `
  --nologo
```

The script is intended to:

1. Build the `VelaHUD` project in Release configuration.
2. Target `win-x64`.
3. Include the .NET runtime in the published output.
4. Publish a single-file executable.
5. Write `dist\SHA256SUMS.txt` with the SHA-256 hash and report the executable size.

However, `VelaHUD/VelaHUD.csproj` is not present in the supplied ZIP. Therefore, this build cannot be completed from the archive as provided.

## Python engine and environment configuration

The archive contains a `.env.example` with these provider-related variable names:

```dotenv
OPENAI_API_KEY=
ANTHROPIC_API_KEY=
GEMINI_API_KEY=
OPENROUTER_API_KEY=
DEEPSEEK_API_KEY=
AI_GATEWAY_API_KEY=
OPENAI_COMPATIBLE_API_KEY=
TYPESAFE_API_KEY=
```

It also contains optional Freefall pointer-lane variables and example configuration overrides:

```dotenv
# FREEFALL_POINTER=dexter
# FREEFALL_DEXTER_URL=ws://127.0.0.1:8770/ws
# FREEFALL_DEXTER_KEY=

# FREEFALL_PROVIDER=openrouter:anthropic/claude-haiku-5.5
# FREEFALL_DECIDER=openai:gpt-6-luna
# FREEFALL_MAX_TURNS=6
# FREEFALL_OLLAMA_BASE_URL=http://localhost:11434/v1
```

These names originate from the included Freefall configuration example. Their relationship to the Vela Windows application is not established by the supplied source files. Do not assume every variable is read by Vela.

The `StartFreefallBrain.bat` script expects this layout:

```text
engine_src/
└── src/
    └── freefall/
```

It then runs:

```bat
python -m freefall serve --host 127.0.0.1 --port 8765
```

The `engine_src` directory is absent from the archive, so this script cannot start the engine from the supplied files alone.

## Technology and build information

The available files indicate more than one technology layer:

| Area | Evidence in the archive | Confidence |
|---|---|---|
| Windows desktop executable | `Vela.exe`, `Vela.pdb` | Confirmed files; internal implementation not inspectable. |
| Windows UI build | `VelaHUD/VelaHUD.csproj` referenced by `build_exe.ps1` | Intended .NET project; project source is missing. |
| Python engine | `pyproject.toml`, `requirements.txt`, `StartFreefallBrain.bat` | Python packaging and engine are referenced; engine source is missing. |
| Python dependencies | `pyproject.toml` and `requirements.txt` | Confirmed dependency declarations. |
| Local Windows secret protection | DPAPI claim in `THIRD_PARTY_NOTICES.md` and original README | Documented claim; implementation is not included. |
| Server transport | Port `8765` in `StartFreefallBrain.bat` | Confirmed launch-script setting; protocol implementation is missing. |

The Python metadata declares Python `>=3.11`, a distribution named `freefall`, and an entry point named `freefall`. The project metadata is not sufficient to establish that the Vela desktop application itself is implemented in Python.

## Security and privacy notes

The Vela README and included notices state that API keys are encrypted locally with Windows DPAPI and are not logged. Treat this as a documented claim until the corresponding source is available for review.

Before using any screen-and-input agent:

- Understand which screen content is transmitted and to which model or server.
- Do not enter passwords, payment details, recovery codes, or other secrets into agent prompts.
- Use provider keys with the minimum permissions and spending limits appropriate to the task.
- Keep local logs and configuration files private.
- Verify the executable's origin and checksum before running it.
- Prefer a local model/server if screen data must not leave the device, while recognizing that local processing still needs security review.

For vulnerability reports, consult [`SECURITY.md`](SECURITY.md).

## Repository completeness and known gaps

The supplied ZIP appears to combine Vela-facing files with documentation and build metadata from a project named Freefall. The following inconsistencies should be resolved before this repository is treated as a reproducible source release:

1. **Missing desktop UI source:** `build_exe.ps1` references `VelaHUD/VelaHUD.csproj`, but no `VelaHUD/` directory is present.
2. **Missing engine source:** `StartFreefallBrain.bat` references `engine_src`, but that directory is absent.
3. **Missing Python package:** `pyproject.toml` discovers packages under `src`, but no `src/` directory is present in the archive.
4. **Launcher path mismatch:** `Vela.bat` launches `dist\Vela.exe`, but the archive contains `Vela.exe` at its root.
5. **Project identity mismatch:** The root README describes Vela, while `pyproject.toml`, the Makefile, benchmark documentation, and several supporting documents refer to Freefall.
6. **Dependency declaration mismatch:** `requirements.txt` lists a small set of desktop/voice dependencies, while `pyproject.toml` declares a much larger pinned Freefall dependency set. The actual dependency set used by the Vela executable cannot be determined from these files alone.
7. **Unverified runtime behavior:** Voice recognition, provider connections, permission profiles, execution modes, DPAPI encryption, and emergency-stop behavior cannot be audited without the missing source.

These are packaging and documentation observations, not proof that the missing code does not exist elsewhere in the Git repository. Check the repository's branches, release assets, and tracked files before deciding whether the ZIP was intentionally distributed as a binary-only package.

## Development guidelines for future changes

Until the full source tree is included, these are recommended project-maintenance rules rather than verified existing implementation rules:

- Keep the Windows UI and AI engine boundaries explicit.
- Document every local command and its supported aliases.
- Keep provider credentials out of source control and logs.
- Make permission prompts and execution-mode behavior explicit and testable.
- Ensure the emergency-stop mechanism interrupts pending and active input operations.
- Add tests for provider failures, lost server connections, permission denial, and application shutdown.
- Keep the launcher path consistent with the published executable path.
- Record build prerequisites and exact commands for reproducible releases.
- Update this README whenever the actual architecture, configuration, or supported features change.

## License

This repository includes an MIT license. See [`LICENSE`](LICENSE) for the complete terms.
