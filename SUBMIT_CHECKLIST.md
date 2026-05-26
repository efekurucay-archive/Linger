# Linger — Submit Checklist

## Pre-Submit: Developer Account Setup

### 1. Apple Developer Program ($99/year)
- [ ] Enroll at developer.apple.com
- [ ] Wait for approval (usually 24-48 hours)

### 2. App Store Connect — Agreements, Tax, Banking
- [ ] Sign "Paid Apps Agreement" (required for IAP)
- [ ] Add bank account (IBAN + SWIFT/BIC)
- [ ] Fill tax form (W-8BEN for non-US developers)
- [ ] Apply for Small Business Program ($1M threshold → 15% commission)
  - Go to: developer.apple.com/programs/small-business-program

### 3. Apple Developer Portal — Certificates & IDs
- [ ] Create App ID: `com.efekurucay.linger`
  - Enable capabilities: iCloud (CloudKit), App Groups, In-App Purchase
- [ ] Create App Group: `group.com.efekurucay.linger`
- [ ] Create CloudKit Container: `iCloud.com.efekurucay.linger`
- [ ] Create Distribution Certificate (or use automatic signing)
- [ ] Create Provisioning Profile

---

## Pre-Submit: Xcode Configuration

### 4. Set Team ID
```bash
# In project.yml, replace empty string:
DEVELOPMENT_TEAM: "YOUR_TEAM_ID_HERE"

# Then regenerate:
xcodegen generate
```

### 5. Verify Signing
- Open Linger.xcodeproj in Xcode
- Linger target → Signing & Capabilities
- Select your team
- Ensure "Automatically manage signing" is checked
- Do the same for LingerWidgetExtension target

### 6. Create IAP Product
- App Store Connect → Your App → In-App Purchases → (+)
- Product ID: `com.efekurucay.linger.premium.lifetime`
- Type: Non-Consumable
- Reference Name: "Linger Premium Lifetime"
- Price: Tier 10 ($9.99)
- Add localized display name + description (EN, TR at minimum)
- Upload review screenshot (PaywallView screenshot)
- Status must be "Ready to Submit"

---

## Pre-Submit: Testing

### 7. Sandbox Testing (IAP)
- [ ] Create sandbox tester in App Store Connect → Users → Sandbox Testers
- [ ] On test device: Settings → App Store → Sandbox Account → sign in
- [ ] Test purchase flow → verify isPremium = true
- [ ] Test restore flow → delete app → reinstall → restore → verify premium
- [ ] Verify free tier gate (add 5 intents → 6th triggers paywall)

### 8. Device Testing
- [ ] Build on real iPhone (not simulator)
- [ ] Full flow: onboarding → add intent → wait (set 1-min for testing) → notification → decision
- [ ] Verify notification arrives
- [ ] Verify notification actions (Aldım / Vazgeçtim) from lock screen
- [ ] Dark mode: every screen
- [ ] Dynamic Type: set to largest → verify all screens readable
- [ ] Multiple languages: change device language → verify TR, EN, DE
- [ ] Widget: add small + medium → verify data shows
- [ ] iPad: verify universal layout works

### 9. Edge Cases
- [ ] Empty state → correct text, FAB visible
- [ ] Very long item name (80 chars) → truncates properly
- [ ] Very large amount (1,000,000,000) → formats correctly, doesn't overflow
- [ ] Kill app → reopen → data persists
- [ ] Notification permission denied → banner shows, app works without notifications
- [ ] Airplane mode → app works offline

---

## Build & Upload

### 10. Archive
```bash
# Option A: Xcode GUI
# Product → Archive → Distribute App → App Store Connect

# Option B: Command line
xcodebuild archive \
  -project Linger.xcodeproj \
  -scheme Linger \
  -archivePath build/Linger.xcarchive \
  -destination "generic/platform=iOS"

xcodebuild -exportArchive \
  -archivePath build/Linger.xcarchive \
  -exportPath build/export \
  -exportOptionsPlist ExportOptions.plist
```

### 11. TestFlight
- [ ] Upload build to App Store Connect (via Xcode or Transporter app)
- [ ] Wait for processing (5-30 minutes)
- [ ] Add internal testers
- [ ] Test full flow on TestFlight build
- [ ] Check crash reports in App Store Connect

---

## App Store Connect — App Page

### 12. Create App
- [ ] App Store Connect → My Apps → (+) → New App
- [ ] Platform: iOS
- [ ] Name: Linger
- [ ] Primary Language: English (U.S.)
- [ ] Bundle ID: com.efekurucay.linger
- [ ] SKU: LINGER001

### 13. App Information
- [ ] Category: Finance (primary), Productivity (secondary)
- [ ] Content Rights: does not contain third-party content
- [ ] Age Rating: 4+

### 14. Pricing
- [ ] Price: Free (IAP for premium)
- [ ] Availability: All territories (or select specific ones)

### 15. App Version Page
- [ ] Add screenshots (5 per device size, see APP_STORE_METADATA.md)
- [ ] Add description (EN, TR, DE, FR — copy from APP_STORE_METADATA.md)
- [ ] Add subtitle (copy from APP_STORE_METADATA.md)
- [ ] Add keywords (copy from APP_STORE_METADATA.md)
- [ ] Support URL: https://efekurucay.com/linger
- [ ] Marketing URL: (optional)
- [ ] Privacy Policy URL: https://efekurucay.com/linger/privacy
- [ ] Select build
- [ ] App Review Information: add notes from APP_STORE_METADATA.md

### 16. Privacy
- [ ] App Privacy → Get Started
- [ ] Select "Data Not Collected"
- [ ] Publish

---

## Submit for Review

### 17. Final Checks (Rejection Prevention)
- [ ] "Restore Purchases" button visible on PaywallView
- [ ] Privacy policy URL loads in browser
- [ ] Terms of use URL loads in browser
- [ ] No placeholder content in any screen
- [ ] App icon present (not default white)
- [ ] IAP product status: "Ready to Submit"
- [ ] No references to other platforms (Android, etc.)
- [ ] No usage of private APIs
- [ ] Login not required (no demo account needed for review)

### 18. Submit
- [ ] App Store Connect → your app version → "Add for Review"
- [ ] Submit for review
- [ ] Average review time: 24-48 hours (can be up to 7 days)

---

## Common Rejection Reasons & Fixes

| Reason | Fix |
|--------|-----|
| No restore button | Already have it on PaywallView |
| Privacy policy missing | Host at your URL before submitting |
| Broken links | Verify privacy + terms URLs load |
| IAP not configured | Ensure product status is "Ready to Submit" |
| Insufficient metadata | Fill all 4 languages minimum |
| Crashes on launch | Test on real device, check TestFlight crash reports |
| iCloud entitlement but no usage | We use it — Premium feature |

---

## Post-Approval

- [ ] App goes live (can set manual release if preferred)
- [ ] Verify app appears in App Store search
- [ ] Test IAP purchase with real account (small market first)
- [ ] Monitor App Store Connect → Analytics for downloads
- [ ] Monitor crash reports
- [ ] Respond to user reviews

## Done. Linger is live.
