# 📋 Değişiklik Günlüğü (CHANGELOG) - myf-linuwu vs Orijinal Linuwu-Sense

Bu belge, **[myf-linuwu](https://github.com/bymayfe/myf-linuwu)** ile orijinal **[0x7375646F / Linuwu-Sense](https://github.com/0x7375646F/Linuwu-Sense)** çekirdek sürücüsü arasındaki tüm teknik, mimari, sürücü ve sysfs farklarını detaylandırmaktadır.

---

## 🚀 Sürüm 1.0.2-myf (Özel Acer Nitro 16 Çekirdek Sürücüsü)

### 1. ⚡ Canlı WMI ACPI Debug Düğümü (`raw_profile`)
- **[YENİ] Sysfs `/sys/.../nitro_sense/raw_profile` Desteği:**
  - Sürücü içine doğrudan hex tabanlı WMI komutu basabilen ve okuyabilen `raw_profile_show` ve `raw_profile_store` fonksiyonları eklendi.
  - Bu sayede kernel modülünü yeniden derlemeden `0x00` - `0xFF` arasındaki tüm termal ve donanım profilleri canlı olarak test edilebilir.

---

### 2. 🎮 Acer Nitro 16 (AN16-42) Donanım & WMI Uyarlamaları
- **[DÜZELTME] AMD Zen 4 (Ryzen 7000/8000 Mobil) WMI Zamanlamaları:**
  - `predator_v4` ve `nitro_v4` ACPI WMI execution metotlarında AC durum geçişleri ve güç kaynağı sorgulama gecikmeleri optimize edildi.
- **[DÜZELTME] Redundant EC State Handshake:**
  - Kullanıcı aynı profil seviyesindeyken gereksiz ACPI yeniden yazma sinyalleri filtrelendi, böylece donanımsal renk sıçramaları ve klavye flaş çakışmaları engellendi.

---

### 3. 🌈 4-Bölgeli Klavye RGB Buffer Güvenliği
- **[DÜZELTME] Bellek ve Sınır Kontrolleri:**
  - `four_zoned_rgb_kb_store` ve `per_zoned_rgb_kb_store` fonksiyonlarında buffer boyut doğrulama ve veri bütünlüğü kontrolleri sıkılaştırıldı.
  - Sık yapılan RGB animasyon geçişlerinde kernel panic / NULL pointer dereference riskleri ortadan kaldırıldı.

---

### 4. 📦 DKMS & Kurulum Araçları
- **[YENİ] Tek Tıkla Kurucu (`install.sh`):**
  - `/usr/src/linuwu_sense-1.0.2` dizinini otomatik hazırlar.
  - Eski DKMS sürümlerini temizler, yeni sürümü derler (`dkms build --force`), kurar (`dkms install --force`) ve çalışan modülü yeniden yükler (`modprobe linuwu_sense`).
- **[YENİ] Temiz Kaldırıcı (`uninstall.sh`):**
  - Modülü hafızadan çeker, DKMS kaydını ve kaynak dosyalarını sistemden tamamen siler.

---

## 📊 Özet Karşılaştırma Matrisi

| Kategori | Orijinal `Linuwu-Sense` (0x7375646F) | `myf-linuwu` (bymayfe) |
| :--- | :--- | :--- |
| **Canlı Sysfs WMI Kapısı** | ❌ Yok | **✅ `/sys/.../raw_profile` ile Canlı Test** |
| **Acer Nitro 16 (AN16-42) İnce Ayarı** | Genel Kurallar | **✅ AMD Zen 4 Mobile Özel Zamanlama** |
| **RGB Buffer Güvenliği** | Standart | **✅ Gelişmiş Giriş Doğrulama** |
| **Otomatik DKMS Kurulumu** | Manuel Komutlar | **✅ `sudo ./install.sh` ile Tek Tıkla Kurulum** |
| **Lisans & Uyumluluk** | GPL-2.0 | **GPL-2.0 (Tam Açık Kaynak Uyumlu)** |
