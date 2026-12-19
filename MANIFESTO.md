# ygercan `Mac*` Araçları — Ortak Tasarım, Kod ve Dağıtım Manifestosu

> **Sürüm:** v1.1 *(Güncellendi — 2026-12-19)*
>
> **Kapsam:** `MacCleanLock`, `MacFold` ve gelecekte geliştirilecek tüm `Mac*` macOS yardımcı araçları.

Bu manifesto, her yeni `Mac*` uygulamasında aynı görsel kaliteyi, yerli (*native*) macOS hissini, kod mimarisini, gizlilik duruşunu ve dağıtım deneyimini korumak için kesinleştirilen standartları tanımlar.

---

## Bölüm 1 — Tasarım Dili: Liquid Glass, Tema Geçişleri ve Eşmerkezli Köşeler *(Kesinleşti)*

### 1.1 Hedef Sürüm ve Liquid Glass Stratejisi *(Aralık 2026 Aktif Kullanım Verileriyle)*

| macOS Sürümü | Apple Güvenlik Desteği (Ara 2026) | Aktif Kullanım Payı (Homebrew / TelemetryDeck) | Tasarım Dili |
|---|---|---|---|
| **macOS 27 (Golden Gate)** | Aktif (yalnızca Apple Silicon) | ~%30 ve hızla artıyor *(TelemetryDeck Kas 2026: 27.2 ~%24,3 + 27.0 ~%5,9)* | Liquid Glass (geliştirilmiş) |
| **macOS 26 (Tahoe)** | Aktif (son Intel destekli sürüm) | ~%55–61 (en yaygın sürüm — *Homebrew %61,4 / TelemetryDeck çoğunluk*) | Liquid Glass |
| **macOS 15 (Sequoia)** | Aktif (`15.8.4`, Ara 2026) | ~%11–22 *(TelemetryDeck ~%11, Homebrew ~%22,3)* | Klasik Materyal (`.ultraThinMaterial`) |
| **macOS 14 (Sonoma)** | **Sona erdi** (Eyl 2026 — EOL) | < %1 TelemetryDeck / ~%7,8 Homebrew *(Homebrew 7 Tier 3, bottle yok)* | Klasik Materyal |
| **macOS 13 (Ventura) ve altı** | **Sona erdi** (Eyl 2025 — EOL) | Homebrew toplam < %6 | Klasik Materyal |

- **Kesinleşen Standart:**
  - **Minimum Deployment Target:** **`macOS 15 (Sequoia)`** — Apple'ın aktif güvenlik güncellemesi verdiği 3 sürümün %100'ünü (`15`, `26`, `27`) ve aktif Mac kullanıcılarının **~%90–98**'ini kapsar.
  - **CI Derleme SDK'sı:** GitHub Actions **`macos-26`** runner (Xcode 26+ / macOS 26 SDK). Böylece `macOS 26/27` kullanıcıları **gerçek yerel Liquid Glass** ve eşmerkezli köşeleri alır; `macOS 15` kullanıcıları temiz `.ultraThinMaterial` + `.continuous` fallback ile çalışır.
