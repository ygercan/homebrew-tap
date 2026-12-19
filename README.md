# ygercan Homebrew Tap

MacCleanLock, MacFold ve diğer açık kaynak macOS araçları için kişisel Homebrew Cask deposu.

## Kurulum

### MacCleanLock

```bash
brew install --cask ygercan/tap/maccleanlock
```

Güncellemek için:

```bash
brew upgrade --cask maccleanlock
```

> **Not:** Homebrew 6+ sürümlerinde `--no-quarantine` bayrağı kaldırıldığı için `maccleanlock` cask'i SHA-256 doğrulamasından sonra `postflight_steps` adımıyla `com.apple.quarantine` özniteliğini otomatik temizler; böylece ad-hoc imzalı derleme Gatekeeper uyarısı olmadan açılır. Güncelleme sonrasında macOS Erişilebilirlik iznini kapatıp yeniden açmanız gerekebilir.

### MacFold

```bash
brew install --cask --no-quarantine ygercan/tap/macfold
```

> **Not:** Henüz Developer ID + Notarization eklenmediği için `--no-quarantine` bayrağı Gatekeeper uyarısını atlar. İleride Notarization aktif edildiğinde standart `brew install --cask ygercan/tap/macfold` komutuyla kurulabilecektir.
