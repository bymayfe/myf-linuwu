# 📋 Değişiklik Günlüğü (CHANGELOG)

Bu belge, **[myf-linuwu](https://github.com/bymayfe/myf-linuwu)** ile orijinal **[0x7375646F / Linuwu-Sense](https://github.com/0x7375646F/Linuwu-Sense)** sürücüsü arasındaki farkları listeler. Karşılaştırma, DAMX 1.0.2 ile dağıtılan Linuwu-Sense kaynağına göre yapılmıştır.

## Sürüm 1.0.3

### Sürücü (`linuwu_sense.c`)
- **Acer Nitro AN16-42 desteği:** Model DMI listesine eklendi ve AN16-41 ile aynı ayarlara bağlandı.
- **Mod (Turbo) tuşu:** Sürücü tuşa basıldığında modu artık kendisi değiştirmez, basışı `KEY_PROG2` olarak iletir. Bu değişiklik bütün modelleri etkiler. Tuşun çalışması için [myf-damx](https://github.com/bymayfe/myf-damx) daemon'u ya da bu tuşu dinleyen başka bir program gerekir.
- **Sabit mod sırası:** Sürücüdeki geçiş fonksiyonu sessiz, dengeli, performans, turbo sırasına sabitlendi. Mod tuşu bu fonksiyonu artık çağırmadığı için şu an kullanılmıyor; `cycle_gaming_thermal_profile` parametresinin de etkisi yoktur.
- **Touchpad durumu (AN16-42):** Sürücü, touchpad'in açık mı kapalı mı olduğunu bu modelde doğru bitten (bit 0) okur. Önceden her basışta "kapalı" bildiriyordu. Diğer modellerde davranış aynıdır.
- **`raw_profile`:** Ham WMI profil kodunu okuyup yazan sysfs dosyası eklendi (`nitro_sense` ve `predator_sense` altında). Yazmak root yetkisi ister. Donanımın reddettiği kodlar kernel günlüğüne yazılır.

### Kurulum
- **`install.sh`:** Sürücüyü DKMS ile derler, kurar ve yükler.
- **`uninstall.sh`:** Modülü, DKMS kaydını, kaynak dosyalarını, tuş eşlemesini ve mikrofon ışığı ayarını kaldırır.
- **Klavye eşlemeleri:** Fn+F8 mikrofon, Fn+F11 / Fn+F12 klavye ışığı ve NitroSense tuşu için hwdb kuralı eklendi. Önceki sürümde Fn+F8 yanlışlıkla klavye ışığına bağlıydı.
- **Mikrofon ışığı (AN16-42):** Fn+F8 ışığını açan `snd_hda_intel` ayarı eklendi. Yalnızca bu modelde kurulur ve yeniden başlatınca etkinleşir.
- **DKMS sürümü:** 1.0.3 oldu. `install.sh` eski sürümleri kaldırır.

### Belge düzeltmesi
Bu belgenin ve README'nin önceki sürümlerinde Zen 4'e özel WMI zamanlamaları, RGB bellek güvenliği düzeltmeleri ve gereksiz EC sinyallerini önleyen bir filtre yazıyordu. Sürücüde böyle değişiklikler yoktur, bu maddeler kaldırıldı.
