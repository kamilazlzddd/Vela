<p align="center">
  <img src="assets/agent-live.png" alt="Vela AI — Agent və Canlı Dinləmə" width="920" />
</p>

<h1 align="center">Vela</h1>

<p align="center">
  <b>SkyDive / Freefall əsasında qurulmuş, real vaxtlı səs, ekran və sistem agenti (Windows 10/11)</b>
</p>

---

## Haqqında

**Vela**, ekranı canlı izləyən, səsli və ya yazılı əmrləri anlayıb kompüterdə tətbiqləri, brauzeri, faylları və oyun rejimini idarə edə bilən masaüstü AI agentidir. Layihə açıq mənbəli **Freefall / SkyDive** yanaşmasından ilhamlanaraq **Vela** brendi ilə hazırlanıb[cite: 2, 3, 5].

Əsas bölmələr:
- **Agent** — canlı dinləmə ("Sizi dinləyirəm"), dialoq tarixçəsi, rejim seçimi (*Təsdiqli*, *Avto*, *Turbo*, *Oyun rejimi*) və sürətli əmrlər[cite: 1].
- **Tətbiqlər** — quraşdırılmış proqramların siyahısı və bir kliklə açılması[cite: 7].
- **API və Server** — provayder açarlarının DPAPI ilə şifrələnmiş saxlanması, model seçimi və səs/mikrofon parametrləri[cite: 5, 8].
- **Ekran** — 1920×1080 canlı ekran görüntüsü, kursor testi və yayımı dayandırma idarəsi[cite: 9].

## Ekran Görüntüləri

| Agent və Canlı Dinləmə | API və Server |
| :---: | :---: |
| ![Agent və Canlı Dinləmə](Screenshot 2026-12-30 235008.png) | ![API və Server](assets/api-server.png) |

| Tətbiqlər | Canlı Ekran Görüntüsü |
| :---: | :---: |
| ![Tətbiqlər](assets/apps.png) | ![Canlı Ekran Görüntüsü](assets/screen-live.png) |

## Əsas İmkanlar

- **Çoxprovayderli AI dəstəyi:** Gemini (o cümlədən `gemini-3.1-flash-lite`), OpenRouter, OpenAI, Anthropic, Groq, DeepSeek, Grok, Lokal Ollama və öz server ünvanı[cite: 1, 5, 8].
- **Canlı səs və ekran axını:** mikrofonla fasiləsiz dinləmə, Azərbaycan/Türk/İngilis dil dəstəyi, *Mausu tərpətdikdə əmri dayandır* və təhlükəsizlik qapısı[cite: 1, 3, 5, 8].
- **Tətbiq və sistem avtomatlaşdırması:** proqram başlatma, axtarış, oyun/sürətli rejim və WebSocket/HTTP server bağlantısı[cite: 1, 2, 5, 7].
- **Təhlükəsiz açar saxlanması:** API açarlarının Windows DPAPI ilə yerli şifrələnməsi[cite: 5, 8].

## Quraşdırma və İstifadə

1. Reposu klonlayın və şəkilləri `assets/` qovluğunda saxlayın:
   - `assets/agent-live.png`
   - `assets/api-server.png`
   - `assets/apps.png`
   - `assets/screen-live.png`
2. **API və Server** bölməsindən API açarınızı (məsələn, Gemini) daxil edin, **Bağla və Yoxla** basın və modeli seçin[cite: 8].
3. **Agent** bölməsində yazılı və ya səsli əmr verin; ehtiyac olduqda **Ekran** bölməsindən canlı görüntünü izləyin[cite: 1, 9].

## Qeydlər

- Şəbəkə və ya provayder gecikmələrində HTTP/WebSocket timeout xətaları baş verə bilər; **API və Server** bölməsindən bağlantını yenidən yoxlayın[cite: 1, 5, 8].
- Bəzi ekran/overlay pəncərələrinin çəkilişində sistem səviyyəli qoruma səbəbindən qara sahələr görünə bilər[cite: 7].

## Lisenziya

Bu layihə [LICENSE](LICENSE) altında paylaşılır.