- **Kontrol / İçerik Ayrımı (Apple HIG):** Liquid Glass yalnızca **kontrol ve navigasyon katmanında** (menü çubuğu popover'ı, araç çubukları, yan paneller, yüzen birincil aksiyonlar) kullanılır. İçerik katmanı sade tutulur; **cam üstüne cam (*glass-on-glass*)** yığılmaz.
- **Native Bileşen Önceliği:** Mümkün olan her yerde standart SwiftUI / AppKit bileşenleri kullanılır. Özel cam gereken yerlerde `#available(macOS 26.0, *)` ile `.glassEffect()`, `GlassEffectContainer`, `.buttonStyle(.glass)` / `.buttonStyle(.glassProminent)`; `macOS 15` fallback'inde `.ultraThinMaterial` / `.regularMaterial` tercih edilir.

### 1.2 Tema, Renk Kimliği ve Erişilebilirlik

- **Hibrit Renk Kimliği:**
  - **Ana kontroller ve sistem etkileşimleri:** Kullanıcının macOS sistem vurgu rengi (`Color.accentColor`) ve semantik sistem renkleri (`.primary`, `.secondary`, sistem durum renkleri: `Color.green`, `Color.orange`, `Color.red`) kullanılır.
  - **İkonlar ve özel vurgu durumları:** Tüm `Mac*` araçlarında ortak bir **imza `Mac*` vurgu rengi** (ör. aktif kilit, ilerleme halkası ve marka dokunuşları) ile aile bütünlüğü sağlanır.
  - **İstisna:** Özel işlevsel yüzeyler (ör. `MacCleanLock` Temizlik Modu'ndaki saf `#000000` ekran).
- **Tam Sistem Uyumu:** Tüm ekranlar **Light / Dark / Clear / Tinted** tema geçişlerine ve **Reduce Transparency**, **Increase Contrast**, **Reduce Motion** erişilebilirlik ayarlarına otomatik uyum sağlar.
- **Okunabilirlik:** Saydam/cam yüzeylerde metin kontrastı yüksek tutulur; yalnızca blur efektine güvenilmez.

### 1.3 Köşe Yuvarlaklığı ve Eşmerkezlilik (*Concentric Continuous Corners*)

- **Sürekli (*Continuous*) Köşe Standardı:** Dairesel (`circular`) köşe yerine Apple donanım ve pencere geometrisine uyumlu **continuous / squircle** (`style: .continuous`) köşe eğrisi kullanılır.
- **Eşmerkezli (*Concentric*) Geometri:**
  - `macOS 26+`: `ConcentricRectangle` ve `.rect(corners: .concentric)` tercih edilir; iç köşe yarıçapı dış kapsayıcıya göre sistem tarafından otomatik hizalanır.
  - `macOS 15` fallback kuralı: `innerRadius = max(8, outerRadius - padding)` (iç kartlarda `10–12pt .continuous`, birincil butonlarda ve durum rozetlerinde `Capsule` veya kapsayıcıyla eşmerkezli `.continuous`).
- **Yasak:** Keskin dikdörtgen kutular ve birbiriyle ilgisiz `6pt` / `8pt` sabit köşe yarıçapları.

### 1.4 Tipografi ve İkonografi

- **Yazı Tipi:** Sistem yazı tipi (**SF Pro**) ve semantik text stilleri (`.headline`, `.subheadline`, `.body`, `.caption`). Sayaç, süre ve sayısal göstergelerde `.monospacedDigit()` kullanılır.
- **Menü Çubuğu İkonları:** Yalnızca tek renkli, uyarlanabilir **SF Symbols**.
- **Uygulama İkonları:** Şimdilik **esnek** bırakıldı — ileride ayrı bir adımda (**Bölüm 7**) netleştirilecek.

---

## Bölüm 2 — Menü Çubuğu, Pencere ve Etkileşim (UX) Standartları *(Kesinleşti)*

### 2.1 Menü Çubuğu Arayüz Düzeni *(Hibrit Standart)*
- **Basit / tek işlevli araçlar:** Klasik macOS satır menüsü (`NSMenu` / `.menuBarExtraStyle(.menu)`) — hızlı, hafif ve doğrudan.
- **Ayarlı / durum gösteren araçlar:** Kompakt Control Center popover kartı (`280–300pt`, `.menuBarExtraStyle(.window)`); üstte uygulama adı + sürüm + canlı durum rozeti, ortada birincil aksiyon, altta sade ayak satırı (`Settings…`, `Check for Updates…`, `Quit`).

### 2.2 Girişte Başlatma (*Launch at Login*)
- Varsayılan olarak **kapalı** gelir (`SMAppService.mainApp`).
- **İlk açılış rehberinde (onboarding)** kullanıcıya isteğe bağlı seçenek olarak sunulur ve her zaman **Ayarlar** penceresinden açılıp kapatılabilir.

### 2.3 Dock ve Pencere Davranışı *(Esnek Standart)*
- **Yardımcı / arka plan araçları:** Menü çubuğu odaklı çalışır (`LSUIElement = true`, Dock'u meşgul etmez). Ayarlar ve İzin Rehberi pencereleri açıldığında tekil (`singleton`) olarak öne gelir (`NSApp.activate`), kapandığında uygulama arka planda sessizce devam eder.
- **Kapsamlı / çok pencereli çalışma alanı araçları:** Standart macOS uygulaması olarak Dock'ta görünür ve standart pencere yaşam döngüsünü izler.

### 2.4 Ayarlar Penceresi Mimarisi *(Sidebar Standardı)*
- **Sol Sidebar + Sağ Detay Düzeni (`NavigationSplitView`):** Üstte sekme (`TabView`) veya uzun tek sütun `Form` yerine, macOS Sistem Ayarları mantığında **solda tıklanabilir kategori listesi + sağda seçili kategorinin ayarları** kullanılır.
- **Liquid Glass Katman Uyumu:** Sol yan panel (`~180–210pt`, tek renkli `SF Symbol` + kısa İngilizce kategori adı, gizlenebilir sidebar düğmesi kaldırılmış temiz sabit görünüm) kontrol/navigasyon katmanı olarak `macOS 26+`'da otomatik yüzen Liquid Glass materyali alır; sağ detay alanı `.formStyle(.grouped)` ile sade içerik katmanında kalır (cam üstüne cam yığılmaz).
- **Standart Kategori Sırası (yalnızca uygulamanın gerektirdikleri eklenir):**
  1. `General` (genel aç/kapa, `Launch at Login`, menü çubuğu görünüm tercihleri)
  2. Araca özel işlev kategorileri (`1–3` başlık; ör. `Unlock & Shortcuts`, `Blur & Dimming`, `Sound & Profiles`)
  3. `Permissions` (yalnızca TCC/sistem izni gerektiren araçlarda; canlı durum + Sistem Ayarları linki + *"Just updated?"* notu)
  4. `Updates & Privacy` (sürüm bilgisi, manuel *"Check for Updates…"*, varsayılan kapalı haftalık otomatik kontrol, sıfır telemetri özeti ve Releases linki)
- **Kapsam & Pencere Davranışı:** 2+ mantıksal ayar başlığı bulunan tüm araçlarda sol sidebar zorunludur; rahat okunur tekil (`singleton`) pencere boyutu (`~620–680 × 440–500pt`), `⌘,` ile açılır ve Light / Dark / Clear / Tinted temalarına tam uyum sağlar.

### 2.5 Klavye Kısayolları ve Erişilebilirlik
- Standart macOS kısayolları: `⌘,` (Settings), `⌘Q` (Quit), `Esc` (iptal / kapat).
- Özelleştirilebilir global kısayollar: yanlış tetiklemeyi önlemek için en az **2 modifier + 1 ana tuş** kuralı.
- Tam klavye navigasyonu ve `accessibilityLabel` desteği.

---

## Bölüm 3 — Yazılım Mimarisi ve Kod Standartları *(Kesinleşti)*

### 3.1 Modüler 3 Katmanlı Mimari (SwiftPM)
- Her uygulama Swift Package Manager (`Package.swift`) ile en az iki hedefe ayrılır:
  1. **`<App>Core` (Saf Swift kütüphane):** İş mantığı, durum makineleri, ayar modelleri ve yardımcılar — sıfır AppKit/SwiftUI bağımlılığı, %100 birim test edilebilir.
  2. **`<App>` (macOS çalıştırılabilir uygulama):** `System/` (macOS API adaptörleri), `Coordinator/` (`@MainActor` durum yönetimi) ve `UI/` (SwiftUI + gerektiğinde AppKit köprüleri).
- `macOS 15+` hedefiyle modern Swift özellikleri (`@Observable`, `async`/`await`, `Sendable`) tercih edilir.

### 3.2 Ortak Kod Paylaşım Stratejisi *(Aşamalı)*
- Şimdilik **şablon (template)** yaklaşımıyla başlanır; her yeni araç standart şablondan kopyalanarak bağımsız gelişir.
- Aktif `Mac*` aracı sayısı **3+** olduğunda tekrar eden bileşenler (`GitHubUpdateChecker`, Liquid Glass / Concentric yardımcıları, `LaunchAtLoginService`, izin rehberi, ortak sidebar ayar çerçevesi / `SettingsSidebarLayout` vb.) ortak Swift Package paketine çıkarılır *(nihai dış marka seçilene kadar geçici çalışma adı: `ygercan/MacKit`)*.

### 3.3 Bağımlılık Politikası
- **Apple SDK öncelikli (sıfır 3. parti bağımlılık hedefi):** `SwiftUI`, `AppKit`, `CoreGraphics`, `IOKit`, `ServiceManagement`, `Observation` önceliklidir; harici paket yalnızca somut gerekçeyle eklenir.

### 3.4 Test ve Kod Kalitesi
- **`<App>Core` katmanında birim testi** ve her PR'da CI **`swift test` kapısı zorunlu**; `SwiftLint` / `SwiftFormat` opsiyonel.

---

## Bölüm 4 — Gizlilik, İzinler ve Güvenlik *(Kesinleşti)*

### 4.1 Sıfır Telemetri ve Ağ Disiplini
- Hiçbir tuş vuruşu, ekran verisi, analitik veya çökme raporu toplanmaz, saklanmaz veya üçüncü taraflara gönderilmez.
- **Varsayılan sıfır arka plan ağı:** Manuel **"Check for Updates…"** her zaman çalışır; Ayarlar'da **varsayılan kapalı** isteğe bağlı **haftalık otomatik kontrol** (`HEAD /releases/latest`) seçeneği sunulur.

### 4.2 İlk Açılış Rehberi (*Onboarding*) ve En Az Yetki (TCC)
- Yalnızca işlev için zorunlu sistem izinleri istenir.
- İlk açılışta kısa onboarding penceresi iznin neden gerektiğini düz dille açıklar, Sistem Ayarları kısayolunu sunar, izni canlı algılar, `Launch at Login` (varsayılan kapalı) seçeneğini barındırır ve ad-hoc güncelleme sonrası *"Just updated?"* anahtar yenileme notunu içerir.

### 4.3 Fail-Safe Sistem Kurtarma
- Girdi, imleç, ekran veya güç durumunu değiştiren her araç `applicationWillTerminate`, `atexit`, `SIGINT`/`SIGTERM` ve sistem uykusunda cihazı mutlaka güvenli başlangıç durumuna döndürür.

### 4.4 Yerel Veri ve Temiz Kaldırma (`zap`)
- Tüm ayarlar standart `UserDefaults` / `Application Support` altında tutulur; gizli kalıntı bırakılmaz ve Homebrew Cask `zap` listesi eksiksiz tanımlanır.

---

## Bölüm 5 — Derleme, Güncelleme ve Dağıtım (`Homebrew` + GitHub Releases) *(Kesinleşti)*

### 5.1 CI/CD ve Otomatik Tap Güncellemesi
- GitHub Actions **`macos-26`** runner (Xcode 26+ SDK, minimum deployment `macOS 15.0`).
- `ci.yml`: her PR ve `main` push'unda `swift test` + paketleme + artifact yükleme.
- `release.yml`: `v*` etiketi push edildiğinde:
  1. `swift test` ve paketleme (`.dmg`, `.zip`, `.sha256`) çalıştırılır.
  2. GitHub Release yayınlanır (`softprops/action-gh-release@v2`).
  3. **`HOMEBREW_TAP_TOKEN`** secret'ı tanımlıysa `ygercan/homebrew-tap/Casks/<app>.rb` içindeki `version` ve `sha256` alanları otomatik güncellenir; tanımlı değilse bu adım nazikçe atlanır.

### 5.2 Mimari Standardı
- **Varsayılan:** **Universal Binary (`arm64` + `x86_64`)**.
- **İstisna:** Yalnızca Apple Silicon donanım API'si gerektiren araçlarda (ör. `MacFold` kapak açısı sensörü) **`arm64`-only**.

### 5.3 Homebrew Tap (`ygercan/homebrew-tap`)
- Standart cask alanları:
  - `depends_on macos: :sequoia` (Homebrew 7+ symbol sözdizimi)
  - `livecheck { url :url; strategy :github_latest }`
  - Homebrew 6/7 **`postflight_steps`** ile `xattr -dr com.apple.quarantine {{appdir}}/<App>.app` (`must_succeed: false`) — kaldırılan `--no-quarantine` ve eski `postflight` kullanılmaz
  - Eksiksiz `zap trash:` listesi
  - Erişilebilirlik izni isteyen araçlarda `caveats { unsigned_accessibility }`

### 5.4 İmzalama Evrimi ve Güncelleme Kontrolü
- Developer ID hesabı yokken: ad-hoc imza + `postflight_steps` karantina temizliği.
- İleride Apple Developer ID + `notarytool` eklendiğinde yalnızca `release.yml` imzalama adımı güncellenir ve cask'lerden `postflight_steps` kaldırılır.
- Güncelleme kontrolü: API limitsiz `HEAD https://github.com/ygercan/<App>/releases/latest` (`302 Location`) yönlendirmesi + SemVer karşılaştırması.

---

## Bölüm 6 — İsimlendirme, Dil ve Ürün Ailesi *(Kesinleşti)*

### 6.1 İsim ve Kimlik
- **`Mac*` ürün serisi** (`MacFold`, `MacCleanLock`, ...), public GitHub depoları (`ygercan/Mac*`), Bundle ID `com.ygercan.mac<name>`, MIT lisansı.
- Yeni bir uygulama adı seçilmeden önce GitHub, App Store ve web üzerinde çakışma araştırması yapılır.

### 6.2 Dil ve Lokalizasyon
- Tüm arayüz, `README.md` ve sürüm notları **İngilizce** ana dil olarak yazılır.
- Metinler ileride kolayca çoklu dil (String Catalog / `.xcstrings`) eklenebilecek temizlikte tutulur.

### 6.3 Merkezi Vitrin ve Kalıcılık
- Tüm araçlar `ygercan/homebrew-tap` katalog tablosunda aynı formatta listelenir.
- Her araç bağımsız bir uygulama olarak kalır; **3–4+ olgun araç** ve **Apple Developer ID + notarization** sağlandığında isteğe bağlı, ücretsiz bir **merkezi katalog / Hub uygulaması** (abonelik zorunluluğu olmadan ücretsiz ve tek seferlik ücretli araçları destekleyen) devreye alınabilir. **`"MacKit"`** adı piyasadaki mevcut çakışmalar nedeniyle yalnızca geçici çalışma adı olarak kullanılır; nihai çatı marka daha sonraki bir aşamada belirlenecektir.
- Bu manifesto hem `ygercan/homebrew-tap/MANIFESTO.md` dosyasında hem de **`ygercan-mac-standards`** kişisel Antigravity skill'inde yaşar.

---

## Bölüm 7 — İkonografi Standardı *(İleride Netleştirilecek)*

- Uygulama ikonları şimdilik esnek bırakılmıştır. İleride `macOS 26+` **Default / Dark / Tinted (Mono)** görünümleri ve Icon Composer uyumluluğu ayrıca kararlaştırılacaktır.

---

## Yeni `Mac*` Aracı Başlatma Kontrol Listesi

- [ ] **İsimlendirme:** `Mac*` adı GitHub, App Store ve web'de çakışmasız doğrulandı; Bundle ID `com.ygercan.mac<name>`, MIT lisansı, public repo.
- [ ] **Platform & Derleme:** Minimum `macOS 15.0 (Sequoia)`, CI runner `macos-26` (Xcode 26+ SDK); varsayılan Universal Binary (Apple Silicon'a özel donanım hariç).
- [ ] **Tasarım:** `#available(macOS 26.0, *)` Liquid Glass (`glassEffect` / `ConcentricRectangle`) + `macOS 15` `.ultraThinMaterial` / `.continuous` fallback; hibrit vurgu rengi; Light/Dark/Clear/Tinted ve erişilebilirlik uyumu; `SF Pro` + `.monospacedDigit()` + tek renkli `SF Symbols`.
- [ ] **UX:** Hibrit menü çubuğu düzeni (basit -> klasik menü, ayarlı -> `280–300pt` popover kart); Ayarlar penceresi: `NavigationSplitView` sol kategori sidebar'ı + sağ `.formStyle(.grouped)` detay (üstte sekme yok); onboarding'de isteğe bağlı `Launch at Login` (varsayılan kapalı); `⌘,`, `⌘Q`, `Esc`; global kısayollarda >= 2 modifier + tuş.
- [ ] **Mimari & Test:** SwiftPM `<App>Core` (saf Swift) + `<App>` (`System/`, `Coordinator/`, `UI/`); sıfır 3. parti bağımlılık hedefi; CI'da zorunlu `swift test`.
- [ ] **Gizlilik & Güvenlik:** Sıfır telemetri; manuel `"Check for Updates…"` (`HEAD /releases/latest` + SemVer) + varsayılan kapalı haftalık otomatik kontrol; şeffaf TCC onboarding + *"Just updated?"* notu; fail-safe geri yükleme.
- [ ] **Yayın & Tap:** `ci.yml` + `release.yml` (`.dmg`, `.zip`, `.sha256` + `HOMEBREW_TAP_TOKEN` varsa otomatik tap güncellemesi); `ygercan/homebrew-tap` içinde `depends_on macos: :sequoia`, `livecheck`, `postflight_steps`, `zap`, gerekirse `unsigned_accessibility` ve katalog tablosu satırı.
- [ ] **Dil:** İngilizce UI, `README.md` ve sürüm notları (lokalizasyona hazır).

---

## Konuşma Notları Günlüğü (Karar Geçmişi)

- **2026-12-19 — `MacCleanLock` v1.0.0:** İlk `Mac*` referans uygulaması `ygercan/MacCleanLock` public reposunda oluşturuldu.
- **2026-12-19 — `Homebrew` ve Gatekeeper Standardı:** `ygercan/homebrew-tap` üzerinde Homebrew 6/7 uyumlu `postflight_steps`, `livecheck` ve symbol `depends_on macos:` standardı doğrulandı (`MacCleanLock` + `MacFold`, sıfır uyarı).
- **2026-12-19 — `MacCleanLock` v1.0.1:** API limitsiz `HEAD /releases/latest` güncelleme kontrolü eklendi ve gerçek MacBook'ta doğrulandı.
- **2026-12-19 — Manifesto v1.0 Kesinleşti (Bölüm 1–6):** Liquid Glass + `macOS 15+` / `macos-26` SDK, hibrit renk & menü çubuğu düzeni, onboarding `Launch at Login`, şablondan başlayıp 3+ araçta `MacKit`'e geçiş, sıfır 3. parti bağımlılık + CI `swift test`, varsayılan sıfır arka plan ağı + opt-in haftalık `HEAD` kontrolü, Universal Binary (gerektiğinde `arm64`-only), `HOMEBREW_TAP_TOKEN` otomatik tap güncellemesi ve İngilizce ana dil standartları kilitlendi. İkon standardı (Bölüm 7) şimdilik esnek bırakıldı.
- **2026-12-19 — Manifesto v1.1 (Sidebar Ayarlar & Ürün Ailesi Yol Haritası):** Ayarlar pencereleri için üstte sekmeli veya tek sütun uzun form yerine macOS Sistem Ayarları tarzı **sol kategori sidebar'ı (`NavigationSplitView`) + sağ `.formStyle(.grouped)` detay** standardı eklendi; bağımsız uygulamalar + ileride (3–4+ olgun araç ve Developer ID sonrası) ücretsiz merkezi Hub / esnek (ücretsiz veya tek seferlik) vizyonu ve `"MacKit"` adının piyasadaki çakışmalar nedeniyle geçici çalışma adı olduğu kaydedildi.
