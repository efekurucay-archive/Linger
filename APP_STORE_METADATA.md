# App Store Connect — Linger Metadata

## App Information

- **Name:** Linger
- **Primary Language:** English (U.S.)
- **Bundle ID:** com.efekurucay.linger
- **SKU:** LINGER001
- **Primary Category:** Finance
- **Secondary Category:** Productivity

---

## Subtitles (30 chars max)

| Language | Subtitle |
|----------|----------|
| en-US | Sleep on it before you buy |
| tr | Almadan önce bir gece düşün |
| de | Schlaf drüber, bevor du kaufst |
| fr | Dors dessus avant d'acheter |
| es | Piénsalo antes de comprar |
| it | Dormici su prima di comprare |
| pt-BR | Durma com a ideia antes |
| ja | 買う前に一晩考えて |
| ko | 사기 전에 하룻밤 생각해 |
| zh-Hans | 买之前想一晚 |
| ar | فكّر فيه ليلة قبل الشراء |
| ru | Переспи с этой мыслью |
| pl | Prześpij się z tym |
| nl | Slaap er een nachtje over |

---

## Descriptions

### English (en-US)

```
Linger helps you sleep on it before you buy.

Add things you want to buy. Linger waits 24 hours. When the time comes, you decide: did you actually want it, or was it a fleeting urge?

Every time you skip, the amount goes into your "thought-saved" counter. No charts. No streaks. No celebrations. Just a quiet mirror.

— Works completely on your device. No account, no sign-in.
— iCloud sync available with Premium.
— One-time purchase for Premium. No subscriptions.

Designed for people who want less, not more.
```

### Turkish (tr)

```
Linger, almadan önce bir gece düşünmeni sağlar.

Almak istediğin şeyleri ekle. Linger 24 saat bekler. Süre dolduğunda karar senin: gerçekten istiyor muydun, yoksa anlık bir dürtü müydü?

Her vazgeçtiğinde, o tutar "düşünerek biriktirdiğin" sayacına eklenir. Grafik yok. Seri yok. Kutlama yok. Sadece sessiz bir ayna.

— Tamamen cihazında çalışır. Hesap yok, giriş yok.
— Premium ile iCloud senkronizasyon.
— Tek seferlik satın alma. Abonelik yok.

Daha azını isteyen insanlar için tasarlandı.
```

### German (de)

```
Linger hilft dir, eine Nacht darüber zu schlafen, bevor du kaufst.

Füge Dinge hinzu, die du kaufen möchtest. Linger wartet 24 Stunden. Wenn die Zeit gekommen ist, entscheidest du: Wolltest du es wirklich, oder war es nur ein Impuls?

Jedes Mal, wenn du verzichtest, wird der Betrag in deinen "Durchdacht-gespart"-Zähler aufgenommen. Keine Diagramme. Keine Serien. Keine Feierlichkeiten. Nur ein ruhiger Spiegel.

— Funktioniert vollständig auf deinem Gerät. Kein Konto, keine Anmeldung.
— iCloud-Synchronisierung mit Premium verfügbar.
— Einmaliger Kauf für Premium. Kein Abonnement.

Für Menschen, die weniger wollen, nicht mehr.
```

### French (fr)

```
Linger t'aide à dormir dessus avant d'acheter.

Ajoute les choses que tu veux acheter. Linger attend 24 heures. Quand le moment arrive, tu décides : en avais-tu vraiment envie, ou était-ce une impulsion passagère ?

Chaque fois que tu renonces, le montant s'ajoute à ton compteur "économisé en réfléchissant". Pas de graphiques. Pas de séries. Pas de célébrations. Juste un miroir silencieux.

— Fonctionne entièrement sur ton appareil. Pas de compte, pas de connexion.
— Synchronisation iCloud disponible avec Premium.
— Achat unique pour Premium. Pas d'abonnement.

Conçu pour ceux qui veulent moins, pas plus.
```

---

## Keywords (100 chars max, comma-separated)

### en-US
```
impulse,buying,save,money,habit,wait,mindful,shopping,budget,spending,cooling
```

### tr
```
dürtüsel,alışveriş,tasarruf,para,birikim,bekle,bütçe,harcama,düşün,erteleme
```

### de
```
impulskauf,sparen,geld,gewohnheit,warten,achtsamkeit,einkaufen,budget,ausgaben
```

### fr
```
impulsif,achat,économiser,argent,habitude,attendre,budget,dépenses,réfléchir
```

---

## Screenshots (5 per device size)

### Required sizes:
- 6.9" (iPhone 16 Pro Max): 1320 x 2868
- 6.3" (iPhone 16 Pro): 1206 x 2622
- 6.7" (iPhone 15 Plus): 1290 x 2796
- 5.5" (iPhone 8 Plus): 1242 x 2208
- iPad Pro 12.9": 2048 x 2732

