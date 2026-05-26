# LINGER — Build Specification

> iOS native habit/finance hybrid app. "Almadan önce bir gece düşün."
> Bu doküman Claude Code için bir build spec'idir. Adım adım, sıralı şekilde uygulanır.
> Karar gerektiren yerlerde varsayılan seçim yapılmıştır; bir değişiklik gerekirse açıkça belirtilir.

---

## 0. NASIL OKUNUR

- **Build Order** bölümünden başla. Her fazı sırayla tamamla.
- Bir fazı bitirmeden bir sonrakine geçme.
- Her fazın sonunda kullanıcıya rapor ver, kullanıcı onaylayana kadar devam etme.
- Kod örnekleri **referans**'tır, birebir kopyalamak zorunda değilsin. Davranışın doğruluğuna odaklan.
- Tüm UI metinleri **String Catalog** üzerinden gider, hardcoded string yok.

---

## 1. PROJE GENEL TANIMI

### 1.1 Ürün
Kullanıcı bir şey satın almak istediğinde uygulamaya kaydeder. Uygulama 24 saat sonra hatırlatır. Kullanıcı hâlâ istiyorsa satın alır, vazgeçtiyse o tutar "düşünerek biriktirdiği para" sayacına eklenir. Amaç: dürtüsel satın almayı azaltmak, soğuma süresi (cooling-off period) prensibini ürünleştirmek.

### 1.2 Hedef Kitle
25-45 yaş, online alışveriş yapan, "fazla harcıyorum" hissi duyan, self-improvement app'leri kullanan kullanıcılar. Birincil pazarlar: ABD, Almanya, İngiltere, Türkiye.

### 1.3 Tek Cümle Pitch
"Bir gece düşün — Linger, almadan önce bekletir."

### 1.4 Anahtar Felsefe
- Suçlayıcı değil. ("Yine alışveriş yapıyorsun" ❌ / "Bir gece düşün" ✅)
- Oyunsal değil. (Streak emoji, kutlama animasyonu, dragon, alev — yok)
- Bilgilendirici. (Sayılar var ama bağırmıyor)
- Minimal. (Bir ekranda en fazla bir karar)

---

## 2. BRAND & DESIGN SYSTEM

### 2.1 İsim ve Bundle
- **App adı:** Linger
- **Bundle ID:** `com.[geliştirici].linger` (kullanıcı domain'i ile değiştirilecek)
- **Display name:** "Linger"
- **Subtitle (App Store):** "Bir gece düşün" / "Sleep on it" / lokalize karşılıkları

### 2.2 Renk Sistemi

Renkler **Asset Catalog**'da tanımlanır (Light + Dark variant'larıyla). Kodda hardcoded hex YOK.

