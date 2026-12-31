# Vela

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
