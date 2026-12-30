<p align="center">
  <img width="138" height="127" alt="image" src="https://github.com/user-attachments/assets/e9fb75ee-1ac8-4f97-87d2-22247977b25e" />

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
| ![Agent və Canlı Dinləmə]<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/2c44b646-57ec-4b26-a52f-a33f70010607" />
| ![API və Server]<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/e1dee0ef-2c31-4f47-ac4e-3930e2c07866" />
 |

| Tətbiqlər | Canlı Ekran Görüntüsü |
| :---: | :---: |
| ![Tətbiqlər]<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/a822b57b-da4c-4d92-8cd8-ffb76443c693" />
 | ![Canlı Ekran Görüntüsü]<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/a51dd647-9b07-43d0-9179-06c8812f97e2" />
 |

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


# 📥 Vela — Yükləmə və Təhlükəsiz Quraşdırma Bələdçisi

Bu bələdçi ilə **Vela.exe** faylını təhlükəsiz şəkildə yükləyib, VirusTotal nəticəsini yoxlayıb və bir neçə dəqiqəyə işə sala bilərsiniz.

---

## 1. Yükləmə (Releases)

1. GitHub repoda sağ tərəfdəki **Releases** bölməsinə keçin (və ya birbaşa [Releases səhifəsinə](https://github.com/kamilazlzddd/Vela/releases) daxil olun)[cite: 10].
2. Ən son versiyanın (**`v1.0.0`**) altındakı **Assets** bölməsindən **`Vela.exe`** faylını yükləyin.

<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/b4e0eb27-3c3c-4a16-a58d-e7e2beecf206" />


---

## 2. VirusTotal Yoxlaması

Yüklədiyiniz faylın təmiz olduğundan əmin olmaq üçün VirusTotal nəticəsinə baxa bilərsiniz:

- **Fayl:** `Vela.exe`
- **VirusTotal nəticəsi:** *(https://www.virustotal.com/gui/file/0737610f919948ea8aba507168d81ae49b79cb2d9c1ded0a84adb620c65989c7?nocache=1)*

<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/2174f8bc-39ab-4a3e-ad01-b6805a3de868" />


---

## 3. Addım-addım Quraşdırma və İstifadə

1. Yüklədiyiniz **`Vela.exe`** faylını işə salın (əlavə quraşdırma tələb olunmur).
   > Windows SmartScreen xəbərdarlığı çıxarsa: **More info → Run anyway** seçin.
   

2. **API və Server** bölməsinə keçin, API açarınızı (məsələn, Gemini) daxil edin və **Bağla və Yoxla** basın[cite: 8].
   <!-- BURAYA: API və Server screenshotunu at -->

3. **Agent** bölməsinə qayıdıb səsli və ya yazılı əmr verərək istifadəyə başlayın[cite: 1].
   <!-- BURAYA: Agent işləyərkən screenshotunu at -->

---

## Əsas `README.md`-yə qayıtmaq
- [← Ana səhifəyə qayıt (README.md)](README.md)