| Token | Light | Dark | Kullanım |
|---|---|---|---|
| `BackgroundPrimary` | `#FAF7F2` (off-white, krem) | `#1A1A1C` (saf siyah değil) | Ana arka plan |
| `BackgroundSecondary` | `#F2EEE7` | `#242427` | Kart, sheet zemini |
| `Accent` | `#3A5A78` (derin deniz mavisi) | `#5C82A6` (light'tan biraz açık) | Buton, vurgu, sayaç |
| `TextPrimary` | `#1F2933` | `#EDEDEF` | Başlık, body |
| `TextSecondary` | `#5C6470` | `#A0A6B0` | Tarih, açıklama |
| `TextTertiary` | `#9099A3` | `#6E7480` | Placeholder, disabled |
| `Divider` | `#E5DFD6` | `#2E2E32` | İnce çizgiler |
| `Success` | `#5F8A6B` (yumuşak yeşil, sadece "biriktirildi" göstergesi için) | `#7AAB87` | Vazgeçildi onayı |
| `Destructive` | `#9F5A56` (kırmızı değil, biraz daha solmuş) | `#C28883` | Silme onayı |

**Renk kuralları:**
- Asla saf beyaz `#FFFFFF` veya saf siyah `#000000` kullanma.
- Accent rengi ekranda en fazla **bir** noktada vurgulu kullanılır.
- Success ve Destructive sadece confirmation flow'larında. Ana akışta accent + textPrimary yeterli.

### 2.3 Tipografi

SF Pro (system font) kullanılır. Custom font yok.

| Style | Size | Weight | Line height | Kullanım |
|---|---|---|---|---|
| `LargeTitle` | 34pt | Regular | 41pt | Ana ekran başlığı, "Düşünerek biriktirdiğin" |
| `Title` | 28pt | Regular | 34pt | Sheet başlığı, paywall başlığı |
| `Headline` | 20pt | Medium | 25pt | Liste itemı başlığı |
| `Body` | 17pt | Regular | 22pt | Ana metin |
| `Callout` | 16pt | Regular | 21pt | Açıklama, ikincil metin |
| `Subhead` | 15pt | Regular | 20pt | Tarih, meta bilgi |
| `Caption` | 13pt | Regular | 18pt | Footer, küçük not |

**Tipografi kuralları:**
- Bold neredeyse hiç kullanılmaz. Sadece para tutarında (örn. "1.200 TL").
- Italic yok.
- Tüm font boyutları **Dynamic Type** ile uyumlu olmalı. Asla `.font(.system(size: 17))` değil, `.font(.body)` veya custom token kullan.

### 2.4 Spacing Sistemi

```swift
enum Spacing {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 16
    static let lg: CGFloat = 24
    static let xl: CGFloat = 32
    static let xxl: CGFloat = 48
}
```

Ekranlarda **horizontal padding** = `Spacing.lg` (24pt) standart. Mobil değil de tablet için adaptive olabilir.

### 2.5 Bileşen Stili

- **Köşe yuvarlama:** kartlar 16pt, butonlar 12pt, sheet'ler 24pt (üst köşeler).
- **Gölge:** YOK. Hierarchy `BackgroundSecondary` üzerinden kurulur, shadow ile değil.
- **Border:** sadece divider (`Divider` rengi, 0.5pt).
- **İkonlar:** sadece **SF Symbols**. Stroke ağırlığı `.medium`, default boyut 17pt (body ile aynı).
- **Animasyon:** `.easeInOut(duration: 0.25)` standart. Spring animasyon sadece "bir kararın onaylandığı" anlarda.
- **Haptics:** vazgeçme onayında `.success`, satın alma onayında `.light` (rigid değil). Diğer dokunuşlarda haptic yok.

### 2.6 Mikro Yazım (Voice & Tone)

Tüm metinler aşağıdaki tonda:

**Doğru ✅**
- "Henüz erteleme yok."
- "Ne almak istiyorsun?"
- "Dün düşünmek istediğin şey hazır."
- "Bir gün daha kazandın."
- "Bu ay düşünerek biriktirdiğin"

**Yanlış ❌**
- "Hadi başlayalım! 🎉"
- "Aman tanrım, bu kadar mı biriktirdin?!"
- "Tebrikler, harikasın!"
- "Streak'in: 12 🔥"
- "Bir alışveriş daha engelledin!"

Kural: hiçbir mikro yazımda **emoji yok**, **ünlem yok** (cümle bitişinde), **ikinci tekil emir kipi yumuşak** ("Düşün" değil "Bir gece düşün").

---

## 3. TECH STACK

| Katman | Teknoloji |
|---|---|
| Dil | Swift 5.10+ |
| UI Framework | SwiftUI (iOS 17+) |
| State | `@Observable` (iOS 17 macro) |
| Persistence | SwiftData |
| Cloud Sync | CloudKit (SwiftData ile) — opsiyonel premium feature |
| Notifications | UserNotifications framework |
| IAP | StoreKit 2 |
| Widgets | WidgetKit |
| Min iOS | 17.0 |
| Targets | iPhone, iPad (universal). Apple Watch ve Mac şimdilik YOK. |

**Üçüncü parti kütüphane:** sıfır. Tüm framework'ler Apple native.

---

## 4. PROJECT STRUCTURE

```
Linger/
├── App/
│   ├── LingerApp.swift                 // @main
│   └── AppDelegate.swift               // Notification handler
├── Models/
│   ├── PurchaseIntent.swift            // SwiftData model
│   ├── Category.swift                  // Enum
│   └── Decision.swift                  // Enum
├── Views/
│   ├── Home/
│   │   ├── HomeView.swift
│   │   ├── IntentRowView.swift
│   │   ├── EmptyStateView.swift
│   │   └── HeaderView.swift            // "Düşünerek biriktirdiğin" sayaç
│   ├── AddIntent/
│   │   ├── AddIntentSheet.swift
│   │   └── CategoryPicker.swift
│   ├── Decision/
│   │   ├── DecisionView.swift          // Notification'dan açılır
│   │   └── DecisionResultView.swift    // "Bir gün daha kazandın"
│   ├── Stats/
│   │   ├── StatsView.swift
│   │   └── CategoryBreakdown.swift
│   ├── Settings/
│   │   ├── SettingsView.swift
│   │   ├── NotificationSettings.swift
│   │   ├── ICloudSyncToggle.swift
│   │   └── AboutView.swift
│   ├── Onboarding/
│   │   ├── OnboardingView.swift        // 3 sayfa container
│   │   ├── OnboardingPage1.swift
│   │   ├── OnboardingPage2.swift
│   │   └── OnboardingPage3.swift
│   ├── Paywall/
│   │   ├── PaywallView.swift
│   │   └── PaywallFeatureRow.swift
│   └── Components/
│       ├── LingerButton.swift          // Primary/secondary button
│       ├── LingerCard.swift
│       ├── LingerTextField.swift
│       └── LingerStepper.swift
├── Services/
│   ├── NotificationService.swift       // Schedule, cancel, handle actions
│   ├── StoreService.swift              // StoreKit 2 wrapper
│   ├── ICloudService.swift             // Sync state
│   └── HapticsService.swift
├── Extensions/
│   ├── Date+Linger.swift               // Helpers (24sa sonra, dün, vs.)
│   ├── Double+Currency.swift           // Lokalize para formatı
│   └── Color+Tokens.swift
├── Resources/
│   ├── Assets.xcassets                 // Colors + AppIcon
│   ├── Localizable.xcstrings           // String Catalog (tek dosya, 14 dil)
│   └── InfoPlist.xcstrings             // Plist string'leri için
├── Widget/
│   ├── LingerWidget.swift
│   └── LingerWidgetBundle.swift
└── Tests/
    ├── ModelTests.swift
    └── NotificationTests.swift
```

Klasör isimleri **fonksiyonel** (Home, Stats), MVVM tipi değil. Her ekran kendi klasöründe view + sub-components ile durur.

---

## 5. DATA MODELS

### 5.1 PurchaseIntent (SwiftData)

```swift
import SwiftData
import Foundation

@Model
final class PurchaseIntent {
    @Attribute(.unique) var id: UUID
    var itemName: String
    var amount: Double
    var currencyCode: String          // "TRY", "USD", vs. — kullanıcının region'ından alınır
    var category: String?              // Category enum raw value
    var note: String?
    var imageData: Data?               // Ekran görüntüsü, max 500KB compressed
    var createdAt: Date
    var decisionDate: Date             // createdAt + 24 hours (kullanıcı ayarına göre değişebilir)
    var decision: String?              // Decision enum raw value, nil = pending
    var decidedAt: Date?

    init(itemName: String, amount: Double, currencyCode: String, category: String? = nil, note: String? = nil, imageData: Data? = nil, waitHours: Int = 24) {
        self.id = UUID()
        self.itemName = itemName
        self.amount = amount
        self.currencyCode = currencyCode
        self.category = category
        self.note = note
        self.imageData = imageData
        self.createdAt = Date()
        self.decisionDate = Date().addingTimeInterval(TimeInterval(waitHours * 3600))
    }
}
```

### 5.2 Decision Enum

```swift
enum Decision: String, Codable {
    case bought       // Kullanıcı yine de aldı
    case skipped      // Vazgeçti, para biriktirildi
    case expired      // 7 gün geçti karar vermedi (auto-skip)
}
```

### 5.3 Category Enum

```swift
enum Category: String, CaseIterable, Codable {
    case clothing      // Kıyafet
    case electronics   // Elektronik
    case home          // Ev/dekor
    case food          // Yemek/içecek
    case entertainment // Eğlence (kitap, oyun, abonelik)
    case beauty        // Bakım/kozmetik
    case other         // Diğer

    var symbolName: String {
        switch self {
        case .clothing: return "tshirt"
        case .electronics: return "laptopcomputer"
        case .home: return "house"
        case .food: return "fork.knife"
        case .entertainment: return "play.rectangle"
        case .beauty: return "sparkles"
        case .other: return "square.grid.2x2"
        }
    }

    var localizationKey: String {
        "category_\(rawValue)"
    }
}
```

---

## 6. SCREENS

Her ekranın amacı, içeriği, etkileşimi, edge case'i tanımlanır. Tasarım `Spacing` ve `Color` token'larına uyar.

### 6.1 Onboarding (3 sayfa)

**Tetikleyici:** İlk açılışta, `@AppStorage("hasCompletedOnboarding") = false` ise.

**Sayfa 1 — Konsept**
- Üstte SF Symbol: `clock.badge.checkmark` (Accent renkte, 60pt)
- Başlık: "Bir gece düşün"
- Body: "Almak istediğin bir şey olunca buraya kaydet. Linger sana 24 saat sonra hatırlatır."

**Sayfa 2 — Karar**
- Üstte SF Symbol: `arrow.triangle.branch`
- Başlık: "Hâlâ istiyor musun?"
- Body: "Hatırlatma geldiğinde iki seçenek var: 'Aldım' veya 'Vazgeçtim'. Karar senin."

**Sayfa 3 — Birikim**
- Üstte SF Symbol: `tray.full`
- Başlık: "Düşünerek biriktir"
- Body: "Vazgeçtiğin her şey, biriktirdiğin paraya eklenir. Burası bir cüzdan değil — bir aynadır."
- Alt: "Başla" butonu (LingerButton primary, full width)

**Navigasyon:** Yatay sayfa indikatörü (Page TabView dot'ları). Geri tuşu yok, sadece ileri. Son sayfada "Başla" tıklanınca `hasCompletedOnboarding = true` ve `HomeView`'a geçiş.

**Bildirim izni:** Onboarding sırasında **istenmez**. İlk intent eklendikten sonra istenir (UX kuralı: izin isteme, kullanıcı value gördükten sonra).

### 6.2 HomeView

**Layout:**
```
┌─────────────────────────────────┐
│ Linger          ⚙️              │ ← Header (settings ikonu sağda)
├─────────────────────────────────┤
│                                 │
│  Bu ay düşünerek                │ ← Subhead, TextSecondary
│  biriktirdiğin                  │
│                                 │
│  4.300 TL                       │ ← LargeTitle, Accent rengi
│                                 │
│  ───────────────────────────    │ ← Divider
│                                 │
│  BEKLEMEDE                      │ ← Caption, TextTertiary, uppercased
│                                 │
│  ┌───────────────────────────┐  │
│  │ 👕 Spor ayakkabı          │  │ ← IntentRowView
│  │ 1.200 TL  •  2 saat sonra │  │
│  └───────────────────────────┘  │
│                                 │
│  ┌───────────────────────────┐  │
│  │ 💻 Mekanik klavye         │  │
│  │ 3.400 TL  •  yarın 14:30  │  │
│  └───────────────────────────┘  │
│                                 │
│                                 │
│             +                   │ ← Floating Action Button
└─────────────────────────────────┘
```

**Davranış:**
- Liste tarihe göre sıralanır (en yakında karar verilecek üstte).
- Karara verilmiş (decision != nil) intent'ler listede gösterilmez, **StatsView**'da görünür.
- 7 gün geçmiş hâlâ karar verilmemişse `decision = .expired` olarak işaretlenir, `skipped` gibi davranılır (haftalık background task).
- Boş state: ortada "Henüz erteleme yok." + altında "İlk şeyini ekle" yazısı, FAB hâlâ görünür.
- FAB tıklanınca `AddIntentSheet` sheet olarak açılır.

**Header sayacı:**
- "Bu ay" varsayılan. Ayarlardan "Tüm zamanlar" / "Bu yıl" değiştirilebilir.
- Sayı `BoldWeight` ile, `currencyCode` kullanıcının region'ından (`Locale.current.currency?.identifier`).

### 6.3 AddIntentSheet

**Açılış:** FAB veya widget tap.

**Layout:**
```
┌─────────────────────────────────┐
│ İptal          Yeni     Ekle    │ ← Top bar
├─────────────────────────────────┤
│                                 │
│ Ne almak istiyorsun?            │ ← Title
│ ┌─────────────────────────────┐ │
│ │                             │ │ ← TextField
│ └─────────────────────────────┘ │
│                                 │
│ Tutar                           │
│ ┌─────────────────────────────┐ │
│ │ 0 TL                        │ │ ← Currency field
│ └─────────────────────────────┘ │
│                                 │
│ Kategori (opsiyonel)            │
│ [👕] [💻] [🏠] [🍔] [▶] [✨] [⬜] │ ← Horizontal SF Symbol picker
│                                 │
│ Not (opsiyonel)                 │
│ ┌─────────────────────────────┐ │
│ │                             │ │ ← Multi-line text
│ └─────────────────────────────┘ │
│                                 │
│ Bekleme süresi: 24 saat         │ ← Premium ise stepper, free ise sabit
│                                 │
└─────────────────────────────────┘
```

**Validasyon:**
- `itemName` boş olamaz, max 80 karakter.
- `amount` > 0 olmalı.
- `note` max 280 karakter.
- "Ekle" butonu sadece valid state'te aktif.

**Free tier kontrolü:** Eğer bu ay 5+ intent eklenmişse, "Ekle"ye basılınca `PaywallView` açılır (sheet üstüne sheet, fullscreenCover).

**Ekleme sonrası:**
- Sheet kapanır
- Bildirim planlanır (24 saat sonra için)
- İlk intent ise → bildirim izni iste
- Haptic: `.light`

### 6.4 DecisionView

**Açılış yolları:**
1. Bildirim üzerinden gelirken
2. HomeView'da liste itemına tıklayınca

**Layout:**
```
┌─────────────────────────────────┐
│ ← Geri                          │
├─────────────────────────────────┤
│                                 │
│  Spor ayakkabı                  │ ← Title
│  1.200 TL                       │ ← LargeTitle, accent
│                                 │
│  [resim varsa]                  │ ← Optional image
│                                 │
│  Dün 14:32'de ekledin           │ ← Subhead, TextSecondary
│  Kategori: Kıyafet              │
│                                 │
│  Not:                           │ ← varsa
│  "Spor salonu için lazım"       │
│                                 │
│                                 │
│  ┌──────────────────────────┐   │
│  │       Aldım              │   │ ← LingerButton secondary
│  └──────────────────────────┘   │
│                                 │
│  ┌──────────────────────────┐   │
│  │       Vazgeçtim          │   │ ← LingerButton primary (accent)
│  └──────────────────────────┘   │
│                                 │
└─────────────────────────────────┘
```

**Davranış:**
- "Aldım" → `decision = .bought`, "Bu ayki biriktirdiğin"e eklenmez, modal kapanır.
- "Vazgeçtim" → `decision = .skipped`, `DecisionResultView` açılır (full screen overlay).

**DecisionResultView (2 saniyelik geçiş):**
- Tam ekran `BackgroundPrimary`
- Ortada SF Symbol `checkmark` (Success rengi, 80pt)
- Altında: "Bir gün daha kazandın."
- Altında: "1.200 TL düşünerek biriktirdin"
- 2.5 saniye sonra otomatik HomeView'a döner
- Haptic: `.success`

### 6.5 StatsView

**Tetikleyici:** Settings'ten veya HomeView header'ından "Detay" tıklanınca.

**Bölümler:**
1. **Sayaç:** "Tüm zamanlar / Bu yıl / Bu ay / Bu hafta" segment control
2. **Toplam biriktirilen:** büyük rakam, Accent
3. **Toplam vazgeçildi vs. alındı:** "12 vazgeçti, 4 alındı" — basit metin, grafik değil
4. **Kategori dağılımı:** liste, "Kıyafet: 2.400 TL" (en çoktan aza)
5. **Geçmiş listesi:** kararlanmış tüm intent'ler, tarihe göre

**Grafik kuralı:** Hiç grafik yok. Sadece sayılar ve liste. Sebep: ton sakin kalsın, ayrıca grafikler emek alır. v2'de eklenir.

### 6.6 SettingsView

```
Bildirimler
  - Hatırlatma zamanı: [24 saat / 48 saat / 72 saat]  (premium)
  - Sessiz saatler: [22:00 - 08:00] toggle

iCloud
  - Senkronizasyon: ○ Açık (premium)

Premium
  - Premium üye değilsen: "Premium'a yükselt" (paywall'a gider)
  - Premium ise: "Premium üyesin ✓"

Görünüm
  - Tema: [Sistem / Açık / Koyu]
  - Para birimi: [Otomatik / TRY / USD / EUR / ...]

Veri
  - Tüm verileri sil (confirmation alert ile)
  - Verilerimi dışa aktar (CSV)

Hakkında
  - Versiyon: 1.0.0
  - Linger nedir? (AboutView'a gider)
  - Gizlilik politikası (web link)
  - Kullanım koşulları (web link)
  - Bize yaz (mailto)
```

### 6.7 PaywallView

**Tetikleyici:**
1. Ücretsiz kullanıcı ayda 5+ intent eklemeye çalışınca
2. Settings > Premium'a yükselt
3. Premium-only feature'a (esnek süre, iCloud sync) erişmeye çalışınca

**Layout:**
```
┌─────────────────────────────────┐
│ ✕                               │ ← Üst sağda kapat
├─────────────────────────────────┤
│                                 │
│      [Linger ikonu]             │
│                                 │
│   Linger Premium                │ ← Title
│                                 │
│   Sınırsız düşünme              │ ← Subhead
│                                 │
│  ✓ Sınırsız erteleme            │ ← Feature row
│  ✓ Esnek bekleme süreleri       │
│  ✓ iCloud senkronizasyon        │
│  ✓ Detaylı istatistikler        │
│  ✓ Tüm gelecek özellikler       │
│                                 │
│  ┌───────────────────────────┐  │
│  │  Tek seferlik              │  │
│  │  9,99 USD                  │  │ ← Lokalize fiyat
│  │  Hayat boyu erişim         │  │
│  └───────────────────────────┘  │
│                                 │
│  Satın aldıklarımı geri yükle   │ ← Text button
│                                 │
│  Gizlilik · Şartlar             │
│                                 │
└─────────────────────────────────┘
```

**Davranış:**
- Tek bir tier: "Lifetime". Abonelik YOK (kullanıcı için daha sevimli, App Store onayı daha kolay).
- Satın alma sonrası: `StoreService`'te flag, UI immediate update, haptic `.success`.
- Restore: existing purchase check.

---

## 7. NOTIFICATIONS SYSTEM

### 7.1 İzin Akışı

```swift
// İlk intent ekleme sonrası:
let center = UNUserNotificationCenter.current()
let granted = try await center.requestAuthorization(options: [.alert, .sound, .badge])
```

Kullanıcı reddederse:
- Settings'te "Bildirimleri aç" yönlendirmesi göster
- Intent'ler hâlâ kaydedilir, sadece bildirim gelmez
- HomeView'da uyarı banner'ı: "Bildirimler kapalı. Hatırlatmaları açmak için ayarlara git."

### 7.2 Notification Scheduling

```swift
func scheduleReminder(for intent: PurchaseIntent) {
    let content = UNMutableNotificationContent()
    content.title = String(localized: "notification_title")  // "Dün düşünmek istediğin şey hazır."
    content.body = "\(intent.itemName) — \(intent.amount.formatted(.currency(code: intent.currencyCode)))"
    content.sound = .default
    content.userInfo = ["intentID": intent.id.uuidString]
    content.categoryIdentifier = "INTENT_DECISION"

    let trigger = UNCalendarNotificationTrigger(
        dateMatching: Calendar.current.dateComponents([.year, .month, .day, .hour, .minute], from: intent.decisionDate),
        repeats: false
    )

    let request = UNNotificationRequest(identifier: intent.id.uuidString, content: content, trigger: trigger)
    UNUserNotificationCenter.current().add(request)
}
```

### 7.3 Notification Actions (Rich Notification)

```swift
let boughtAction = UNNotificationAction(
    identifier: "BOUGHT",
    title: String(localized: "action_bought"),     // "Aldım"
    options: []
)
let skippedAction = UNNotificationAction(
    identifier: "SKIPPED",
    title: String(localized: "action_skipped"),    // "Vazgeçtim"
    options: []
)
let category = UNNotificationCategory(
    identifier: "INTENT_DECISION",
    actions: [boughtAction, skippedAction],
    intentIdentifiers: [],
    options: []
)
UNUserNotificationCenter.current().setNotificationCategories([category])
```

### 7.4 Action Handler

`AppDelegate.userNotificationCenter(_:didReceive:withCompletionHandler:)` içinde:
- `INTENT_DECISION` action geldiyse → ilgili intent'i bul, `decision`'ı güncelle
- "SKIPPED" ise haptic `.success`
- App açılırsa `DecisionResultView`'ı göster

### 7.5 Sessiz Saatler

Settings'te `quietHoursStart` ve `quietHoursEnd` saklanır. Bildirim planlanırken bu pencere içine düşüyorsa, pencerenin bitişine atılır.

---

## 8. LOCALIZATION

### 8.1 Hedef Diller (14 adet, lansman)

| Kod | Dil | Pazar |
|---|---|---|
| `en` | İngilizce | Global default |
| `tr` | Türkçe | Türkiye |
| `de` | Almanca | DACH |
| `fr` | Fransızca | Fransa, Kanada Quebec |
| `es` | İspanyolca | İspanya + LatAm |
| `it` | İtalyanca | İtalya |
| `pt-BR` | Brezilya Portekizcesi | Brezilya |
| `ja` | Japonca | Japonya |
| `ko` | Korece | Güney Kore |
| `zh-Hans` | Basitleştirilmiş Çince | (App Store China YOK ama dünya genelinde Çinceli kullanıcılar var) |
| `ar` | Arapça | UAE, Suudi |
| `ru` | Rusça | Rusya, CIS |
| `pl` | Lehçe | Polonya |
| `nl` | Hollandaca | Hollanda, Belçika |

### 8.2 String Catalog (Localizable.xcstrings)

Tüm string'ler tek `.xcstrings` dosyasında. Format Apple'ın native JSON yapısı.

**Key naming convention:**
- Ekran prefix'i ile başlar: `home_*`, `add_*`, `decision_*`, `stats_*`, `settings_*`, `onboarding_*`, `paywall_*`, `notification_*`, `category_*`
- Plural rule'ları olan key'ler için `*_count` suffix'i

**Örnek key listesi (eksik değil, başlangıç):**
```
home_title                    "Linger"
home_saved_this_month          "Bu ay düşünerek biriktirdiğin"
home_pending_section           "Beklemede"
home_empty_title               "Henüz erteleme yok."
home_empty_subtitle            "İlk şeyini ekle"
home_time_hours_remaining      "%d saat sonra"
home_time_tomorrow_at          "yarın %@"

add_title                      "Yeni"
add_question                   "Ne almak istiyorsun?"
add_amount_label               "Tutar"
add_category_label             "Kategori (opsiyonel)"
add_note_label                 "Not (opsiyonel)"
add_wait_duration              "Bekleme süresi"
add_cancel                     "İptal"
add_submit                     "Ekle"

decision_added_yesterday       "Dün %@'de ekledin"
decision_note_label            "Not:"
decision_bought_button         "Aldım"
decision_skipped_button        "Vazgeçtim"
decision_result_title          "Bir gün daha kazandın."
decision_result_amount         "%@ düşünerek biriktirdin"

stats_section_all_time         "Tüm zamanlar"
stats_section_this_year        "Bu yıl"
stats_section_this_month       "Bu ay"
stats_section_this_week        "Bu hafta"
stats_total_saved              "Toplam biriktirilen"
stats_decisions_summary        "%d vazgeçti, %d alındı"
stats_categories_title         "Kategorilere göre"

settings_notifications         "Bildirimler"
settings_wait_duration         "Hatırlatma zamanı"
settings_quiet_hours           "Sessiz saatler"
settings_icloud                "iCloud"
settings_icloud_sync           "Senkronizasyon"
settings_premium               "Premium"
settings_upgrade               "Premium'a yükselt"
settings_premium_active        "Premium üyesin"
settings_appearance            "Görünüm"
settings_theme                 "Tema"
settings_currency              "Para birimi"
settings_data                  "Veri"
settings_delete_all            "Tüm verileri sil"
settings_export                "Verilerimi dışa aktar"
settings_about                 "Hakkında"

onboarding_page1_title         "Bir gece düşün"
onboarding_page1_body          "Almak istediğin bir şey olunca buraya kaydet. Linger sana 24 saat sonra hatırlatır."
onboarding_page2_title         "Hâlâ istiyor musun?"
onboarding_page2_body          "Hatırlatma geldiğinde iki seçenek var: 'Aldım' veya 'Vazgeçtim'. Karar senin."
onboarding_page3_title         "Düşünerek biriktir"
onboarding_page3_body          "Vazgeçtiğin her şey, biriktirdiğin paraya eklenir. Burası bir cüzdan değil — bir aynadır."
onboarding_start_button        "Başla"

paywall_title                  "Linger Premium"
paywall_subtitle               "Sınırsız düşünme"
paywall_feature_unlimited      "Sınırsız erteleme"
paywall_feature_flexible       "Esnek bekleme süreleri"
paywall_feature_icloud         "iCloud senkronizasyon"
paywall_feature_stats          "Detaylı istatistikler"
paywall_feature_future         "Tüm gelecek özellikler"
paywall_purchase_button        "Hayat boyu erişim"
paywall_restore                "Satın aldıklarımı geri yükle"

notification_title             "Dün düşünmek istediğin şey hazır."
action_bought                  "Aldım"
action_skipped                 "Vazgeçtim"

category_clothing              "Kıyafet"
category_electronics           "Elektronik"
category_home                  "Ev"
category_food                  "Yemek"
category_entertainment         "Eğlence"
category_beauty                "Bakım"
category_other                 "Diğer"
```

### 8.3 Çeviri Stratejisi

**Faz 1 (Claude Code'un sorumluluğu):**
- İngilizce + Türkçeyi spec'teki metinlerden direkt al
- Diğer 12 dili LLM çevirisi ile doldur — `String Catalog` ekran üzerinden hızlı eklenebilir veya .xcstrings dosyasını direkt edit edebilir
- Çeviri rehberi: ton **sakin/zen**, asla emoji eklenmez, asla ünlem işareti eklenmez, ikinci tekil emir kipi yumuşak

**Faz 2 (lansman öncesi insan kontrolü):**
- Kullanıcı (geliştirici) lansman öncesi Almanca, Fransızca, Japonca metinleri anadili konuşur birine kontrol ettirir (Fiverr/Upwork, key başı 25-50 USD)

### 8.4 Para Birimi ve Tarih

```swift
extension Double {
    func formatted(currency: String) -> String {
        return self.formatted(.currency(code: currency))
    }
}
```

Kullanıcının region'ı `Locale.current.currency?.identifier` ile alınır. Settings'te override edilebilir.

Tarih formatları için `.formatted(date: .abbreviated, time: .shortened)` standart. RTL diller (Arapça) için SwiftUI otomatik flipper.

---

## 9. STOREKIT 2 IMPLEMENTATION

### 9.1 Product Configuration

**App Store Connect'te ürün:**
- Product ID: `com.[domain].linger.premium.lifetime`
- Type: Non-Consumable
- Reference Name: "Linger Premium Lifetime"
- Price tier: Tier 10 (~$9.99 USD, Türkiye için ~199 TL otomatik hesaplanır)

### 9.2 StoreService

```swift
@Observable
final class StoreService {
    static let shared = StoreService()
    var isPremium: Bool = false
    private(set) var products: [Product] = []

    private let productIDs = ["com.[domain].linger.premium.lifetime"]

    func loadProducts() async throws {
        products = try await Product.products(for: productIDs)
    }

    func purchase(_ product: Product) async throws -> Bool {
        let result = try await product.purchase()
        switch result {
        case .success(let verification):
            switch verification {
            case .verified(let transaction):
                await transaction.finish()
                isPremium = true
                return true
            case .unverified:
                return false
            }
        case .userCancelled, .pending:
            return false
        @unknown default:
            return false
        }
    }

    func restore() async throws {
        try await AppStore.sync()
        await checkEntitlements()
    }

    func checkEntitlements() async {
        for await result in Transaction.currentEntitlements {
            if case .verified(let transaction) = result,
               productIDs.contains(transaction.productID) {
                isPremium = true
                return
            }
        }
        isPremium = false
    }
}
```

App açılışında `checkEntitlements()` çağrılır.

### 9.3 Premium Gating

Kontrol edilecek yerler:
- `AddIntentSheet.submit()` → bu ay ekleme sayısı 5'ten büyükse paywall
- Settings'te wait duration stepper → premium değilse disabled + "Premium gerekli" badge
- Settings'te iCloud toggle → premium değilse disabled

---

## 10. ICLOUD SYNC (Premium)

SwiftData + CloudKit entegrasyonu:

```swift
let modelConfiguration = ModelConfiguration(
    schema: schema,
    isStoredInMemoryOnly: false,
    cloudKitDatabase: storeService.isPremium ? .automatic : .none
)
```

Sync premium toggle'a bağlı. Container ID: `iCloud.com.[domain].linger`.

App Store Connect + Apple Developer'da CloudKit container manuel oluşturulmalı.

---

## 11. WIDGET

**Tip:** Small + Medium widget.

**Small widget içeriği:**
- Üstte küçük: "Bu ay biriktirdiğin"
- Ortada büyük: tutar (Accent renkte)

**Medium widget içeriği:**
- Sol tarafta: small ile aynı (tutar)
- Sağ tarafta: en yakın bekleyen 2 intent (item adı + saat)
- Tap → app'e deep link

**Implementation:** WidgetKit + AppIntents. Background refresh: 30 dakikada bir.

---

## 12. APP ICON

Tasarım briefi (Claude Code dış kaynağa veremez, ama placeholder oluştursun):
- Background: `#3A5A78` (Accent rengi, accent rengiyle aynı)
- Foreground: minimal ay & yıldız ya da sade bir kum saati silüeti (off-white)
- Asla yazı yok, asla emoji benzeri yok
- Tüm size'lar (1024px master'dan generate)

**Geçici çözüm:** Claude Code SF Symbol kullanarak placeholder bir icon üretir, kullanıcı sonra Figma/Sketch ile gerçek icon yapar.

---

## 13. BUILD ORDER (FAZ FAZ)

Her faz bitince **dur ve kullanıcıya rapor ver**. Onay olmadan sonraki faza geçme.

### FAZ 0 — Setup (Day 1)
1. Xcode projesi oluştur (App template, SwiftUI, SwiftData, Swift Testing).
2. Bundle ID, display name, deployment target (iOS 17.0) ayarla.
3. Asset Catalog'a renk token'larını ekle (`BackgroundPrimary`, `Accent`, vs.).
4. Klasör yapısını (Section 4) oluştur — boş klasör ve placeholder Swift dosyaları.
5. Git init, ilk commit.
**Dur, kullanıcı kontrol etsin.**

### FAZ 1 — Design System & Components (Day 2)
1. `Color+Tokens.swift` extension'ları.
2. `Spacing` enum.
3. `LingerButton` (primary, secondary, destructive variant'lar).
4. `LingerCard`, `LingerTextField`, `LingerStepper`.
5. Bir test view'da hepsini render et.
**Dur, kullanıcı görsel review yapsın.**

### FAZ 2 — Data Layer (Day 3)
1. `PurchaseIntent` SwiftData model'i.
2. `Decision`, `Category` enum'ları.
3. ModelContainer setup in `LingerApp`.
4. `Date+Linger`, `Double+Currency` extension'ları.
5. Basit unit testleri.
**Dur.**

### FAZ 3 — Home + Add Flow (Day 4-5)
1. `HomeView` (empty state ve dolu state).
2. `HeaderView` (sayaç).
3. `IntentRowView`.
4. `AddIntentSheet` (full implementation).
5. Validation logic.
6. FAB → sheet → save → list update akışı.
**Dur, end-to-end test edilsin.**

### FAZ 4 — Notifications (Day 6-7)
1. `NotificationService` (permission, schedule, cancel).
2. Notification categories ve actions.
3. AppDelegate'te action handler.
4. Sessiz saatler logic'i.
5. Permission denied state UI.
**Dur, gerçek device'da test edilsin.**

### FAZ 5 — Decision Flow (Day 8)
1. `DecisionView`.
2. `DecisionResultView` (2.5sn animasyon).
3. Notification action'dan deep link.
4. Haptics integration.
**Dur.**

### FAZ 6 — Stats (Day 9)
1. `StatsView` (segment control, listeler).
2. `CategoryBreakdown`.
3. Empty state'ler.
**Dur.**

### FAZ 7 — Settings (Day 10)
1. `SettingsView` (tüm satırlar).
2. Theme switcher (system / light / dark).
3. Currency override.
4. Delete all data (with confirmation).
5. CSV export.
6. About view.
**Dur.**

### FAZ 8 — Onboarding (Day 11)
1. 3 sayfa OnboardingView.
2. PageTabView ile yatay scroll.
3. `@AppStorage("hasCompletedOnboarding")`.
4. App ilk açılışında trigger.
**Dur.**

### FAZ 9 — StoreKit & Paywall (Day 12-13)
1. `StoreService`.
2. `PaywallView`.
3. Gating logic (5 intent/month, premium-only features).
4. Restore flow.
5. App Store Connect product setup talimatı.
**Dur, sandbox testing.**

### FAZ 10 — iCloud Sync (Day 14)
1. CloudKit container kurulumu (talimat).
2. SwiftData + CloudKit configuration.
3. Settings'te toggle.
**Dur.**

### FAZ 11 — Widget (Day 15)
1. Widget target ekle.
2. Small + Medium widget.
3. Timeline provider.
4. Deep link handling.
**Dur.**

### FAZ 12 — Localization (Day 16-17)
1. Tüm string'leri String Catalog'a taşı.
2. İngilizce + Türkçeyi tamamla.
3. Diğer 12 dili LLM ile çevir, .xcstrings'e bas.
4. Currency, date formatları kontrol et (özellikle RTL = Arapça).
**Dur.**

### FAZ 13 — Polish (Day 18-19)
1. Tüm animasyon timing'leri review.
2. Haptics review.
3. Accessibility (VoiceOver label'ları, dynamic type test).
4. Dark mode kontrol her ekran için.
5. Edge case'ler (uzun item ismi, çok büyük tutar, vs.).
6. App Icon (placeholder veya kullanıcı sağlar).
**Dur.**

### FAZ 14 — App Store Connect (Day 20)
1. App Store Connect'te app oluştur.
2. Tüm metadata (description, keywords, screenshots) 4 ana dilde yaz (en, tr, de, fr) — diğer dillerde fallback.
3. Privacy questionnaire doldur.
4. Build upload (TestFlight).
5. Internal testing.
**Dur, manual review.**

### FAZ 15 — Submit (Day 21)
1. App Review'a gönder.
2. Reject riskine karşı: paywall'da "restore" görünür mü, "report" link'i var mı, IAP düzgün çalışıyor mu kontrol.

---

## 14. TESTING & QA

### 14.1 Unit Tests
- `PurchaseIntent` model: decision date hesaplaması, currency code default'u
- `Date+Linger` extensions
- `NotificationService` permission state

### 14.2 Manual Test Senaryoları
1. **Boş state akışı:** App ilk açılış → onboarding → home empty → add intent → notification permission → home dolu
2. **Decision akışı:** Add intent → 1 dakikalık bekleme süresiyle (test için) → notification gelsin → tap "Vazgeçtim" → DecisionResultView → home güncel sayaç
3. **Free → Premium gate:** 5 intent ekle → 6'da paywall → satın al → sınırsız
4. **Restore:** Premium satın al → app sil → tekrar kur → settings'ten restore → premium geri
5. **iCloud sync:** iki cihazda aynı Apple ID → bir tanesinde intent ekle → diğerinde görünmeli (premium)
6. **Localization:** Cihaz dilini değiştir → tüm 14 dilde açılış kontrol
7. **Dark mode:** Sistem temasını değiştir → tüm ekranlar düzgün

### 14.3 Edge Cases
- Çok uzun item ismi (>50 karakter) → multi-line truncation
- Çok büyük tutar (1 milyar+) → format düzgün
- 0.01 tutar → izin verilmeli
- Negatif tutar → input'ta engel
- 7 günden eski karar verilmemiş intent → auto-expire
- Kullanıcı uçak modundayken iCloud sync → graceful queue
- Bildirim izni reddedilmiş → app çalışmaya devam, sadece reminder olmaz

---

## 15. APP STORE CONNECT SETUP

### 15.1 App Information
- **Name:** Linger
- **Subtitle (her dil için):** "Sleep on it before you buy" / "Almadan önce bir gece düşün" / "Schlafe drüber, bevor du kaufst" / vs.
- **Primary Category:** Finance veya Lifestyle (test edilecek, finance daha doğru ama lifestyle daha az rekabetli)
- **Secondary Category:** Productivity

### 15.2 Keywords (İngilizce, 100 karakter)
```
impulse,buying,save,money,habit,wait,mindful,shopping,budget,spending,addiction,cooling
```

### 15.3 Description (İngilizce, başlangıç)
```
Linger helps you sleep on it before you buy.

Add things you want to buy. Linger waits 24 hours. When the time comes, you decide: did you actually want it, or was it a fleeting urge?

Every time you skip, the amount goes into your "thought-saved" counter. No charts. No streaks. No celebrations. Just a quiet mirror.

— Works completely on your device. No account, no sign-in.
— iCloud sync available with Premium.
— One-time purchase for Premium. No subscriptions.

Designed for people who want less, not more.
```

### 15.4 Screenshots
5 screenshot per device size. Her birinde:
1. Home screen (sayaç + 2-3 intent)
2. Add intent sheet
3. Decision view ("Vazgeçtim" odaklı)
4. Stats view
5. "Bir gün daha kazandın" sonuç ekranı

Screenshot frame'lerine Türkçede "Almadan önce bir gece düşün" / İngilizcede "Sleep on it before you buy" overlay yazısı.

### 15.5 Privacy
- "Data Not Collected" işaretle (gerçekten hiç data collect etmiyorsun, on-device + iCloud)
- iCloud kullanımı app içinde belirt ama bu data collection değildir, Apple'a giden değil kullanıcının kendi iCloud'una giden

---

## 16. POST-LAUNCH

İlk lansman tek başına yeter ama hazırlığını yap:

### 16.1 Analytics
v1.0'da YOK. Privacy ön plan. Crash reporting için Apple'ın native crash reporter'ı (App Store Connect'ten okunur), üçüncü parti SDK eklenmez.

### 16.2 Feedback Toplama
Settings > Bize yaz → mailto link, kullanıcı maille yazar. Daha sonra in-app form eklenebilir.

### 16.3 v1.1 Roadmap (lansman sonrası ihtiyaca göre)
- Apple Watch companion
- Daha gelişmiş kategoriler
- Aile paylaşımı
- Aylık özet email (opt-in)

---

## 17. SONUÇ - CLAUDE CODE'A SON TALİMATLAR

1. Bu spec'i baştan sona oku. Şüpheli bir yer varsa kullanıcıya **soru sor**, varsayım yapma.
2. **Build Order**'ı sıkı takip et. Bir fazı atlamak, fazı yarım bırakmak yasak.
3. Her fazın sonunda:
   - Ne yaptığını özetle
   - Test ettiğin senaryoları söyle
   - Bir sonraki faza geçmek için onay iste
4. Hardcoded string, hardcoded color, hardcoded magic number **yok**. Her şey token'lardan ve String Catalog'dan.
5. Kod yazarken **modern Swift idioms** kullan: `@Observable` (eski `ObservableObject` değil), `async/await` (eski completion handler değil), SwiftData (eski CoreData değil).
6. Yorum satırı sade, sadece *neden* açıklayan yerlere. *Ne yaptığı* kodun kendisinden okunmalı.
7. Bir hata yaparsan, kabul et, düzelt, devam et. Saklama.
8. Bilmediğin bir şey olursa Apple Developer documentation'ı referans al, uydurma.

**Bu kadar. Hazırsan FAZ 0'dan başla.**
