<p align="center">
  <img src="https://raw.githubusercontent.com/bymayfe/myf-damx/main/DivAcerManagerMax/iconTransparent.png" alt="myf-linuwu icon" width="100" style="vertical-align: middle;">
</p>

<h1 align="center">myf-linuwu 🎮🐧</h1>

<p align="center">
  <b>Acer Nitro & Predator Serisi için Linux Kernel Sürücüsü (DKMS)</b><br>
  <i>Linuwu-Sense'in Acer Nitro 16 (AN16-42) desteği eklenmiş sürümü</i>
</p>

<p align="center">
  <a href="https://github.com/bymayfe/myf-linuwu/releases"><img src="https://img.shields.io/github/v/release/bymayfe/myf-linuwu?style=for-the-badge&color=blue" alt="Release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-GPL--2.0-green.svg?style=for-the-badge" alt="License"></a>
  <a href="https://github.com/0x7375646F/Linuwu-Sense"><img src="https://img.shields.io/badge/Forked%20From-0x7375646F%2FLinuwu--Sense-orange.svg?style=for-the-badge" alt="Upstream"></a>
  <a href="https://github.com/bymayfe/myf-damx"><img src="https://img.shields.io/badge/GUI%20Companion-myf--damx-cyan.svg?style=for-the-badge" alt="Companion"></a>
</p>

---

## 📌 Proje Hakkında & Orijinal Kaynak

Bu proje, Acer Predator ve Nitro serisi dizüstü bilgisayarlar için geliştirilmiş açık kaynak çekirdek sürücüsü olan **[0x7375646F / Linuwu-Sense](https://github.com/0x7375646F/Linuwu-Sense)** projesinden çatallanmış (fork) ve **[@bymayfe](https://github.com/bymayfe)** tarafından Acer Nitro 16 (AN16-42) için uyarlanmıştır.

### 🌟 Orijinal Geliştiricilere Atıf & Teşekkür:
- **Orijinal Sürücü Sahibi:** [@0x7375646F](https://github.com/0x7375646F) ([Linuwu-Sense Deposu](https://github.com/0x7375646F/Linuwu-Sense))
- **Ek Katkılar & Fork:** [@PXDiv](https://github.com/PXDiv) ([Div-Linuwu-Sense Deposu](https://github.com/PXDiv/Div-Linuwu-Sense))

---

## 🚀 Orijinal Sürücüye Göre Yapılan Farklılıklar & İyileştirmeler

> 📖 **Detaylı teknik değişiklik günlüğü için [CHANGELOG.md](CHANGELOG.md) dosyasına göz atabilirsiniz.**

| Özellik | Orijinal `linuwu-sense` | `myf-linuwu` (Bu Fork) |
| :--- | :--- | :--- |
| **Acer Nitro 16 (AN16-42) tanıma** | Model listesinde yok | Listeye eklendi, AN16-41 ile aynı ayarları kullanır |
| **Mod (Turbo) tuşu** | Modu sürücü değiştirir | Tuş basışı `KEY_PROG2` olarak iletilir, modu kullanıcı alanındaki bir program değiştirir |
| **`raw_profile`** | Yok | Ham WMI profil kodunu okuyup yazan sysfs dosyası (hata ayıklama için) |
| **Klavye eşlemeleri (hwdb)** | Yok | Fn+F8 mikrofon, Fn+F11 / Fn+F12 klavye ışığı ve NitroSense tuşu |
| **Fn+F8 mikrofon ışığı (AN16-42)** | Yok | Mikrofon kapalıyken yanar (kurulumdan sonra yeniden başlatma gerekir) |
| **Fn+F10 touchpad bildirimi (AN16-42)** | Hep "kapalı" bildirir | Gerçek durumu bildirir |
| **Kurulum** | `make` ile | DKMS kuran `install.sh` ve kaldıran `uninstall.sh` |

Karşılaştırma, DAMX 1.0.2 ile dağıtılan Linuwu-Sense kaynağına göre yapılmıştır.

> ⚠️ **Mod tuşu tek başına çalışmaz.** Bu fork'ta sürücü tuşa basıldığında modu kendisi değiştirmez. Bu, **bütün modeller** için geçerlidir. Tuşun çalışması için [myf-damx](https://github.com/bymayfe/myf-damx) daemon'u ya da `KEY_PROG2` tuşunu dinleyen başka bir program gerekir.

---

## ✨ Temel Yetenekler

Bu yetenekler orijinal Linuwu-Sense'ten gelir:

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
