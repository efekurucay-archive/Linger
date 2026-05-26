import SwiftUI
import SwiftData

enum AppTheme: String, CaseIterable {
    case system
    case light
    case dark

    var displayKey: String {
        switch self {
        case .system: "settings_theme_system"
        case .light: "settings_theme_light"
        case .dark: "settings_theme_dark"
        }
    }

    var colorScheme: ColorScheme? {
        switch self {
        case .system: nil
        case .light: .light
        case .dark: .dark
        }
    }
}

struct SettingsView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var allIntents: [PurchaseIntent]

    @AppStorage("appTheme") private var appTheme: String = AppTheme.system.rawValue
    @AppStorage("currencyOverride") private var currencyOverride: String = ""
    @AppStorage("quietHoursEnabled") private var quietHoursEnabled = false
    @AppStorage("quietHoursStart") private var quietHoursStart = 22
    @AppStorage("quietHoursEnd") private var quietHoursEnd = 8

    @State private var showingDeleteConfirmation = false
    @State private var showingPaywall = false
    @State private var showingExportSheet = false
    @State private var exportURL: URL?

    private let storeService = StoreService.shared

    var body: some View {
        List {
            notificationsSection
            icloudSection
            premiumSection
            appearanceSection
            dataSection
            aboutSection
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
        .background(Color.backgroundPrimary)
        .navigationTitle(Text("settings_title"))
        .navigationBarTitleDisplayMode(.inline)
        .alert("settings_delete_confirm_title", isPresented: $showingDeleteConfirmation) {
            Button(String(localized: "settings_delete_confirm_action"), role: .destructive) {
                deleteAllData()
            }
            Button(String(localized: "add_cancel"), role: .cancel) {}
        } message: {
            Text("settings_delete_confirm_message")
        }
        .fullScreenCover(isPresented: $showingPaywall) {
            PaywallView()
        }
        .sheet(isPresented: $showingExportSheet) {
            if let url = exportURL {
                ShareSheet(url: url)
            }
        }
    }

    // MARK: - Notifications

    private var notificationsSection: some View {
        Section {
            HStack {
                Text("settings_quiet_hours")
                    .foregroundStyle(Color.textPrimary)
                Spacer()
                Toggle("", isOn: $quietHoursEnabled)
                    .labelsHidden()
                    .tint(Color.accent)
            }

            if quietHoursEnabled {
                HStack {
                    Text("\(quietHoursStart):00 – \(quietHoursEnd):00")
                        .font(.subheadline)
                        .foregroundStyle(Color.textSecondary)
                }
            }
        } header: {
            Text("settings_notifications")
        }
    }

    // MARK: - iCloud

    private var icloudSection: some View {
        Section {
            HStack {
                Text("settings_icloud_sync")
                    .foregroundStyle(Color.textPrimary)

                Spacer()

                if storeService.isPremium {
                    ICloudSyncToggle()
                } else {
                    Text("settings_premium_required")
                        .font(.caption)
                        .foregroundStyle(Color.textTertiary)
                }
            }
        } header: {
            Text("settings_icloud")
        }
    }

    // MARK: - Premium

    private var premiumSection: some View {
        Section {
            if storeService.isPremium {
                HStack {
                    Text("settings_premium_active")
                        .foregroundStyle(Color.textPrimary)
                    Spacer()
                    Image(systemName: "checkmark")
                        .foregroundStyle(Color.success)
                }
            } else {
                Button {
                    showingPaywall = true
                } label: {
                    HStack {
                        Text("settings_upgrade")
                            .foregroundStyle(Color.accent)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundStyle(Color.textTertiary)
                    }
                }
            }
        } header: {
            Text("settings_premium")
        }
    }

    // MARK: - Appearance

    private var appearanceSection: some View {
        Section {
            Picker(selection: $appTheme) {
                ForEach(AppTheme.allCases, id: \.self) { theme in
                    Text(LocalizedStringKey(theme.displayKey))
                        .tag(theme.rawValue)
                }
            } label: {
                Text("settings_theme")
                    .foregroundStyle(Color.textPrimary)
            }

            Picker(selection: $currencyOverride) {
                Text("settings_currency_auto")
                    .tag("")
                ForEach(["TRY", "USD", "EUR", "GBP", "JPY", "KRW", "CNY", "BRL", "RUB", "PLN"], id: \.self) { code in
                    Text(code).tag(code)
                }
            } label: {
                Text("settings_currency")
                    .foregroundStyle(Color.textPrimary)
            }
        } header: {
            Text("settings_appearance")
        }
    }

    // MARK: - Data

    private var dataSection: some View {
        Section {
            Button {
                exportCSV()
            } label: {
                Text("settings_export")
                    .foregroundStyle(Color.accent)
            }

            Button {
                showingDeleteConfirmation = true
            } label: {
                Text("settings_delete_all")
                    .foregroundStyle(Color.destructive)
            }
        } header: {
            Text("settings_data")
        }
    }

    // MARK: - About

    private var aboutSection: some View {
        Section {
            NavigationLink {
                StatsView()
            } label: {
                Text("settings_stats")
                    .foregroundStyle(Color.textPrimary)
            }

            NavigationLink {
                AboutView()
            } label: {
                Text("settings_about")
                    .foregroundStyle(Color.textPrimary)
            }

            HStack {
                Text("settings_version")
                    .foregroundStyle(Color.textPrimary)
                Spacer()
                Text("1.0.0")
                    .foregroundStyle(Color.textSecondary)
            }
        }
    }

    // MARK: - Actions

    private func deleteAllData() {
        do {
            try modelContext.delete(model: PurchaseIntent.self)
            HapticsService.success()
        } catch {
            // silently fail
        }
    }

    private func exportCSV() {
        var csv = "Item,Amount,Currency,Category,Note,Created,Decision,Decided\n"

        for intent in allIntents {
            let fields: [String] = [
                escapeCSV(intent.itemName),
                "\(intent.amount)",
                intent.currencyCode,
                intent.category ?? "",
                escapeCSV(intent.note ?? ""),
                intent.createdAt.ISO8601Format(),
                intent.decision ?? "pending",
                intent.decidedAt?.ISO8601Format() ?? ""
            ]
            csv += fields.joined(separator: ",") + "\n"
        }

        let tempURL = FileManager.default.temporaryDirectory.appendingPathComponent("linger_export.csv")
        do {
            try csv.write(to: tempURL, atomically: true, encoding: .utf8)
            exportURL = tempURL
            showingExportSheet = true
        } catch {
            // silently fail
        }
    }

    private func escapeCSV(_ value: String) -> String {
        if value.contains(",") || value.contains("\"") || value.contains("\n") {
            return "\"\(value.replacingOccurrences(of: "\"", with: "\"\""))\""
        }
        return value
    }
}

struct ShareSheet: UIViewControllerRepresentable {
    let url: URL

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: [url], applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}
