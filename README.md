# ygercan macOS Araçları Kataloğu (Homebrew Tap)

Aynı tasarım, kod ve paketleme standardını paylaşan açık kaynak macOS araçları için merkezi Homebrew Cask deposu. Tüm araçların tasarım, kod, gizlilik ve dağıtım kuralları için: [MANIFESTO.md](MANIFESTO.md).

## Araçlar

| Uygulama | Açıklama | Uyumluluk | Kurulum |
|---|---|---|---|
| **[MacCleanLock](https://github.com/ygercan/MacCleanLock)** | Ekran ve klavye temizliği sırasında klavye, medya tuşları, trackpad ve mouse'u geçici olarak kilitleyen menü çubuğu aracı | macOS 13+ · Universal (`arm64` / `x86_64`) | `brew install --cask ygercan/tap/maccleanlock` |
| **[MacFold](https://github.com/ygercan/MacFold)** | MacBook kapak açısına göre gerçek zamanlı Gaussian blur ve ekran karartma aracı | macOS 13+ · Apple Silicon (`arm64`) | `brew install --cask ygercan/tap/macfold` |

## Hızlı Başlangıç

Tap deposunu bir kez ekle:

```bash
brew tap ygercan/tap
```

İstediğin aracı kur:

```bash
brew install --cask ygercan/tap/maccleanlock
brew install --cask ygercan/tap/macfold
```

Güncellemek için:

```bash
brew upgrade --cask maccleanlock macfold
```

> **Gatekeeper / Karantina Notu:** Bu depodaki tüm cask'ler release ZIP arşivlerinin **SHA-256** özetini doğrular. Homebrew 6+ sürümlerinde `--no-quarantine` bayrağı kaldırıldığı için her cask, kurulum sonrasında `postflight_steps` adımıyla `com.apple.quarantine` özniteliğini otomatik olarak temizler; böylece ad-hoc imzalı derlemeler Gatekeeper uyarısı olmadan doğrudan açılır.
>
> **Erişilebilirlik İzni:** `MacCleanLock` gibi Erişilebilirlik izni kullanan uygulamalarda, ad-hoc imzalı güncelleme sonrasında **Sistem Ayarları → Gizlilik ve Güvenlik → Erişilebilirlik** içindeki anahtarı kapatıp tekrar açmanız gerekebilir.