### Screenshot content (same for all sizes):

1. **Home screen** — Header with savings counter (e.g., "4.300 TL") + 2-3 pending intents
   - Overlay text: "Sleep on it before you buy" / "Almadan önce bir gece düşün"

2. **Add intent sheet** — Filled form with "Spor ayakkabı", 1.200 TL, clothing category selected
   - Overlay text: "Add what you want" / "Ne istediğini ekle"

3. **Decision view** — "Vazgeçtim" button prominent, item details visible
   - Overlay text: "Still want it?" / "Hâlâ istiyor musun?"

4. **Stats view** — Monthly stats with category breakdown, some history
   - Overlay text: "See what you saved" / "Ne biriktirdiğini gör"

5. **Decision result** — Checkmark + "Bir gün daha kazandın." + amount saved
   - Overlay text: "One more day" / "Bir gün daha"

### Screenshot generation:
Use Xcode Simulator screenshots + a framing tool (e.g., Screenshots Pro, Pockity, or manual Figma frames).

---

## Privacy Questionnaire

### Data Collection:
**"Data Not Collected"** — check this option.

Rationale:
- All data stored on-device via SwiftData
- iCloud sync goes to user's own iCloud account (not developer servers)
- No analytics SDK
- No third-party frameworks
- No account/login system
- No crash reporting SDK (using Apple's native crash reporter via App Store Connect)

### Privacy Policy URL:
`https://gist.github.com/efekurucay/a7ce94300c47c6f330702b91601fc341`

### Terms of Use URL:
`https://gist.github.com/efekurucay/c1a1a9dc31b57d73c4aaaca47e1710f5`

---

## In-App Purchase

| Field | Value |
|-------|-------|
| Reference Name | Linger Premium Lifetime |
| Product ID | com.efekurucay.linger.premium.lifetime |
| Type | Non-Consumable |
| Price | Tier 10 ($9.99 USD) |
| Display Name (en) | Linger Premium |
| Description (en) | Unlimited intents, flexible wait times, iCloud sync, and all future features. One-time purchase. |
| Display Name (tr) | Linger Premium |
| Description (tr) | Sınırsız erteleme, esnek bekleme süreleri, iCloud senkronizasyon ve tüm gelecek özellikler. Tek seferlik satın alma. |
| Review Screenshot | PaywallView screenshot |

---

## App Review Notes

```
Test account: Not required (no login/account system).

In-App Purchase: This app has one non-consumable IAP ("Linger Premium Lifetime").
The free tier allows 5 intents per month. Premium unlocks unlimited intents,
flexible wait times (1-168 hours), and iCloud sync.

The "Restore Purchases" button is visible on the paywall screen.

No external links require login. Privacy policy and terms of use are
accessible from Settings > About.
```

---

## Age Rating

- No objectionable content
- No gambling
- No medical info
- **Suggested rating: 4+**

---

## Build Upload Checklist

1. [ ] Set DEVELOPMENT_TEAM in project.yml to your Apple Developer Team ID
2. [ ] Create App ID in Apple Developer Portal with:
   - [x] iCloud (CloudKit) capability
   - [ ] App Groups capability
   - [ ] In-App Purchase capability
3. [ ] Create CloudKit container: `iCloud.com.efekurucay.linger`
4. [ ] Create App Group: `group.com.efekurucay.linger`
5. [ ] Create IAP product in App Store Connect: `com.efekurucay.linger.premium.lifetime`
6. [ ] Archive and upload via Xcode (Product > Archive > Distribute App)
7. [ ] Or use: `xcodebuild archive` + `xcodebuild -exportArchive`
8. [ ] Enable TestFlight for internal testing
9. [ ] Test all flows on real device before submitting for review

---

## Privacy Policy (minimal, host at your URL)

```
Privacy Policy for Linger

Last updated: 2026-05-26

Linger does not collect, store, or transmit any personal data to external servers.

All purchase intent data is stored locally on your device using Apple's SwiftData framework.
If you enable iCloud sync (Premium feature), your data is synced through your personal
iCloud account and is not accessible to the developer.

Linger does not use any third-party analytics, advertising, or tracking frameworks.

Contact: efekurucay24@gmail.com
```

## Terms of Use (minimal, host at your URL)

```
Terms of Use for Linger

Last updated: 2026-05-26

By using Linger, you agree to these terms.

Linger is provided "as is" without warranty. The developer is not responsible
for purchasing decisions made with or without the app.

Linger Premium is a one-time, non-refundable purchase that unlocks additional
features. Refund requests are handled through Apple.

These terms may be updated. Continued use constitutes acceptance.

Contact: efekurucay24@gmail.com
```
