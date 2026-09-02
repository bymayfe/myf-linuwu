# myf-linuwu 🎮🐧

**myf-linuwu**, Acer Nitro ve Predator serisi oyuncu laptopları (özellikle **Acer Nitro 16 AN16-42 / AMD Zen 4 + RTX 40** serisi) için optimize edilmiş, gelişmiş bir Linux ACPI/WMI DKMS çekirdek modülüdür.

Orijinal [linuwu-sense](https://github.com/linuwu-sense/linuwu-sense) sürücüsünden çatallanmış (fork) olup, özel termal modifikasyonlar ve canlı sysfs kontrol özellikleri ile zenginleştirilmiştir.

---

## ✨ Özellikler ve Geliştirmeler

- 🚀 **Acer Predator & Nitro v4 WMI Desteği:** En güncel AMD Ryzen 7000/8000 + NVIDIA RTX 4000 platformları ile tam uyumluluk.
- ❄️ **Gelişmiş Fan & Termal Profil Kontrolü:** ACPI `platform_profile` (`quiet`, `balanced`, `balanced-performance`, `performance`, `low-power`) entegrasyonu.
- ⚡ **Canlı Sysfs Test Kapısı (`raw_profile`):** Doğrudan WMI ve EC seviyesinde hex profil yazma/okuma desteği.
- 🌈 **4-Bölgeli ve Bölge Başına RGB Klavye Desteği:** `/sys/module/linuwu_sense/drivers/platform:acer-wmi/acer-wmi/four_zoned_kb/` üzerinden dinamik ve statik RGB modları.
- 🔋 **Gelişmiş Batarya Yönetimi:** Batarya sınırlayıcı (%80 pil koruması), USB ile kapalıyken şarj ve kalibrasyon desteği.

---

## 🛠️ Kurulum

### Gereksinimler
- Linux Çekirdeği (Kernel Headers) ve DKMS (`linux-headers`, `dkms`, `base-devel`)

### Tek Komutla Kurulum:
```bash
git clone https://github.com/KULLANICI_ADINIZ/myf-linuwu.git
cd myf-linuwu
chmod +x install.sh uninstall.sh
sudo ./install.sh
```

### Kaldırma:
```bash
sudo ./uninstall.sh
```

---

## 📜 Lisans & Atıf

Bu proje **GNU General Public License v2.0 (GPL-2.0)** altında lisanslanmıştır.  
Orijinal `linuwu_sense` ekibine katkılarından dolayı teşekkür ederiz.
