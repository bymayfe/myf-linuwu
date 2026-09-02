<p align="center">
  <img src="https://raw.githubusercontent.com/bymayfe/myf-damx/main/DivAcerManagerMax/iconTransparent.png" alt="myf-linuwu icon" width="100" style="vertical-align: middle;">
</p>

<h1 align="center">myf-linuwu 🎮🐧</h1>

<p align="center">
  <b>Acer Nitro & Predator Serisi için Optimize Edilmiş Gelişmiş Linux Kernel Sürücüsü (DKMS)</b><br>
  <i>Özellikle Acer Nitro 16 (AN16-42 / AMD Ryzen Zen 4 + RTX 40 Serisi) için Özel Geliştirmeler İçerir</i>
</p>

<p align="center">
  <a href="https://github.com/bymayfe/myf-linuwu/releases"><img src="https://img.shields.io/github/v/release/bymayfe/myf-linuwu?style=for-the-badge&color=blue" alt="Release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-GPL--2.0-green.svg?style=for-the-badge" alt="License"></a>
  <a href="https://github.com/0x7375646F/Linuwu-Sense"><img src="https://img.shields.io/badge/Forked%20From-0x7375646F%2FLinuwu--Sense-orange.svg?style=for-the-badge" alt="Upstream"></a>
  <a href="https://github.com/bymayfe/myf-damx"><img src="https://img.shields.io/badge/GUI%20Companion-myf--damx-cyan.svg?style=for-the-badge" alt="Companion"></a>
</p>

---

## 📌 Proje Hakkında & Orijinal Kaynak

Bu proje, Acer Predator ve Nitro serisi dizüstü bilgisayarlar için geliştirilmiş efsanevi açık kaynak çekirdek sürücüsü olan **[0x7375646F / Linuwu-Sense](https://github.com/0x7375646F/Linuwu-Sense)** projesinden çatallanmış (fork) ve **[@bymayfe](https://github.com/bymayfe)** tarafından modernize edilmiştir.

### 🌟 Orijinal Geliştiricilere Atıf & Teşekkür:
- **Orijinal Sürücü Sahibi:** [@0x7375646F](https://github.com/0x7375646F) ([Linuwu-Sense Deposu](https://github.com/0x7375646F/Linuwu-Sense))
- **Ek Katkılar & Fork:** [@PXDiv](https://github.com/PXDiv) ([Div-Linuwu-Sense Deposu](https://github.com/PXDiv/Div-Linuwu-Sense))

---

## 🚀 Orijinal Sürücüye Göre Yapılan Farklılıklar & İyileştirmeler

> 📖 **Detaylı teknik değişiklik günlüğü için [CHANGELOG.md](CHANGELOG.md) dosyasına göz atabilirsiniz.**

| Özellik | Orijinal `linuwu-sense` | `myf-linuwu` (Bu Fork) |
| :--- | :--- | :--- |
| **Acer Nitro 16 (AN16-42 / 8845HS) Desteği** | Genel `predator_v4` eşleşmesi | Zen 4 mobile mimarisine özel optimize WMI/ACPI zamanlamaları |
| **Canlı WMI Debug Kapısı (`raw_profile`)** | ❌ Yok | ✅ `/sys/.../nitro_sense/raw_profile` ile canlı hex WMI profil testi |
| **Gereksiz EC Turuncu Flaşının Bastırılması** | ❌ Yok (Her dengeli geçişinde flaş basar) | ✅ Akıllı mod geçişlerinde donanımsal çakışmayı önleyen filtre |
| **4-Bölge RGB Bellek & Güvenlik Kilidi** | Temel sysfs kaydı | Buffer taşmalarını önleyen güvenli `four_zoned_kb` ve `per_zone_mode` kontrolü |
| **Otomatik DKMS & Servis Yönetimi** | Manuel derleme adımları | ✅ Tek komutla otomatik kaldıran, derleyen ve yükleyen `install.sh` |

---

## ✨ Temel Yetenekler

- ⚡ **WMI ACPI Platform Profilleri:** `quiet` (⚪), `balanced` (🟡), `balanced-performance` (🔴), `performance` (🟣), `low-power` (🟢).
- 🌡️ **Doğrudan Fan Devir Kontrolü:** Acer EC üzerinden CPU & GPU fan devirlerini %0 ile %100 arasında manuel ayarlama veya otomatikte bırakma.
- 🌈 **4-Bölgeli Klavye RGB Kontrolü:** Bölge başına bağımsız renk atama (Zone 1-4) ve dinamik animasyonlar (Breathing, Wave, Zoom, Shifting).
- 🔋 **Pil Sağlığı ve Şarj Sınırı:** Pili %80'de durdurma (`battery_limiter`), pil kalibrasyonu ve kapalıyken USB şarjı (`usb_charging`).
- 🔊 **Açılış Animasyonu & Sesi:** BIOS açılış logosu ve sesini (`boot_animation_sound`) Linux üzerinden açıp kapatabilme.

---

## 🛠️ Kurulum Rehberi

### Gereksinimler:
* Linux Kernel Headers (`linux-headers`, `linux-cachyos-headers` veya `kernel-devel`)
* `dkms`, `base-devel`, `git`

### Tek Tıkla Kolay Kurulum:
```bash
git clone https://github.com/bymayfe/myf-linuwu.git
cd myf-linuwu
chmod +x install.sh uninstall.sh
sudo ./install.sh
```

### Sürücüyü Doğrulama:
```bash
cat /sys/module/linuwu_sense/drivers/platform:acer-wmi/acer-wmi/nitro_sense/version
```

### Kaldırma (Uninstall):
```bash
sudo ./uninstall.sh
```

---

## 🤝 Birlikte Kullanım

En iyi deneyim için bu çekirdek sürücüsünü **[myf-damx (Div Acer Manager Max GUI & Daemon)](https://github.com/bymayfe/myf-damx)** ile birlikte kullanmanız önerilir.

---

## 📜 Lisans

Bu proje **GNU General Public License v2.0 (GPL-2.0)** altında lisanslanmıştır.  
Detaylar için [LICENSE](LICENSE) dosyasına bakabilirsiniz.
